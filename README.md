<p align="center">
  <img src="docs/banner.png" alt="Birikim Defteri" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/iOS-17%2B-000000?logo=apple&logoColor=white" alt="iOS 17+">
  <img src="https://img.shields.io/badge/Swift-5-F05138?logo=swift&logoColor=white" alt="Swift">
  <img src="https://img.shields.io/badge/SwiftUI-0A84FF?logo=swift&logoColor=white" alt="SwiftUI">
  <img src="https://img.shields.io/badge/SwiftData-1B5E3F" alt="SwiftData">
  <img src="https://img.shields.io/badge/Swift%20Charts-D4A017" alt="Swift Charts">
  <img src="https://img.shields.io/badge/dependencies-none-2E7D32" alt="No third-party dependencies">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="MIT license"></a>
</p>

<p align="center">
  <a href="#english"><b>English</b></a> · <a href="#turkce"><b>Türkçe</b></a>
</p>

## Screenshots · Ekran görüntüleri

<sub>Captured in the Simulator with the app's synthetic demo data (<code>-demoData</code>). · Görüntüler simülatörde, uygulamanın uydurma örnek verisiyle (<code>-demoData</code>) alınmıştır.</sub>

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/01-ozet.png" width="240"><br><sub>Summary · Özet</sub></td>
    <td align="center"><img src="docs/screenshots/02-dagilim.png" width="240"><br><sub>Allocation · Dağılım</sub></td>
    <td align="center"><img src="docs/screenshots/03-urunler.png" width="240"><br><sub>Holdings and last 6 months · Ürünler ve son 6 ay</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/04-analiz.png" width="240"><br><sub>Value and cost · Değer ve maliyet</sub></td>
    <td align="center"><img src="docs/screenshots/05-gostergeler.png" width="240"><br><sub>Key metrics · Temel göstergeler</sub></td>
    <td align="center"><img src="docs/screenshots/06-getiri.png" width="240"><br><sub>Return on your cost · Alış maliyetine göre getiri</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/07-nerede.png" width="240"><br><sub>Where are my assets? · Varlıklarım nerede?</sub></td>
    <td align="center"><img src="docs/screenshots/08-kayitlar.png" width="240"><br><sub>Transactions · Kayıtlar</sub></td>
    <td align="center"><img src="docs/screenshots/09-borclar.png" width="240"><br><sub>Debts · Borçlar</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/10-fiyatlar.png" width="240"><br><sub>Prices · Fiyatlar</sub></td>
    <td align="center"><img src="docs/screenshots/11-ozet-koyu.png" width="240"><br><sub>Dark mode · Koyu mod</sub></td>
    <td></td>
  </tr>
</table>

---

<a id="english"></a>

## English

**Birikim Defteri** ("savings ledger") is a personal iPhone app for tracking gold, silver, foreign currency, funds and Turkish lira savings: who owns what, where it is held and what it cost. Data lives on the device. The app only goes online to fetch public market prices and, once you sign in with Google, to sync with the owner's own free Firebase database, which also powers a web version. No analytics, no ads. The interface is in Turkish and uses `tr_TR` number formats (₺1.234,50).

### Highlights

- **Net worth at a glance:** assets, debts and profit/loss on one card, with today's change and when prices were last updated; pull down to refresh prices. Filter by person (everyone or one person) and see a donut chart grouped by product, category, person or location; tap a slice to see its value and share. Payments due within a week are listed on the summary, and the Debts tab shows a badge.
- **Average-cost accounting:** balances are never stored; they are always derived from transactions (person × product × location). A sale removes cost at the average cost. The app rejects selling more than you hold, and edits or deletions that would leave a later sale uncovered.
- **Analytics:**
  - value vs. cost history; tap the chart to see any date
  - the same history in lira, US dollars or grams of gold, to see real growth beyond inflation
  - category share over time
  - monthly buys and sells
  - per-product return on your own cost, shown apart from the product's market price change
  - realized profit/loss
  - key metrics such as debt-to-assets ratio and monthly installments
  - a one-page monthly PDF report to share or save
- **Where are my assets?:** contents, totals and share per bank, brokerage or physical location.
- **Transfers:** move holdings between locations (e.g. from a safe to a bank account) without a fake sale; the cost basis moves with them.
- **Goals:** net worth or product quantity targets (e.g. 100 g of gold) with progress and an estimated date based on the last 3 months.
- **Live prices:** Grand Bazaar (Kapalıçarşı) bid prices for gold coins, bracelets and silver; central bank (TCMB) rates for USD and EUR, each with a 30-day sparkline and change badge. Prices can always be entered by hand.
- **Debts:** loans, credit cards and others; grouped by institution with per-type subtotals and total monthly installments. Each debt keeps a payment history, a progress ring and an estimated payoff date, and local notifications remind you of card due dates and installment days.
- **Fast entry:** amounts are grouped as you type (1.234,50), new records start with the last person and location, and any record can be repeated with today's date from a swipe or a long-press menu (edit, repeat, transfer, delete). Records are searchable and each month shows its total buys and sells.
- **Nothing is lost:** every change to transactions, transfers, debts and payments is logged and can be undone. Deletions (including goals, people, locations and products with their price history) and backup restores are kept forever under Deleted and can be brought back at any time; a restore can itself be undone.
- **Institution prices and widget:** the Prices screen lists buy and sell prices for gold, silver, USD and EUR at every bank and big dealer, your own places first. A home and lock screen widget shows the same for your places (or the ones you pick), refreshes itself every 30 minutes and never shows your amounts.
- **Siri and Shortcuts:** "Birikim Defteri ile alım ekle" adds a buy or sell without opening the app, using the last person and location and the current price. Works from the Shortcuts app and the Action button.
- **Security:** mandatory Face ID lock with device passcode fallback. Content is hidden in the app switcher, and an eye button hides all amounts when someone is looking.
- **Backups and export:** JSON export and import. Automatic backups are pulled to iCloud Drive by the owner's Mac. Transactions, holdings and debts export as CSV files that open directly in Excel.
- **Bank logos:** 54 Turkish banks and brokerages are recognized from location and debt names and shown with their logo. Logos are trademarks, so they are not in this repository: `scripts/fetch-logos.py` downloads them for your own build, from each institution's website or, when the site only has a tiny favicon, from its official App Store app. Without them, each institution shows a monogram in its brand color.
- **In-app guide:** Settings > Kullanım kılavuzu explains every feature, where to find it and how it works, with search.
- **Web version and sync:** sign in with Google under Settings > Bulut ve web and every record syncs with the owner's own Firestore database (free Spark plan). The web version on GitHub Pages does everything the phone does: buys, sells and transfers, debts and payments, price entry, the change history with undo, and Deleted. Only the owner's verified Google account can read or write the data.
- **Native feel:** light and dark mode, dark and tinted app icons, Dynamic Type, haptic feedback, hand-drawn product icons (bars, coins, bracelets, currency badges).

