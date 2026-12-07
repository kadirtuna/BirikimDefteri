import Foundation
import UserNotifications

/// Ücretsiz Apple hesabıyla imza 7 gün geçerlidir; Mac'teki görev (`scripts/auto-install.sh`) süresi dolmadan yeniler.
/// Yenileme gecikirse (çoğunlukla Xcode'daki Apple hesabı çıkış yaptığı için) imzanın dolmasına 72 saat kala bildirim
/// gösterir ve Özet'te uyarır; düzeltmek için üç gün kalır.
/// Bitiş tarihi uygulamanın kendi profilinden okunur (`embedded.mobileprovision`); simülatörde profil olmadığı için kapalıdır.
@MainActor
enum SigningReminder {
    static let identifier = "imza-suresi"

    /// Mac imzayı dolmasına 120 saat kala (`RENEW_BEFORE_HOURS`) yenilemeye başlar; gerçek yenilemeler 98–123 saat
    /// kala oldu. 72 saatten az kaldıysa yenileme gecikmiş demektir: Özet uyarır, bildirim gelir.
    /// `auto-install.sh`'deki süre kısalırsa bunun da altında kalmalı, yoksa her hafta yersiz uyarı çıkar.
    nonisolated static let warningLead: TimeInterval = 72 * 3600

    /// Bu derlemenin imzasının bitiş tarihi.
    static let expirationDate: Date? = {
        #if DEBUG
        // Simülatörde uyarıyı görmek için: -signingExpiresInHours 30
        let hours = UserDefaults.standard.double(forKey: "signingExpiresInHours")
        if hours > 0 { return Date.now.addingTimeInterval(hours * 3600) }
        #endif
        guard let url = Bundle.main.url(forResource: "embedded", withExtension: "mobileprovision"),
              let data = try? Data(contentsOf: url)
        else { return nil }
        return expirationDate(fromProvision: data)
    }()

    /// Profil, imzalı (CMS) bir kabın içinde düz metin bir plist taşır; imzayı doğrulamaya gerek yok, plist ayıklanır.
    nonisolated static func expirationDate(fromProvision data: Data) -> Date? {
        guard let start = data.range(of: Data("<?xml".utf8)),
              let end = data.range(of: Data("</plist>".utf8), in: start.lowerBound..<data.endIndex)
        else { return nil }
        let plist = data.subdata(in: start.lowerBound..<end.upperBound)
        let object = try? PropertyListSerialization.propertyList(from: plist, format: nil) as? [String: Any]
        return object?["ExpirationDate"] as? Date
    }

    /// Mac'in yenilemesi gecikti mi: imza henüz dolmamış ama 72 saatten az kalmış.
    nonisolated static func isRenewalOverdue(expiry: Date, now: Date) -> Bool {
        expiry > now && expiry.timeIntervalSince(now) < warningLead
    }

    /// Yenileme gecikmişse bitiş tarihi (Özet'teki uyarı için).
    static func expiringSoon(now: Date = .now) -> Date? {
        guard let expiry = expirationDate, isRenewalOverdue(expiry: expiry, now: now) else { return nil }
        return expiry
    }

    /// Bitiş zamanı uyarılarda "Perşembe 16:29" biçiminde yazılır.
    static func expiryText(_ expiry: Date) -> String {
        expiry.formatted(Date.FormatStyle(date: .omitted, time: .shortened, locale: Locale(identifier: "tr_TR")).weekday(.wide))
    }

    /// Bekleyen uyarıyı bu derlemenin bitiş tarihine göre yeniden kurar. Uygulama her öne geldiğinde çağrılır;
    /// Mac imzayı yenileyip uygulama açılınca eski uyarı silinir. Mac yeniledikten sonra uygulama hiç açılmadıysa
    /// eski uyarı yine gelebilir; metni bu yüzden "uygulamayı açıp bakın" der.
    static func refresh() async {
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: [identifier])
        guard let expiry = expirationDate else { return }
        let fireIn = expiry.timeIntervalSinceNow - warningLead
        guard fireIn > 60 else { return }

        var status = await center.notificationSettings().authorizationStatus
        if status == .notDetermined {
            _ = try? await center.requestAuthorization(options: [.alert, .sound])
            status = await center.notificationSettings().authorizationStatus
        }
        guard status == .authorized || status == .provisional else { return }

        let content = UNMutableNotificationContent()
        content.title = "Mac imzayı yenileyemedi"
        content.body = "Birikim Defteri'nin imzası \(expiryText(expiry)) doluyor. Mac'te Xcode > Ayarlar > Apple Accounts'ta "
            + "hesabınıza girin (Sign In…). Uygulamayı açın: Özet'te uyarı yoksa imza bu arada yenilenmiştir."
        content.sound = .default
        try? await center.add(UNNotificationRequest(
            identifier: identifier, content: content,
            trigger: UNTimeIntervalNotificationTrigger(timeInterval: fireIn, repeats: false)
        ))
    }
}
