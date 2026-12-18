import Foundation
import UserNotifications

/// Ücretsiz Apple hesabıyla imza 7 gün geçerlidir; Mac'teki görev (`scripts/auto-install.sh`) süresi dolmadan yeniler
/// ve yenileyemezse Mac'te bildirim gösterir. Uygulama yalnızca, yenileme gecikmişse (dolmasına 72 saatten az kalmışsa)
/// Özet'te uyarır. Telefonda önceden zamanlanmış bildirim kullanılmaz: Mac yenilese de eski derlemenin kurduğu
/// bildirim gelir ve yersiz uyarı olur.
/// Bitiş tarihi uygulamanın kendi profilinden okunur (`embedded.mobileprovision`); simülatörde profil olmadığı için kapalıdır.
@MainActor
enum SigningReminder {
    static let identifier = "imza-suresi"

    /// Mac imzayı dolmasına 120 saat kala (`RENEW_BEFORE_HOURS`) yenilemeye başlar; gerçek yenilemeler 98–123 saat
    /// kala oldu. 72 saatten az kaldıysa yenileme gecikmiş demektir ve Özet uyarır.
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

    /// Önceki sürümlerin zamanladığı imza bildirimini siler. Uygulama her öne geldiğinde çağrılır.
    static func refresh() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [identifier])
    }
}