### Tech stack

| Layer | Used |
|---|---|
| UI | SwiftUI (TabView, NavigationStack, List/Form), Dynamic Type, light/dark mode |
| Persistence | SwiftData. Money and quantities use `Decimal`, stored as text so no precision is lost |
| Charts | Swift Charts: `SectorMark`, `AreaMark`, `LineMark`, `BarMark`, `RuleMark`, `chartXSelection` |
| Domain logic | Pure Swift `PortfolioCalculator`, independent of SwiftUI and unit tested |
| Security | LocalAuthentication (`deviceOwnerAuthentication`) |
| System | WidgetKit (configurable widget), UserNotifications (local reminders), App Intents (Siri, Shortcuts), `ImageRenderer` → PDF, `fileExporter` (CSV/JSON) |
| Networking | `URLSession`: public price sources and, when signed in, Google sign-in and Firestore |
| Sync | Firestore REST API and Google sign-in (OAuth with PKCE in `ASWebAuthenticationSession`, Firebase Auth REST); no Firebase SDK on the phone |
| Web | Plain JavaScript modules, Firebase JS SDK (Auth, Firestore with offline cache), GitHub Pages; no build step |
| Tests | Swift Testing: 65 tests in 21 suites |
| Tooling | Hand-written Xcode project (file-system synchronized groups), `xcodebuild`, `devicectl`, launchd |
| Dependencies | None. No third-party packages. |

### Architecture

```mermaid
flowchart LR
    subgraph Device["iPhone"]
        SD[("SwiftData<br/>people · locations · products · prices · transactions · debts · payments · goals · history")]
        L["Ledger<br/>(snapshot)"]
        PC["PortfolioCalculator<br/>pure domain logic"]
        UI["SwiftUI screens<br/>Summary · Transactions · Debts · Prices · Settings · Analytics"]
        PU["PriceUpdater"]
        AB["AutoBackup<br/>Documents/Yedekler"]
        SD --> L --> PC --> UI
        UI -- "add / edit" --> SD
        PU -- "PricePoint" --> SD
        L --> AB
    end
    TR["Truncgil Finans<br/>gold · silver"] --> PU
    TC["TCMB<br/>USD · EUR"] --> PU
    subgraph Mac["Mac (launchd, hourly)"]
        AI["auto-install.sh"]
    end
    AB -- "devicectl copy" --> AI --> IC[("iCloud Drive<br/>Birikim Defteri Yedekleri")]
    AI -- "reinstall when signing<br/>expires within 72 h" --> Device
    SD <-->|"CloudSync<br/>(signed in)"| FS[("Firestore<br/>users/uid/items")]
    FS <--> WEB["Web version<br/>GitHub Pages"]
```

Views read a `Ledger` value, built from SwiftData queries, from the environment. All of the following lives in `PortfolioCalculator`, which knows nothing about SwiftUI:

- average-cost balances, transfers and sale validation
- grouping and missing prices
- the person filter
- value history and realized profit/loss
- monthly flows and the location breakdown
- values in dollars or gold, goal progress and debt payoff estimates

### Project structure

```
BirikimDefteri/
├── App/             App entry, root view, Face ID lock
├── Core/            Pure layer: types, PortfolioCalculator, tr_TR formatting, price parsing
├── Models/          SwiftData models, Ledger, change journal, JSON backup, CSV export, reminders, price updater, auto backup, cloud sync, demo data
├── Views/           Summary, Transactions, Debts, Prices, Settings, Analytics; icons and theme
└── Assets.xcassets  App icon, logo, colors
BirikimDefteriWidget/ Widget extension; shares Core/ and the local logo catalog with the app
BirikimDefteriTests/ Swift Testing unit tests
scripts/             install.sh (device install), auto-install.sh (scheduled re-signing and backups), fetch-logos.py (local bank logos), app-icon.swift (app icon)
docs/                Web version (index.html, app/) served by GitHub Pages; README images
```

### Privacy

