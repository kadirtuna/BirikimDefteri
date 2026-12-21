# install.sh ile auto-install.sh'nin ortak yardımcıları. Doğrudan çalıştırılmaz, `source` edilir.

# install.sh'nin çıkış kodları; otomatik yenileme bunlara göre doğru bildirimi gösterir.
EXIT_NO_ACCOUNT=3
EXIT_UNREACHABLE=4
# ONLY_WHEN_LOCKED=1 iken telefon kullanımdaydı (kilidi açık); açık uygulamayı kapatmamak için yüklenmedi.
EXIT_IN_USE=5
# İmza anahtarına o an erişilemedi (errSecInternalComponent); geçici.
EXIT_MAC_BUSY=6

# iPhone kilitli mi? 0: kilitli, 1: kilidi açık, 2: ulaşılamadı.
device_lock_state() {
    local json; json="$(mktemp)"
    if ! xcrun devicectl --timeout 30 device info lockState --device "$1" --json-output "$json" >/dev/null 2>&1; then
        rm -f "$json"; return 2
    fi
    local state=0
    /usr/bin/python3 -I -c 'import json, sys; sys.exit(0 if json.load(open(sys.argv[1]))["result"].get("passcodeRequired") else 1)' "$json" || state=$?
    rm -f "$json"
    return "$state"
}

# Xcode'un ayar alanı ve uygulama adı; testler bunları zararsız değerlerle değiştirir.
XCODE_PREFS="${XCODE_PREFS:-com.apple.dt.Xcode}"
XCODE_PROCESS="${XCODE_PROCESS:-Xcode}"
ACCOUNT_KEY="DVTDeveloperAccountManagerAppleIDLists"
# Xcode'daki hesap listesinin kopyası. Apple kimliğini içerir: yalnızca bu Mac'te, git dışında durur.
ACCOUNT_BACKUP="${ACCOUNT_BACKUP:-build/xcode-accounts-backup.plist}"

# Xcode'da Apple hesabı var mı? 0: var, 1: yok, 2: bilinmiyor (Xcode ayar biçimi tanınmadı).
# Ücretsiz hesapta 7 günlük imzayı Apple yalnızca Xcode'da oturum açıkken verir.
xcode_account_state() {
    defaults export "$XCODE_PREFS" - 2>/dev/null | /usr/bin/python3 -I -c '
import plistlib, sys
try:
    lists = plistlib.loads(sys.stdin.buffer.read()).get(sys.argv[1])
except Exception:
    sys.exit(2)
if not isinstance(lists, dict):
    sys.exit(2)
sys.exit(0 if any(isinstance(value, list) and value for value in lists.values()) else 1)
' "$ACCOUNT_KEY"
}

# Xcode'un bilinen hatası: xcodebuild hesabın anahtarını o an okuyamazsa (bildirilen tetikleyici: Mac'in ekranı
# kilitli) hesabı Xcode'un listesinden siler; anahtarın kendisi anahtar zincirinde kalır. Aşağıdakiler bunun için.

# Mac'in ekranı kilitli mi? 0: kilitli ya da oturum ekranda değil, 1: açık, 2: bilinmiyor.
mac_screen_state() {
    ioreg -n Root -d1 -a 2>/dev/null | /usr/bin/python3 -I -c '
import os, plistlib, sys
try:
    users = plistlib.loads(sys.stdin.buffer.read()).get("IOConsoleUsers", [])
    for user in users:
        if user.get("kCGSSessionUserIDKey") == os.getuid():
            locked = user.get("CGSSessionScreenIsLocked", False) or not user.get("kCGSSessionOnConsoleKey", False)
            sys.exit(0 if locked else 1)
except Exception:
    sys.exit(2)
sys.exit(0)
'
}

mac_screen_text() {
    local state=0
    mac_screen_state || state=$?
    case "$state" in 0) echo "kilitli" ;; 1) echo "açık" ;; *) echo "bilinmiyor" ;; esac
}

# Hesap listesi boş değilse kopyasını alır (dosyayı yalnızca kullanıcı okuyabilir).
save_account_backup() {
    mkdir -p "$(dirname "$ACCOUNT_BACKUP")"
    local tmp; tmp="$(mktemp)"
    if defaults export "$XCODE_PREFS" - 2>/dev/null | /usr/bin/python3 -I -c '
import plistlib, sys
lists = plistlib.loads(sys.stdin.buffer.read()).get(sys.argv[2])
if not isinstance(lists, dict) or not any(isinstance(v, list) and v for v in lists.values()):
    sys.exit(1)
with open(sys.argv[1], "wb") as f:
    plistlib.dump(lists, f)
' "$tmp" "$ACCOUNT_KEY"; then
        mv "$tmp" "$ACCOUNT_BACKUP" || { rm -f "$tmp"; return 1; }
    else
        rm -f "$tmp"
        return 1
    fi
}

# Hesap listesini kopyasından geri yazar; Xcode'un öteki ayarlarına dokunmaz. Xcode açıkken yazmaz, çünkü Xcode
# kapanırken kendi listesini geri yazar. 0: hesap geri geldi, 3: Xcode açık (sonra denenebilir), 1: yapılamadı.
restore_account_backup() {
    [[ -f "$ACCOUNT_BACKUP" ]] || return 1
    pgrep -x "$XCODE_PROCESS" >/dev/null && return 3
    local value
    value="$(/usr/bin/python3 -I -c '
import plistlib, sys
lists = plistlib.load(open(sys.argv[1], "rb"))
if not isinstance(lists, dict) or not any(isinstance(v, list) and v for v in lists.values()):
    sys.exit(1)
xml = plistlib.dumps(lists).decode()
print(xml[xml.index("<dict>"):xml.rindex("</dict>") + len("</dict>")])
' "$ACCOUNT_BACKUP")" || return 1
    defaults write "$XCODE_PREFS" "$ACCOUNT_KEY" "$value" || return 1
    xcode_account_state || return 1
}

NO_ACCOUNT_HELP="Xcode'da oturum açık bir Apple hesabı yok; Apple yeni 7 günlük imza vermiyor.
  Xcode > Settings (Ayarlar) > Apple Accounts'ta hesap listede görünüyorsa üstüne tıklayıp Sign In…'e,
  görünmüyorsa + düğmesine basarak Apple hesabınızla yeniden giriş yapın; sonra ./scripts/install.sh
  komutunu çalıştırın. Uygulamadaki veriler silinmez."
