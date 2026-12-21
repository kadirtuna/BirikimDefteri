# Birikim Defteri: Claude için proje notları

Bu dosya herkese açık depoda durur; kişisel ya da finansal bilgi içermez. Kişisel bağlam (cihaz, takım,
kullanıcının verileri, yarım kalan işler) git dışındaki `.claude/context.local.md` dosyasındadır.
**Çalışmaya başlamadan önce onu da oku.**

@context.local.md

## Proje

Kişisel iPhone birikim takibi: altın, gümüş, döviz, fon ve TL; kimde, nerede, ne maliyetle.
SwiftUI + SwiftData + Swift Charts + WidgetKit + App Intents, iOS 17+, Swift 5 modu, üçüncü taraf paket yok.
Arayüz Türkçe, biçimler `tr_TR` (₺1.234,50). Para ve miktar her yerde `Decimal`, SwiftData'da metin olarak saklanır.
Uygulama App Store'a çıkmaz; ücretsiz Apple hesabıyla (Personal Team) imzalanıp kullanıcının kendi iPhone'una yüklenir.
Depo: `~/Developer/BirikimDefteri`, GitHub'da herkese açık: `kadirtuna/BirikimDefteri` (MIT, README İngilizce + Türkçe).

## Kullanıcıyla çalışma kuralları

- Konuşma Türkçe. Kullanıcı önerileri seçilebilir liste (checklist) olarak görmeyi seviyor.
- Apple hesap şifresini **asla** isteme ve hiçbir yere girme. Xcode'a hesap eklemek, iPhone'da "Güven" demek kullanıcının işi.
- Bir şey kurman gerekirse (Homebrew paketi vb.) önce sor. Üçüncü taraf paket ekleme.
- Veriler cihazda kalır. Ağa yalnızca herkese açık fiyat kaynakları ve (giriş yapıldıysa) Google girişi ile Firestore için
  çıkılır; yeni bir adres eklemek gizlilik kararıdır: kullanıcıya söyle, README'deki gizlilik bölümünü güncelle.
- **Değerleme ilkesi:** gösterilen değer, bozdurulunca ele geçecek tutardan asla fazla olmamalı. Her bakiye durduğu
  yerin alış fiyatıyla değerlenir (aşağıya bak). Yeni bir değerleme kaynağı eklerken bu ilkeyi koru.
- Simülatör olarak iPhone 14 kullan (silinmişse `xcrun simctl create "iPhone 14" com.apple.CoreSimulator.SimDeviceType.iPhone-14 <runtime>`).
- Kullanıcı telefonu kabloyla bağlayınca söylenmesini bekler: işi bitirince "telefonu bağlayabilirsin" de.

## Herkese açık depo: sızıntı kuralları

- Kişisel ya da finansal veri, kişi adları, tutarlar, e-posta, imza takım kimliği, cihaz UDID'si **asla** commit edilmez.
  Commit'ten önce `git diff --cached` üzerinde tarama yap (bağlam dosyasındaki adlar ve kimliklerle).
- `project.pbxproj` içinde `DEVELOPMENT_TEAM = ""` kalır; takım derlemede `install.sh` tarafından verilir.
- Git yazarı: `GIT_AUTHOR_EMAIL` ve `GIT_COMMITTER_EMAIL` = `70758836+kadirtuna@users.noreply.github.com`.
  Commit mesajı Türkçe, sonunda `Co-Authored-By` satırı.
- Yalnızca `main` pushlanır. Yerel `ozel-gecmis` dalı ilk geliştirme geçmişini (kişisel bilgilerle) tutar: **asla pushlama.**
- Banka logoları (`BirikimDefteri/InstitutionLogos.xcassets/`) tescilli marka; git dışında, `scripts/fetch-logos.py` ile
  yerelde indirilir. README ekran görüntüleri logosuz bir derlemeyle alınır.
- Her yeni özellikte README'nin iki dili, uygulama içi kılavuz (`Views/Settings/GuideView.swift`) ve README'deki test
  sayısı güncellenir.

## Komutlar