- Data lives in the on-device SwiftData store. Sync is optional: after you sign in with Google, records are also kept in the owner's own Firestore database, and its security rules let only the owner's verified Google account read or write them. No servers of our own, no analytics, no ads.
- Sync talks only to Google: `accounts.google.com`, `oauth2.googleapis.com`, `identitytoolkit.googleapis.com`, `securetoken.googleapis.com` and `firestore.googleapis.com`. The web version also loads the Firebase SDK from `www.gstatic.com`.
- Network requests go only to public price pages and carry no personal data: `finans.truncgil.com/today.json`, `www.tcmb.gov.tr/kurlar/today.xml`, `api.coingecko.com` (XAUT) and the bank/dealer comparison tables on `altin.doviz.com` and `kur.doviz.com`.
- Automatic backups stay in the app's own container and are copied only by the owner's Mac to the owner's iCloud Drive.
- The app never downloads logos. `fetch-logos.py` runs on the Mac and the logos are bundled at build time.
- The demo data (`DemoData.swift`) and test fixtures in this repository are synthetic.

### Price sources

| Product | Source | Price |
|---|---|---|
| Gram, quarter, half, full, Republic, Reşat, Ata gold coins; 22/18/14 karat | [Truncgil Finans](https://finans.truncgil.com/today.json) | Grand Bazaar bid |
| Gram silver | Truncgil Finans | Bid |
| USD, EUR | [TCMB](https://www.tcmb.gov.tr/kurlar/today.xml) (fallback: Truncgil) | Forex buying rate |
| XAUT (tokenized gold at a brokerage) | [CoinGecko](https://www.coingecko.com/en/coins/tether-gold) | Market price per troy ounce ÷ 31.1035, per gram |
| Gold, silver, USD, EUR at a specific bank or dealer | [doviz.com](https://altin.doviz.com/fibabanka/gram-altin) comparison tables | That institution's buy price |

Products are recognized by name (`Core/Quotes.swift`). Fund and lira prices stay manual. The Truncgil response is sometimes truncated, so the app retries and also extracts values from partial responses. **Valuation never overstates what you would receive.** Each holding is valued at the buy price of the place it is held: a bank's own bid for gold, silver, USD and EUR; the lowest bid among the big dealers (Kapalıçarşı, Altınkaynak, Harem, Odacı, Venüs) for physical gram gold and cash; XAUT at a brokerage (Midas) at the market price minus the highest sell commission (0.20%) and a 0.30% spread allowance; the lowest bid across all banks for an unrecognized bank. If an institution's price cannot be fetched, its last known spread to the general price is kept. Location prices are stored per product × location (`PricePoint.locationID`).

### Getting started

**Requirements:** Xcode 16 or later (built with Xcode 27), an iPhone on iOS 17 or later, and a free Apple account (Personal Team).

1. In Xcode > Settings > Apple Accounts, add your Apple account, then create a certificate with **Manage Certificates… > + > Apple Development**.
2. Connect the iPhone with a cable and tap **Trust This Computer**. Turn on **Settings > Privacy & Security > Developer Mode**.
3. Build and install. The script reads your signing team from the certificate:

   ```bash
   ./scripts/install.sh
   ```

4. On first launch, trust the developer under **Settings > General > VPN & Device Management** on the iPhone.

For your own copy, change `PRODUCT_BUNDLE_IDENTIFIER`. To run from Xcode, pick your team under Signing & Capabilities.

### Free signing lasts 7 days

With a free account, the app's signature expires after 7 days. This installs a launchd job that runs every hour:

```bash
./scripts/auto-install.sh --enable
```

Each run:
- pulls new backups from the iPhone to iCloud Drive,
- reinstalls the app over Wi-Fi or cable once the signature has less than 5 days left, retrying every hour until it succeeds (the Mac must be awake; a MacBook asleep or an iPhone asleep on Wi-Fi misses that hour). The build does not wait for the iPhone (generic iOS destination) and the install also works while the iPhone is locked. With more than 2 days left it installs only while the iPhone is locked, so an open app is never closed,
- stays silent when everything works. Only when a renewal is due and cannot be done does it show a Mac notification naming the cause and the fix: Xcode signed out of your Apple account, iPhone unreachable, the Mac's screen stayed locked in the last day, or a build error. Renewal starts 5 days ahead, so a signed-out Xcode is reported with days to spare. Each warning repeats at most once a day (twice for an unreachable iPhone in the last day), and a later success is reported once. The backup warning appears only if the iPhone's backups could not be read for 7 days; no new backup simply means the app was not used.

If the signature has run out once, Apple may also drop the iPhone from the team's device list; the script then registers it again with a build aimed at the iPhone itself, which needs the iPhone unlocked.

Xcode has a known bug: when `xcodebuild` cannot read the account's token at that moment, it deletes the Apple account from Xcode's account list (the token itself stays in the keychain). The reported trigger is a locked Mac screen. So the script does not build while the Mac's screen is locked and tries again the next hour (if the screen state cannot be read, it builds). `install.sh` keeps a private copy of the account list in `build/` (outside git, readable only by you). If a build still deletes the account, the script writes the list back from that copy and tries once more; if Xcode is open at that moment it waits for Xcode to close and notifies you (once a day) to quit Xcode with Cmd+Q. Only if the restored account fails too does it ask you to sign in. Every run logs the Mac's screen state.

As a last resort the app itself reads its signature's expiry from its own profile. The Mac normally renews 4–5 days ahead, so if less than 72 hours are left the renewal is overdue and the summary screen shows a warning that points to the most likely cause, Xcode signed out of the Apple account. The app schedules no notification of its own: it cannot know whether the Mac has renewed in the meantime, so such a notification could be a false alarm.

Each install fetches fresh 7-day profiles for the app and its widget and keeps the app's data. Free accounts cannot use App Groups, so the app and the widget share prices through a keychain access group (`*.entitlements`). The iPhone only needs to be on the same network as the Mac. The log is at `~/Library/Logs/BirikimDefteri/auto-install.log`; remove the job with `--disable`.

### Backup and restore

- **Automatic:** whenever data changes, the app writes a timestamped JSON backup to `Documents/Yedekler` and keeps the last 30. The Mac job copies them to **iCloud Drive > Birikim Defteri Yedekleri** and keeps the last 90.
- **Manual:** Settings > export or restore a backup. Restoring replaces all existing data.
- **Merge without deleting:** drop a backup-format file into the app's Documents folder as `BirikimDefteri-ekle.json`. On next launch the app merges it into the existing data, matching people, locations and products by name and updating records with the same ID:

  ```bash
  xcrun devicectl device copy to --device <UDID> --domain-type appDataContainer \
    --domain-identifier com.kadirtuna.birikimdefteri --source ekle.json --destination Documents/BirikimDefteri-ekle.json
  ```

### Web version and sync

Each record is one Firestore document, `users/{uid}/items/{type}_{id}`, holding the record as backup-format JSON, an `updatedAt` time and a deletion marker; the last writer wins. The phone sends its changes, then reads what changed since its last read (by server time): two seconds after every save and every minute while the app is open. The web version listens live. Changes from either side are written to the change history, so undo and Deleted work on both. A sync that would delete more than half of the records (and more than 20) stops and asks first.

The values in `docs/app/config.js` and `CloudConfig` (`Models/CloudAuth.swift`) point at the owner's Firebase project. They are public identifiers; the security rules protect the data. For your own copy:

1. Create a Firebase project (the free Spark plan is enough). Under Authentication, enable Google and add `<you>.github.io` to the authorized domains.
2. Create a Firestore database in production mode and publish these rules with your own address:

   ```
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /users/{uid}/items/{item} {
         allow read, write: if request.auth != null && request.auth.uid == uid
           && request.auth.token.email == 'you@gmail.com'
           && request.auth.token.email_verified == true;
       }
     }
   }
   ```

3. Register a web app and copy its settings into `docs/app/config.js`. Register an iOS app with your bundle ID and put the project ID, the web API key and the iOS OAuth client ID (`CLIENT_ID` in `GoogleService-Info.plist`) into `CloudConfig`.
4. Turn on GitHub Pages for the `main` branch, `/docs` folder.

### Development

```bash
xcodebuild test -project BirikimDefteri.xcodeproj -scheme BirikimDefteri \
  -destination 'platform=iOS Simulator,name=iPhone 14' -parallel-testing-enabled NO
```

Parallel testing is off because it clones the simulator on every run and fills the disk.

To launch with demo data in the Simulator (Debug builds only; replaces existing data and skips the lock):

```bash
xcrun simctl launch booted com.kadirtuna.birikimdefteri -demoData
```

Other Debug-only launch arguments: `-startTab prices` (or `records`, `debts`, `settings`), `-expandInstitutions YES`, and `-widgetPreview YES`, which draws every widget size with the last saved prices.

### License

[MIT](LICENSE) © 2026 Kadir Tuna

---

<a id="turkce"></a>

## Türkçe

**Birikim Defteri**, altın, gümüş, döviz, fon ve TL birikimlerini; kimde, nerede ve ne maliyetle durduklarını takip eden kişisel bir iPhone uygulaması. Veriler cihazda durur. İnternete yalnızca herkese açık güncel fiyatları almak ve Google ile giriş yapıldıysa sahibinin kendi ücretsiz Firebase veritabanıyla eşitlemek için çıkılır; bu veritabanı bir web sürümünü de besler. Analitik ve reklam yok.

### Öne çıkanlar

- **Net varlık özeti:** varlıklar, borçlar ve kâr/zarar tek kartta; bugünkü değişim ve fiyatların son güncellenme saatiyle. Aşağı çekince fiyatlar yenilenir. Kişi filtresi (Herkes / tek kişi) ve ürüne, türe, kişiye ya da yere göre halka grafik; dilime dokununca tutarı ve payı görünür. 7 gün içindeki ödemeler Özet'te listelenir, Borçlar sekmesinde rozet çıkar.
- **Ortalama maliyet yöntemi:** bakiyeler hiçbir yerde saklanmaz; her zaman işlemlerden hesaplanır (kişi × ürün × yer). Satış, ortalama maliyetten düşer. Eldekinden fazla satış ve sonraki bir satışı karşılıksız bırakan düzenleme ya da silme engellenir.
- **Analiz:**
  - değer ve maliyet geçmişi; grafiğe dokunup herhangi bir günü görebilirsiniz
  - aynı geçmiş TL, dolar ya da gram altın cinsinden; enflasyonun ötesindeki gerçek büyümeyi görmek için
  - türlerin zaman içindeki payı
  - aylık alım ve satım
  - alış maliyetine göre ürün getirisi, ürünün piyasa fiyatındaki değişimden ayrı olarak
  - gerçekleşen kâr/zarar
  - borç/varlık oranı ve aylık taksit gibi temel göstergeler
  - paylaşılabilir, tek sayfalık aylık PDF rapor
- **Varlıklarım nerede?:** banka, aracı kurum ve fiziki yer başına içerik, toplam ve pay.
- **Aktarım:** varlığı bir yerden ötekine (ör. kasadan banka hesabına) sahte alım-satım yapmadan taşıma; maliyet de birlikte taşınır.
- **Hedefler:** net varlık ya da ürün miktarı hedefi (ör. 100 gr altın); ilerleme ve son 3 aydaki hıza göre tahmini tarih.
- **Güncel fiyatlar:** altın çeşitleri, bilezik ve gümüş için Kapalıçarşı alış fiyatı, dolar ve euro için TCMB kuru; her birinde 30 günlük mini grafik ve değişim rozeti. Fiyatlar her zaman elle de girilebilir.
- **Borçlar:** kredi, kredi kartı ve diğer; kuruma göre gruplama, türe göre ara toplamlar, aylık taksit toplamı. Her borcun ödeme geçmişi, ödenen kısmı gösteren halkası ve tahmini bitiş tarihi tutulur; kart son ödeme ve taksit günleri yerel bildirimle hatırlatılır.
- **Hızlı kayıt:** tutarlar yazılırken binlik ayraçla gösterilir (1.234,50), yeni kayıtta son kişi ve yer hazır gelir, bir kayıt kaydırarak ya da uzun basma menüsünden (Düzenle, Tekrarla, Aktar, Sil) bugünün tarihiyle tekrarlanır. Kayıtlarda arama var; ay başlıklarında o ayın toplam alım ve satımı yazar.
- **Hiçbir şey kaybolmaz:** işlem, aktarım, borç ve ödemelerdeki her değişiklik kaydedilir ve geri alınabilir. Silmeler (hedef, kişi, yer ve fiyat geçmişiyle ürünler dahil) ve yedekten geri yüklemeler Silinenler'de hep kalır, istendiğinde geri getirilir; geri yükleme de geri alınabilir.
- **Kurum fiyatları ve widget:** Fiyatlar ekranında altın, gümüş, dolar ve euro için bütün banka ve kuyumcuların alış ve satış fiyatları listelenir; önce sizin yerleriniz. Ana ekran ve kilit ekranı widget'ı aynısını sizin yerleriniz (ya da seçtikleriniz) için gösterir, yarım saatte bir kendini yeniler ve tutarlarınızı göstermez.
- **Siri ve Kısayollar:** "Birikim Defteri ile alım ekle" ile uygulamayı açmadan alım ya da satım eklenir; son kişi ve yer, güncel fiyat kullanılır. Kısayollar uygulamasında ve Eylem düğmesinde de çalışır.
- **Güvenlik:** zorunlu Face ID kilidi, cihaz şifresi yedekli. Uygulama değiştiricide içerik gizlenir; göz düğmesiyle yanınızda biri varken bütün tutarlar gizlenir.
- **Yedek ve dışa aktarma:** JSON dışa ve içe aktarma. Otomatik yedekler kullanıcının Mac'i tarafından iCloud Drive'a çekilir. İşlemler, varlıklar ve borçlar Excel'de doğrudan açılan CSV olarak dışa aktarılır.
- **Banka logoları:** Türkiye'deki 54 banka ve aracı kurum, saklama yeri ve borç adlarından tanınıp logosuyla gösterilir. Logolar tescilli marka olduğu için bu depoda yer almaz; `scripts/fetch-logos.py` onları kendi derlemeniz için kurumun sitesinden, sitede yalnızca küçük bir favicon varsa resmi App Store uygulamasından indirir. Logo yoksa kurum, marka renginde baş harf rozetiyle görünür.
- **Kullanım kılavuzu:** Ayarlar > Kullanım kılavuzu; her özelliğin ne işe yaradığı, nerede olduğu ve nasıl kullanıldığı, aramalı.
- **Web sürümü ve eşitleme:** Ayarlar > Bulut ve web'den Google ile giriş yapınca bütün kayıtlar sahibinin kendi Firestore veritabanıyla (ücretsiz Spark planı) eşitlenir. GitHub Pages'teki web sürümünde telefondaki her şey yapılır: alış, satış ve aktarım, borç ve ödeme, fiyat girme, geri alınabilen işlem geçmişi ve Silinenler. Verileri yalnızca sahibinin doğrulanmış Google hesabı okuyup yazabilir.
- **Yerel his:** açık ve koyu mod, koyu ve renklendirilmiş uygulama simgesi, Dynamic Type, dokunsal geri bildirim; çizilmiş ürün simgeleri (külçe, sikke, bilezik, döviz rozetleri).

### Teknoloji

| Katman | Kullanılan |
|---|---|
| Arayüz | SwiftUI (TabView, NavigationStack, List/Form), Dynamic Type, açık/koyu mod |
| Veri | SwiftData. Para ve miktarlar kayıpsız kalsın diye `Decimal`, metin olarak saklanır |
| Grafikler | Swift Charts: `SectorMark`, `AreaMark`, `LineMark`, `BarMark`, `RuleMark`, `chartXSelection` |
| Hesaplama | Saf Swift `PortfolioCalculator`; SwiftUI'dan bağımsız, birim testli |
| Güvenlik | LocalAuthentication (`deviceOwnerAuthentication`) |
| Sistem | WidgetKit (ayarlanabilir widget), UserNotifications (yerel hatırlatmalar), App Intents (Siri, Kısayollar), `ImageRenderer` → PDF, `fileExporter` (CSV/JSON) |
| Ağ | `URLSession`: herkese açık fiyat kaynakları; giriş yapıldıysa Google girişi ve Firestore |
| Eşitleme | Firestore REST API ve Google girişi (`ASWebAuthenticationSession` içinde PKCE'li OAuth, Firebase Auth REST); telefonda Firebase SDK'sı yok |
| Web | Düz JavaScript modülleri, Firebase JS SDK (Auth, çevrimdışı önbellekli Firestore), GitHub Pages; derleme adımı yok |
| Test | Swift Testing: 65 test, 21 grup |
| Araçlar | Elle yazılmış Xcode projesi (dosya sistemiyle eşitlenen gruplar), `xcodebuild`, `devicectl`, launchd |
| Bağımlılık | Yok. Üçüncü taraf paket kullanılmıyor. |

### Mimari

```mermaid
flowchart LR
    subgraph Cihaz["iPhone"]
        SD[("SwiftData<br/>kişi · yer · ürün · fiyat · işlem · borç · ödeme · hedef · geçmiş")]
        L["Ledger<br/>(anlık görüntü)"]
        PC["PortfolioCalculator<br/>saf hesaplama"]
        UI["SwiftUI ekranları<br/>Özet · Kayıtlar · Borçlar · Fiyatlar · Ayarlar · Analiz"]
        PU["PriceUpdater"]
        AB["AutoBackup<br/>Documents/Yedekler"]
        SD --> L --> PC --> UI
        UI -- "işlem / düzenleme" --> SD
        PU -- "PricePoint" --> SD
        L --> AB
    end
    TR["Truncgil Finans<br/>altın · gümüş"] --> PU
    TC["TCMB<br/>USD · EUR"] --> PU
    subgraph Mac["Mac (launchd, saatte bir)"]
        AI["auto-install.sh"]
    end
    AB -- "devicectl copy" --> AI --> IC[("iCloud Drive<br/>Birikim Defteri Yedekleri")]
    AI -- "imza 72 saat kala<br/>yeniden yükle" --> Cihaz
    SD <-->|"CloudSync<br/>(giriş yapıldıysa)"| FS[("Firestore<br/>users/uid/items")]
    FS <--> WEB["Web sürümü<br/>GitHub Pages"]
```

Görünümler, SwiftData sorgularından kurulan `Ledger` değerini ortamdan (environment) okur. Aşağıdakilerin hepsi SwiftUI'ı hiç bilmeyen `PortfolioCalculator` içindedir:

- ortalama maliyetli bakiyeler, aktarımlar ve satış doğrulama
- gruplama ve eksik fiyat
- kişi filtresi
- değer geçmişi ve gerçekleşen kâr/zarar
- aylık akış ve yer dökümü
- dolar ya da altın cinsinden değer, hedef ilerlemesi ve borç bitiş tahmini

### Proje yapısı

```
BirikimDefteri/
├── App/             Uygulama girişi, kök görünüm, Face ID kilidi
├── Core/            Saf katman: tipler, PortfolioCalculator, biçimlendirme (tr_TR), fiyat ayrıştırma
├── Models/          SwiftData modelleri, Ledger, değişiklik günlüğü, yedek (JSON), CSV dışa aktarma, hatırlatmalar, fiyat güncelleyici, otomatik yedek, bulut eşitleme, örnek veri
├── Views/           Özet, Kayıtlar, Borçlar, Fiyatlar, Ayarlar, Analiz; simgeler ve tema
└── Assets.xcassets  Uygulama simgesi, logo, renkler
BirikimDefteriWidget/ Widget eklentisi; Core/ klasörünü ve yerel logo kataloğunu uygulamayla paylaşır
BirikimDefteriTests/ Swift Testing birim testleri
scripts/             install.sh (cihaza yükleme), auto-install.sh (zamanlanmış yenileme ve yedek), fetch-logos.py (yerel banka logoları), app-icon.swift (uygulama simgesi)
docs/                GitHub Pages'ten yayımlanan web sürümü (index.html, app/); README görselleri
```

### Gizlilik

- Veriler cihazdaki SwiftData deposunda durur. Eşitleme isteğe bağlıdır: Google ile giriş yapıldıktan sonra kayıtlar sahibinin kendi Firestore veritabanında da tutulur ve güvenlik kuralları gereği yalnızca sahibin doğrulanmış Google hesabı okuyup yazabilir. Kendimize ait sunucu, analitik ya da reklam yok.
- Eşitleme yalnızca Google'a bağlanır: `accounts.google.com`, `oauth2.googleapis.com`, `identitytoolkit.googleapis.com`, `securetoken.googleapis.com` ve `firestore.googleapis.com`. Web sürümü ayrıca Firebase SDK'sını `www.gstatic.com`'dan yükler.
- İnternete giden istekler yalnızca herkese açık fiyat sayfalarına gider ve kişisel veri içermez: `finans.truncgil.com/today.json`, `www.tcmb.gov.tr/kurlar/today.xml`, `api.coingecko.com` (XAUT) ve `altin.doviz.com` / `kur.doviz.com` banka ve kuyumcu tabloları.
- Otomatik yedekler uygulamanın kendi klasöründe tutulur ve yalnızca kullanıcının kendi Mac'i tarafından kendi iCloud Drive'ına kopyalanır.
- Uygulama logo indirmez. `fetch-logos.py` Mac'te çalışır, logolar derleme sırasında uygulamaya eklenir.
- Depodaki örnek veriler (`DemoData.swift`) ve test verileri uydurmadır.

### Fiyat kaynakları

| Ürün | Kaynak | Fiyat |
|---|---|---|
| Gram, çeyrek, yarım, tam, Cumhuriyet, Reşat, Ata altın; 22/18/14 ayar | [Truncgil Finans](https://finans.truncgil.com/today.json) | Kapalıçarşı alış |
| Gram gümüş | Truncgil Finans | Alış |
| Dolar, euro | [TCMB](https://www.tcmb.gov.tr/kurlar/today.xml) (yedek: Truncgil) | Döviz alış |
| XAUT (aracı kurumdaki token altın) | [CoinGecko](https://www.coingecko.com/en/coins/tether-gold) | Ons piyasa fiyatı ÷ 31,1035, gram başına |
| Belirli bir banka ya da kuyumcudaki altın, gümüş, dolar, euro | [doviz.com](https://altin.doviz.com/fibabanka/gram-altin) karşılaştırma tabloları | O kurumun alış fiyatı |

Ürünler adlarından tanınır (`Core/Quotes.swift`). Fonların ve TL'nin fiyatı elle kalır. Truncgil yanıtı zaman zaman yarıda kesildiği için birkaç kez denenir; kesik yanıttaki değerler de ayıklanır. **Gösterilen değer, bozdurduğunuzda eline geçecek tutardan fazla olmaz.** Her bakiye durduğu yerin alış fiyatıyla değerlenir: bankadaki altın, gümüş, dolar ve euro o bankanın alışıyla; fiziki gram altın ve döviz büyük kuyumcuların (Kapalıçarşı, Altınkaynak, Harem, Odacı, Venüs) en düşük alışıyla; aracı kurumdaki (Midas) XAUT piyasa fiyatından en yüksek satış komisyonu (%0,20) ve %0,30 fiyat farkı payı düşülerek; tanınmayan bankada bütün bankaların en düşük alışıyla. Kurumun fiyatı alınamazsa genel fiyata olan son bilinen farkı korunur. Yere özel fiyatlar ürün × yer olarak saklanır (`PricePoint.locationID`).

### Kurulum

**Gereksinimler:** Xcode 16 veya üzeri (Xcode 27 ile geliştirildi), iOS 17 veya üzeri bir iPhone, ücretsiz bir Apple hesabı (Personal Team).

1. Xcode > Settings > Apple Accounts'tan Apple hesabınızı ekleyin, ardından **Manage Certificates… > + > Apple Development** ile sertifika oluşturun.
2. iPhone'u kabloyla bağlayıp **Bu Bilgisayara Güven** deyin. **Ayarlar > Gizlilik ve Güvenlik > Geliştirici Modu**'nu açın.
3. Derleyip yükleyin. Betik, imza takımını sertifikanızdan kendisi okur:

   ```bash
   ./scripts/install.sh
   ```

4. İlk açılışta iPhone'da **Ayarlar > Genel > VPN ve Aygıt Yönetimi**'nden geliştiriciye **Güven** deyin.

Kendi kopyanız için `PRODUCT_BUNDLE_IDENTIFIER` değerini değiştirin. Xcode'dan çalıştıracaksanız Signing & Capabilities'te takımınızı seçin.

### Ücretsiz imzanın 7 günlük süresi

Ücretsiz hesapla imza 7 gün geçerli. Aşağıdaki komut, saatte bir çalışan bir launchd görevi kurar:

```bash
./scripts/auto-install.sh --enable
```

Görev her çalıştığında:
- iPhone'daki yeni yedekleri iCloud Drive'a çeker,
- imzanın bitmesine 5 günden az kaldığında uygulamayı kablosuz ya da kabloyla yeniden yükler; başarılı olana kadar saatte bir dener (Mac uyanık olmalı; uykudaki MacBook ya da Wi-Fi'de uyuyan iPhone o saati kaçırır). Derleme iPhone'u beklemez (genel iOS hedefi), yükleme iPhone kilitliyken de çalışır. 2 günden fazla süre varken yalnızca iPhone kilitliyken yükler; böylece açık uygulama hiç kapanmaz,
- her şey yolundaysa sessiz kalır. Yalnızca yenileme zamanı gelip yenileme yapılamadığında Mac bildirimiyle sebebini ve çözümünü söyler: Xcode'daki Apple hesabı çıkış yapmış, iPhone'a ulaşılamıyor, son gün Mac'in ekranı hep kilitli kalmış ya da derleme hatası. Yenileme 5 gün önceden başladığı için Xcode'un çıkış yaptığı günler önce bildirilir. Aynı uyarı günde en çok bir kez tekrarlanır (son gün ulaşılamayan iPhone için iki kez); sorun sonradan çözülürse bir kez haber verir. Yedek uyarısı yalnızca iPhone'daki yedekler 7 gün boyunca hiç okunamadıysa çıkar; yeni yedek olmaması, uygulamanın kullanılmadığı anlamına gelir.

İmza bir kez dolduysa Apple iPhone'u takımın cihaz listesinden de çıkarabiliyor; betik o zaman iPhone'u, doğrudan ona yönelik bir derlemeyle yeniden kaydeder. Bunun için iPhone'un kilidi açık olmalı.

Xcode'un bilinen bir hatası var: `xcodebuild` hesabın anahtarını o an okuyamazsa Apple hesabını Xcode'un hesap listesinden siliyor (anahtarın kendisi anahtar zincirinde kalıyor). Bildirilen tetikleyici, Mac'in ekranının kilitli olması. Bu yüzden betik Mac'in ekranı kilitliyken derlemez, bir sonraki saatte yeniden dener (ekranın durumu okunamazsa derler). `install.sh`, hesap listesinin özel bir kopyasını `build/` içinde tutar (git dışında, yalnızca sizin okuyabileceğiniz). Bir derleme hesabı yine silerse betik listeyi bu kopyadan geri yazar ve bir kez daha dener; o an Xcode açıksa Xcode'un kapanmasını bekler ve (günde en çok bir kez) Xcode'dan Cmd+Q ile çıkmanızı söyler. Giriş yapmanızı yalnızca geri yazılan hesap da işe yaramazsa ister. Her çalışmada Mac ekranının durumu kayda yazılır.

Son çare olarak uygulama, imzasının bitiş tarihini kendi profilinden okur. Mac normalde 4-5 gün önceden yenilediği için 72 saatten az kaldıysa yenileme gecikmiş demektir ve Özet'te en olası sebebi (Xcode'daki Apple hesabının çıkış yapması) söyleyen bir uyarı çıkar. Uygulama kendi bildirimini zamanlamaz: Mac'in bu arada yenileyip yenilemediğini bilemez, böyle bir bildirim yersiz olabilir.

Yükleme her seferinde uygulama ve widget için yeni 7 günlük profiller alır; veriler silinmez. Ücretsiz hesap App Group'a izin vermediği için uygulama ile widget fiyatları ortak bir Anahtar Zinciri grubunda paylaşır (`*.entitlements`). Telefonun Mac ile aynı ağda olması yeterli. Kayıt `~/Library/Logs/BirikimDefteri/auto-install.log` dosyasında; kaldırmak için `--disable`.

### Yedekleme ve geri yükleme

- **Otomatik:** Uygulama, veriler değiştikçe `Documents/Yedekler` klasörüne tarihli bir JSON yazar ve son 30'unu tutar. Mac'teki görev bunları **iCloud Drive > Birikim Defteri Yedekleri** klasörüne çeker ve son 90'ını tutar.
- **Elle:** Ayarlar > Yedeği dışa aktar / Yedekten geri yükle. Geri yükleme mevcut verinin yerine geçer.
- **Silmeden ekleme:** Yedek biçimindeki bir dosya uygulamanın Documents klasörüne `BirikimDefteri-ekle.json` adıyla bırakılırsa, uygulama açılışta onu mevcut verilere ekler. Kişi, yer ve ürünleri adla eşleştirir; aynı kimlikli kayıtları günceller:

  ```bash
  xcrun devicectl device copy to --device <UDID> --domain-type appDataContainer \
    --domain-identifier com.kadirtuna.birikimdefteri --source ekle.json --destination Documents/BirikimDefteri-ekle.json
  ```

### Web sürümü ve eşitleme

Her kayıt bir Firestore belgesidir: `users/{uid}/items/{tür}_{kimlik}`. Belgede kaydın yedek biçimindeki JSON'u, `updatedAt` zamanı ve silme işareti durur; son yazan kazanır. Telefon önce kendi değişikliklerini gönderir, sonra son okumasından bu yana değişenleri (sunucu saatine göre) okur: her kayıttan iki saniye sonra ve uygulama açıkken dakikada bir. Web sürümü değişiklikleri canlı dinler. İki taraftaki değişiklikler de işlem geçmişine yazılır; geri alma ve Silinenler ikisinde de çalışır. Kayıtların yarısından fazlasını (ve 20'den fazlasını) silecek bir eşitleme durur ve önce sorar.

`docs/app/config.js` ve `CloudConfig` (`Models/CloudAuth.swift`) içindeki değerler sahibinin Firebase projesini gösterir. Bunlar herkese açık kimliklerdir; veriyi güvenlik kuralları korur. Kendi kopyanız için:

1. Bir Firebase projesi açın (ücretsiz Spark planı yeterli). Authentication'da Google'ı etkinleştirin, yetkili alanlara `<siz>.github.io` ekleyin.
2. Production modunda bir Firestore veritabanı oluşturup şu kuralları kendi adresinizle yayımlayın:

   ```
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /users/{uid}/items/{item} {
         allow read, write: if request.auth != null && request.auth.uid == uid
           && request.auth.token.email == 'siz@gmail.com'
           && request.auth.token.email_verified == true;
       }
     }
   }
   ```

3. Bir web uygulaması kaydedip ayarlarını `docs/app/config.js` dosyasına yazın. Kendi paket kimliğinizle bir iOS uygulaması kaydedin; proje kimliğini, web API anahtarını ve iOS OAuth istemci kimliğini (`GoogleService-Info.plist` içindeki `CLIENT_ID`) `CloudConfig`'e yazın.
4. GitHub Pages'i `main` dalı, `/docs` klasörü için açın.

### Geliştirme

```bash
xcodebuild test -project BirikimDefteri.xcodeproj -scheme BirikimDefteri \
  -destination 'platform=iOS Simulator,name=iPhone 14' -parallel-testing-enabled NO
```

Paralel test, her çalıştırmada simülatörün bir kopyasını oluşturup diski doldurduğu için kapalı.

Örnek veriyle simülatörde açmak için (yalnızca Debug derleme; mevcut veriyi siler, kilidi atlar):

```bash
xcrun simctl launch booted com.kadirtuna.birikimdefteri -demoData
```

Yalnızca Debug derlemede çalışan diğer açılış argümanları: `-startTab prices` (ya da `records`, `debts`, `settings`), `-expandInstitutions YES` ve widget'ın bütün boyutlarını son kaydedilen fiyatlarla çizen `-widgetPreview YES`.

### Lisans

[MIT](LICENSE) © 2026 Kadir Tuna