```bash
# Testler (paralel test kapalı: açıkken her çalıştırmada simülatör klonlanıp disk doluyor)
xcodebuild test -project BirikimDefteri.xcodeproj -scheme BirikimDefteri \
  -destination 'platform=iOS Simulator,name=iPhone 14' -parallel-testing-enabled NO -derivedDataPath build/sim

# Bağlı iPhone'a derle, yükle, başlat (takımı sertifikadan okur, 7 günlük profili yeniler)
./scripts/install.sh

# Otomatik imza yenileme ve yedek çekme (launchd, saatte bir)
./scripts/auto-install.sh [--force | --enable | --disable]   # kayıt: ~/Library/Logs/BirikimDefteri/auto-install.log
```

Debug derlemede açılış argümanları: `-demoData` (örnek veri, verinin yerine geçer, kilidi atlar), `-startTab prices`
(`records`, `debts`, `settings`), `-expandInstitutions YES`, `-widgetPreview YES` (widget'ın bütün boyutları).
Örnek veriyle simülatörde: `xcrun simctl launch booted com.kadirtuna.birikimdefteri -demoData -startTab prices`.

## Mimari

- `Core/` (yalnızca Foundation; widget de kullanır): `LedgerTypes` (tipler), `PortfolioCalculator` (saf hesaplama:
  ortalama maliyet, aktarımlar, satış doğrulama, gruplama, değer geçmişi, yer dökümü, günlük değişim, hedef, borç planı),
  `Format` (tr_TR, tutar gizleme, `parseDecimal`, yazarken binlik ayraç), `Quotes` (genel fiyat anahtarları, Truncgil/TCMB/
  CoinGecko ayrıştırma), `BidQuotes` (kurum alış fiyatları, doviz.com tablo ayrıştırıcısı), `PriceBoard` (kurumların alış ve
  satış tablosu, `SharedStore`), `Institutions` (54 banka ve aracı kurum, ad eşleştirme).
- `Models/`: SwiftData modelleri (Person, Location, Asset, PricePoint, TransactionRecord, Debt, DebtPayment, Goal,
  JournalEntry), `Ledger` (sorgulardan kurulan anlık görüntü, ortamda `\.ledger`), `Journal` (değişiklik geçmişi ve geri al),
  `Backup` (JSON yedek, geri yükleme, birleştirme), `AutoBackup`, `PriceUpdater`, `PaymentReminders`, `Exporters` (CSV),
  `CloudSync` (Firestore eşitleme), `CloudAuth` (Google girişi, `CloudConfig`), `DemoData` (yalnızca Debug).
- `Views/`: Özet, Kayıtlar, Borçlar, Fiyatlar, Ayarlar, Analiz ekranları.
- `App/`: giriş noktası (`AppContainer.shared`), `RootView`, `AppLock` (zorunlu Face ID / cihaz şifresi), `Intents`
  (Siri ve Kısayollar: "Birikim Defteri ile alım ekle"), `WidgetPreview` (Debug).
- `BirikimDefteriWidget/`: "Kurum fiyatları" widget'ı; `Core/` dosyalarını ve logo kataloğunu uygulamayla paylaşır
  (`project.pbxproj` içindeki file-system-synchronized exception set'ler).
- `scripts/`: `install.sh`, `auto-install.sh`, `lib.sh` (ortak; Xcode hesap kontrolü, hesap listesi yedeği, Mac ekran kilidi, çıkış kodları),
  `fetch-logos.py` + `normalize-logo.swift`, `app-icon.swift` (simge ve koyu/renkli sürümleri).
- `docs/`: GitHub Pages'teki web sürümü (derleme adımı yok): `index.html`, `app/format.js` (tr_TR), `app/calc.js`
  (`PortfolioCalculator`'ın JS karşılığı), `app/store.js` (Firebase JS SDK, canlı dinleme), `app/actions.js` (yazımlar ve
  telefondakiyle aynı biçimde işlem geçmişi), `app/main.js` (ekranlar), `app/config.js` (Firebase web ayarları).
- Xcode projesi elle yazılmıştır (objectVersion 77, PBXFileSystemSynchronizedRootGroup); yeni dosya klasöre konunca
  derlemeye girer. Hedef eklemek için `project.pbxproj` elle düzenlenir.

### Önemli kararlar

- Bakiyeler hiç saklanmaz; her zaman işlemlerden hesaplanır. Aktarım iki kayıttır (`transferOut`/`transferIn`,
  ortak `transferID`), maliyet ortalama maliyetle taşınır.
- Fiyatlar: genel fiyat (`PricePoint.locationID == nil`) Truncgil (Kapalıçarşı alış), TCMB (döviz alış), CoinGecko (XAUT).
  Yere özel alış fiyatı (`PricePoint.locationID` dolu) doviz.com karşılaştırma tablolarından: bankada o bankanın alışı,
  fiziki yerde büyük kuyumcuların (Kapalıçarşı, Altınkaynak, Harem, Odacı, Venüs) en düşük alışı, Midas'ta XAUT ×
  0,995 (%0,20 komisyon + %0,30 fark payı), tanınmayan bankada bütün bankaların en düşüğü. Kurum fiyatı alınamazsa
  genel fiyata olan son fark korunur.
- Silmeler ve yedekten geri yüklemeler işlem geçmişinden hiç budanmaz (Silinenler); ekleme/düzenleme son 500.
- Eşitleme: her kayıt `users/{uid}/items/{tür}_{UUID}` belgesi; alanlar `type`, `data` (yedek biçimindeki JSON metni,
  ISO-8601 milisaniyeli tarih, sayılar metin), `updatedAt` (ms), `deleted`, `serverTime`. Son yazan kazanır. Telefon
  Firebase SDK'sı kullanmaz (REST + PKCE'li Google OAuth). Telefon önce gönderir sonra çeker (ilk eşitlemede önce çeker);
  durum dosyası `Application Support/cloud-sync-state.json`. Toplu silme koruması: >20 ve >%50.
  İşlem geçmişinin `before`/`after` JSON'u Swift'in varsayılan `JSONEncoder`'ıyla yazılır (tarih = 2001'den beri saniye);
  web `toRef`/`fromRef` ile çevirir. **Hesaplama ya da kayıt biçimi değişirse `docs/app/calc.js` ve `actions.js` de
  güncellenmeli**; Swift ile JS aynı sonucu vermeli (gerçek bir yedekle karşılaştırarak doğrula).
  Firestore güvenlik kuralları sahibinin e-postasını içerdiği için depoda değil; konsoldan yönetilir.
  `-demoData` ile açılan Debug derlemede eşitleme kapalıdır.
- Ücretsiz hesap kısıtları: imza 7 gün; App Group yok, bu yüzden uygulama ile widget ortak **Anahtar Zinciri grubu**
  (`*.entitlements`, `SharedStore`) kullanır; widget'ın ayrı App ID'si ve profili var (`.widget`).
  İmza yenileme (`auto-install.sh`, saatte bir, Mac uyanıkken): son 5 günde dener; derleme genel iOS hedefiyle
  (telefonu beklemez), yükleme kilitli iPhone'a da yapılır; 48 saatten fazla süre varken yalnızca iPhone kilitliyken
  yükler (`ONLY_WHEN_LOCKED`, çıkış 5). Çıkış kodları: 3 hesap yok, 4 ulaşılamadı, 5 kullanımda, 6 imza anahtarına o an
  erişilemedi (`errSecInternalComponent`, Mac ekranı kilitliyken), 7 Mac ekranı kilitli, derlenmedi (yalnızca auto-install). Bildirim yalnızca yenileme zamanı gelip yenileme
  yapılamazsa, Mac'te ve günde en çok bir kez; yedek uyarısı yalnızca yedekler 7 gün okunamazsa (`build/last-backup-check`).
  Uygulama kendi profilinden bitiş tarihini okur (`SigningReminder`): 72 saatten az kaldıysa yenileme gecikmiş sayılır
  (gerçek yenilemeler 98–123 saat kala oldu) ve yalnızca Özet'te uyarır; `RENEW_BEFORE_HOURS` değişirse gözden geçir.
  Telefonda zamanlanmış imza bildirimi yok: Mac yeniledikten sonra eski derlemenin bildirimi yersiz geliyordu.
  Xcode'un Apple hesabı 29.11 ve 14.12'de düştü. Sebep bizim derlememiz: iki seferde de çalışma başında hesap
  vardı, `xcodebuild` "No Accounts" dedi ve Xcode ayarları o an boş listeyle yazıldı. Xcode'un bilinen hatası
  (Apple forumu 772849, FB25701993): anahtar zincirinden hesap anahtarı okunamazsa (bildirilen tetikleyici: Mac ekranı
  kilitli, -25308) hesabı listeden siler, anahtar kalır. Önlem: `auto-install.sh` ekran kilitliyken derlemez (çıkış 7;
  `mac_screen_state`, `ioreg` IOConsoleUsers `CGSSessionScreenIsLocked`); `install.sh` listeyi
  `build/xcode-accounts-backup.plist`'e yedekler (Apple kimliği içerir, 600, git dışı); derleme listeyi gerçekten
  boşalttıysa liste `defaults write` ile yalnızca o anahtar geri yazılıp bir kez daha denenir. Xcode açıksa
  (`restore_account_backup` 3 döner) `build/xcode-account-dropped` işaretiyle Xcode kapanınca; bu arada günde bir
  "Xcode'dan Cmd+Q ile çık" bildirimi. İşaret, bir çalışma hesabı listede bulunca ya da geri yükleme imkânsızsa
  silinir (kullanıcının kendi sildiği hesap geri yazılmaz). `defaults import` kullanma:
  bütün Xcode ayarlarını siler.
  Kilit okuması bu Mac'te doğrulandı (21.12: kilitliyken `CGSSessionScreenIsLocked: True`, açıkken anahtar yok).
  Ekran kilidinin gerçek tetikleyici olduğu ve geri yazılan listeyi xcodebuild'in kabul ettiği henüz doğrulanmadı;
  kayıttaki "Mac ekranı" satırlarına ve bir sonraki düşüşe bak. Testler `XCODE_PREFS`, `XCODE_PROCESS`, `ACCOUNT_BACKUP`,
  `ACCOUNT_DROPPED`, `LOG_DIR`, `NOTIFY_STATE`, `INSTALL_CMD` ile gerçek Xcode ayarlarına dokunmadan çalışır;
  `osascript`'i de PATH'te sahte bir betikle değiştir (başarı yolu bildirimi sınırsız gösterir).
  İmza dolunca Apple takımın cihaz listesini boşaltabiliyor ("has no devices"); `install.sh` o zaman cihaz hedefiyle
  `-allowProvisioningDeviceRegistration` derler (iPhone'un kilidi açık olmalı).
  Xcode Apple Accounts'ta hesap listede görünüp "Sign In…" düğmesi taşıyabilir: oturum düşmüştür, `xcode_account_state`
  1 döner. Disk doluyken yapılan giriş kaydedilmeyebilir.
  Süresi dolmadan yeniden yükleme iPhone'daki "Güven" onayını sıfırlamaz; yalnızca süre dolunca sıfırlanır.
  Xcode'da Apple hesabı çıkış yaparsa imza yenilenemez (`install.sh` 3 ile çıkar). İmza bir kez dolarsa iPhone
  geliştiriciye güveni sıfırlar: Ayarlar > Genel > VPN ve Aygıt Yönetimi'nden yeniden "Güven" gerekir.

## Telefondaki veriyle çalışma

- Veri deposu: uygulama kapsayıcısında `Library/Application Support/default.store` (+ `-wal`, `-shm`). Yüklemeden ya da
  veri değişikliğinden önce `xcrun devicectl device copy from ... --domain-type appDataContainer --domain-identifier
  com.kadirtuna.birikimdefteri` ile yedekle; sonra `sqlite3` ile kayıt sayılarını karşılaştırarak doğrula.
- Telefondaki veriyi Mac'ten düzeltmek: yedek biçimindeki bir JSON'u `Documents/BirikimDefteri-ekle.json` olarak kopyala
  ve uygulamayı yeniden başlat; kişi/yer/ürün adla eşleşir, aynı kimlikli işlem ve borçlar güncellenir. Sonuç
  `Documents/BirikimDefteri-ekle-sonuc.txt`'ye yazılır. Bu yol İşlem geçmişi'ne **kaydedilmez**; kullanıcıya söyle.
- Otomatik JSON yedekleri telefonda `Documents/Yedekler` (son 30); Mac görevi iCloud Drive > Birikim Defteri Yedekleri'ne çeker.
