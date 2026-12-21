#!/usr/bin/env bash
# launchd saatte bir çalıştırır; Mac uykudaysa uyanınca çalışır.
# 1. Uygulamanın iPhone'da yazdığı JSON yedeklerini iCloud Drive > Birikim Defteri Yedekleri'ne çeker.
# 2. İmzanın bitmesine 5 günden az kaldıysa uygulamayı iPhone'a yeniden yükler (başlatmaz). Derleme telefona
#    bakmaz, yükleme kilitli telefona da yapılır. 2 günden fazla süre varken yalnızca telefon kilitliyken yükler
#    (yükleme açık uygulamayı kapatır). iPhone uykudayken Wi-Fi'den yanıt vermeyebilir; saatlik deneme bu yüzden.
# 3. Yalnızca yenileme zamanı gelip yenileme yapılamadığında bildirim gösterir (ör. Xcode'daki Apple hesabının
#    oturumu kapanmış); sebebini ve ne yapılacağını söyler, aynı uyarıyı günde en çok bir kez tekrarlar.
# 4. Xcode'un bilinen bir hatasına karşı: xcodebuild, hesabın anahtarını o an okuyamazsa Apple hesabını Xcode'un
#    listesinden siliyor (bildirilen tetikleyici Mac'in ekranının kilitli olması). Bu yüzden derleme yalnızca Mac'in
#    ekranı açıkken yapılır; hesap yine de silinirse liste install.sh'nin aldığı kopyadan geri yazılıp bir kez daha
#    denenir. Kayıtta her çalışmada Mac ekranının durumu yazar.
# Her şey yolundaysa hiçbir bildirim göstermez; sorun sonradan çözülürse bunu bir kez haber verir.
# iPhone kabloyla bağlı ya da Mac ile aynı ağda olmalı.
#
#   ./scripts/auto-install.sh             Şimdi kontrol et, gerekirse yükle
#   ./scripts/auto-install.sh --force     Süreye bakmadan yeniden yükle
#   ./scripts/auto-install.sh --enable    Zamanlanmış görevi kur
#   ./scripts/auto-install.sh --disable   Zamanlanmış görevi kaldır
#
# Kayıt: ~/Library/Logs/BirikimDefteri/auto-install.log
set -uo pipefail

cd "$(dirname "$0")/.."
ROOT="$(pwd)"
source scripts/lib.sh
LABEL="com.kadirtuna.birikimdefteri.autoinstall"
AGENT="$HOME/Library/LaunchAgents/$LABEL.plist"
LOG_DIR="${LOG_DIR:-$HOME/Library/Logs/BirikimDefteri}"
LOG="$LOG_DIR/auto-install.log"
STATE="build/installed-profile-expiry"
RENEW_BEFORE_HOURS=120     # 5 gün: Mac'in açık, iPhone'un aynı Wi-Fi'de olduğu bir saate denk gelme şansı yüksek
QUIET_INSTALL_HOURS=48     # bundan fazla süre varken yalnızca iPhone kilitliyken (kullanılmıyorken) yükle
NOTIFY_STATE="${NOTIFY_STATE:-build/notified}"
INSTALL_CMD="${INSTALL_CMD:-./scripts/install.sh}"   # testler sahte bir yükleyiciyle değiştirir
# Xcode hesabı derleme sırasında silindi ama liste o an geri yazılamadı (Xcode açıktı); sonraki denemede yazılır.
ACCOUNT_DROPPED="${ACCOUNT_DROPPED:-build/xcode-account-dropped}"
EXIT_MAC_LOCKED=7          # Mac'in ekranı kilitli; derleme ekran açıkken yapılacak
BUNDLE_ID="com.kadirtuna.birikimdefteri"
ICLOUD="$HOME/Library/Mobile Documents/com~apple~CloudDocs"
if [[ -d "$ICLOUD" ]]; then
    BACKUP_DIR="$ICLOUD/Birikim Defteri Yedekleri"
else
    BACKUP_DIR="$HOME/Documents/Birikim Defteri Yedekleri"
fi
KEEP_BACKUPS=90
STALE_BACKUP_DAYS=7
LAST_BACKUP_CHECK="build/last-backup-check"   # telefondaki yedeklerin en son eksiksiz okunduğu an

notify() {
    osascript -e "display notification \"$1\" with title \"Birikim Defteri\"" >/dev/null 2>&1 || true
}

# Aynı türdeki uyarıyı `hours` saatte en çok bir kez gösterir (görev saatlik çalışıyor).
notify_every() {
    local key="$1" hours="$2" message="$3" last_time=0
    mkdir -p "$NOTIFY_STATE"
    [[ -f "$NOTIFY_STATE/$key" ]] && last_time="$(cat "$NOTIFY_STATE/$key")"
    (( $(date +%s) - ${last_time:-0} < hours * 3600 )) && return
    date +%s >"$NOTIFY_STATE/$key"
    notify "$message"
}

to_epoch() { date -j -u -f "%Y-%m-%dT%H:%M:%SZ" "$1" +%s 2>/dev/null; }
to_local() { date -j -f "%s" "$1" "+%d.%m.%Y %H:%M"; }

case "${1:-}" in
--enable)
    mkdir -p "$(dirname "$AGENT")" "$LOG_DIR"
    cat >"$AGENT" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>$LABEL</string>
    <key>ProgramArguments</key>
    <array>
        <string>/bin/bash</string>
        <string>$ROOT/scripts/auto-install.sh</string>
    </array>
    <key>StartInterval</key>
    <integer>3600</integer>
    <key>EnvironmentVariables</key>
    <dict>
        <key>PATH</key>
        <string>/usr/bin:/bin:/usr/sbin:/sbin</string>
    </dict>
</dict>
</plist>
EOF
    launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true
    if launchctl bootstrap "gui/$(id -u)" "$AGENT"; then
        echo "Zamanlanmış görev kuruldu: saatte bir. Kayıt: $LOG"
        exit 0
    fi
    echo "Zamanlanmış görev kurulamadı." >&2
    exit 1
    ;;
--disable)
    launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true
    rm -f "$AGENT"
    echo "Zamanlanmış görev kaldırıldı."
    exit 0
    ;;
--force | "")
    ;;
*)
    echo "Kullanım: $0 [--force | --enable | --disable]" >&2
    exit 2
    ;;
esac

mkdir -p "$LOG_DIR"
exec > >(tee -a "$LOG") 2>&1
echo "=== $(date '+%d.%m.%Y %H:%M:%S') kontrol (Mac ekranı: $(mac_screen_text))"

# Telefondaki yedeklerden Mac'te olmayanları kopyalar, en eski fazlalıkları siler.
pull_backups() {
    local udid listing names copied=0
    udid="$(cat build/device-udid 2>/dev/null)"
    [[ -n "$udid" ]] || { echo "Yedek: cihaz henüz bilinmiyor (önce install.sh çalışmalı)."; return 1; }
    mkdir -p "$BACKUP_DIR" || { echo "Yedek: klasör oluşturulamadı: $BACKUP_DIR"; return 1; }
    xcrun devicectl --timeout 25 device info lockState --device "$udid" >/dev/null 2>&1 \
        || { echo "Yedek: iPhone'a ulaşılamadı, bu sefer yedek alınmadı."; return 1; }
    listing="$(mktemp)"
    xcrun devicectl device info files --device "$udid" --domain-type appDataContainer \
        --domain-identifier "$BUNDLE_ID" --subdirectory "Documents/Yedekler" --json-output "$listing" >/dev/null 2>&1
    names="$(/usr/bin/python3 -I -c '
import json, sys
try:
    files = json.load(open(sys.argv[1]))["result"]["files"]
except Exception:
    sys.exit(1)
for f in files:
    name = f.get("name", "")
    if name.startswith("BirikimDefteri-") and name.endswith(".json"):
        print(name)
' "$listing")" || { rm -f "$listing"; echo "Yedek: telefondaki dosya listesi okunamadı."; return 1; }
    rm -f "$listing"
    while IFS= read -r name; do
        [[ -n "$name" && ! -f "$BACKUP_DIR/$name" ]] || continue
        if xcrun devicectl device copy from --device "$udid" --domain-type appDataContainer \
            --domain-identifier "$BUNDLE_ID" --source "Documents/Yedekler/$name" --destination "$BACKUP_DIR/$name" >/dev/null 2>&1; then
            copied=$((copied + 1))
        fi
    done <<<"$names"
    ls -1 "$BACKUP_DIR" 2>/dev/null | grep -E '^BirikimDefteri-.*\.json$' | sort -r | tail -n +$((KEEP_BACKUPS + 1)) \
        | while IFS= read -r old; do rm -f "$BACKUP_DIR/$old"; done
    echo "Yedek: $copied yeni dosya → $BACKUP_DIR"
    date +%s >"$LAST_BACKUP_CHECK"
}

# Uygulama kullanılmadıysa yeni yedek de yazılmaz; bu bir sorun değil. Uyarı yalnızca telefondaki yedekler
# günlerdir hiç okunamadıysa çıkar.
if pull_backups; then
    rm -f "$NOTIFY_STATE/backup"
else
    last_check="$(cat "$LAST_BACKUP_CHECK" 2>/dev/null)"
    [[ -n "$last_check" ]] || { date +%s >"$LAST_BACKUP_CHECK"; last_check="$(date +%s)"; }
    if (( ($(date +%s) - last_check) / 86400 >= STALE_BACKUP_DAYS )); then
        notify_every backup 24 "$STALE_BACKUP_DAYS gündür iPhone'daki yedekler alınamadı. iPhone'u Mac ile aynı Wi-Fi'de bırakın ya da kabloyla bağlayın."
    fi
fi

expiry_epoch="$(to_epoch "$(cat "$STATE" 2>/dev/null)")"
hours_left=""
[[ -n "$expiry_epoch" ]] && hours_left=$(( (expiry_epoch - $(date +%s)) / 3600 ))
if [[ -n "$hours_left" ]] && (( hours_left < 0 )); then
    expiry_note="İmzanın süresi $(to_local "$expiry_epoch") tarihinde doldu; uygulama şu an açılmıyor."
elif [[ -n "$hours_left" ]]; then
    expiry_note="İmza $(to_local "$expiry_epoch") tarihinde doluyor."
else
    expiry_note=""
fi

# Yalnızca kayda geçer; bildirim, yenileme zamanı gelip yenileme bu yüzden yapılamazsa gösterilir.
account_state=0
xcode_account_state || account_state=$?
(( account_state == 1 )) && echo "Xcode'da Apple hesabı yok. $expiry_note"
# Hesap listede: bekleyen bir geri yükleme kalmadı (kullanıcının sonradan kendisi sildiği hesap geri yazılmasın).
(( account_state == 0 )) && rm -f "$ACCOUNT_DROPPED"

if [[ "${1:-}" != "--force" && -n "$hours_left" ]] && (( hours_left > RENEW_BEFORE_HOURS )); then
    echo "İmza $(to_local "$expiry_epoch") tarihine kadar geçerli ($hours_left saat kaldı); yenileme gerekmiyor."
    echo "=== bitti (0)"
    exit 0
fi

# Ekran kilitliyken derlenirse xcodebuild Xcode'daki hesabı silebiliyor. Hesap zaten yoksa install.sh derlemeden
# durur; o zaman beklemeye gerek yok, kullanıcıya giriş yapması söylenir. Ekranın durumu okunamazsa derlenir.
screen_state=0
mac_screen_state || screen_state=$?
if (( screen_state == 0 )) && { (( account_state != 1 )) || [[ -f "$ACCOUNT_DROPPED" ]]; }; then
    echo "Mac'in ekranı kilitli; Xcode hesabı silinmesin diye yenileme ekran açıkken yapılacak."
    if [[ -z "$hours_left" ]] || (( hours_left < 24 )); then
        notify_every unreachable 12 "İmza yenilenemedi: Mac'in ekranı kilitli. $expiry_note Mac'in kilidini aç; gerisini Mac kendisi yapar."
    fi
    echo "=== bitti ($EXIT_MAC_LOCKED)"
    exit "$EXIT_MAC_LOCKED"
fi

restored=0
if (( account_state != 0 )) && [[ -f "$ACCOUNT_DROPPED" ]]; then
    restore_status=0
    restore_account_backup || restore_status=$?
    if (( restore_status == 0 )); then
        rm -f "$ACCOUNT_DROPPED"
        account_state=0
        restored=1
        echo "Xcode'un sildiği hesap yedekten geri yüklendi."
    elif (( restore_status == 3 )); then
        echo "Xcode hâlâ açık; silinen hesap Xcode kapanınca geri yüklenecek."
    else
        rm -f "$ACCOUNT_DROPPED"   # geri yükleme mümkün değil; kullanıcıdan giriş istenir
    fi
fi

only_when_locked=1
[[ "${1:-}" == "--force" || -z "$hours_left" ]] && only_when_locked=0
[[ -n "$hours_left" ]] && (( hours_left <= QUIET_INSTALL_HOURS )) && only_when_locked=0
run_install() { ONLY_WHEN_LOCKED="$only_when_locked" SKIP_LAUNCH=1 "$INSTALL_CMD"; }
run_install
status=$?
# Derleme başında hesap vardı ama xcodebuild "No Accounts" dedi.
if (( status == EXIT_NO_ACCOUNT && account_state == 0 )); then
    now_state=0
    xcode_account_state || now_state=$?
    if (( now_state == 0 )); then
        echo "Hesap Xcode'un listesinde duruyor ama Apple oturumu kabul etmedi; Xcode'da yeniden giriş gerekiyor."
    elif (( restored )); then
        echo "Xcode, geri yüklenen hesabı da derleme sırasında sildi; Xcode'da yeniden giriş gerekiyor."
    else
        echo "Xcode, derleme sırasında Apple hesabını listesinden sildi (Mac ekranı: $(mac_screen_text))."
        restore_status=0
        restore_account_backup || restore_status=$?
        if (( restore_status == 0 )); then
            restored=1
            echo "Hesap yedekten geri yüklendi; yeniden deneniyor."
            run_install
            status=$?
            (( status == EXIT_NO_ACCOUNT )) && echo "Geri yüklenen hesap da kullanılamadı; Xcode'da yeniden giriş gerekiyor."
        elif (( restore_status == 3 )); then
            touch "$ACCOUNT_DROPPED"
            echo "Xcode açık olduğu için hesap şimdi geri yüklenemedi; Xcode kapanınca bir sonraki denemede yüklenecek."
        else
            echo "Hesap yedekten geri yüklenemedi (yedek yok ya da yazılamadı); Xcode'da yeniden giriş gerekiyor."
        fi
    fi
fi
if (( status == 0 )); then
    new_epoch="$(to_epoch "$(cat "$STATE" 2>/dev/null)")"
    echo "İmza yenilendi; yeni geçerlilik: $(to_local "${new_epoch:-$(date +%s)}")"
    # Sessiz çalışır; yalnızca daha önce bir sorun bildirildiyse çözüldüğünü haber verir.
    warned=0
    for key in account unreachable build; do [[ -f "$NOTIFY_STATE/$key" ]] && warned=1; done
    if (( warned )); then
        notify "İmza yenilendi, sorun çözüldü. Yeni geçerlilik: $(to_local "${new_epoch:-$(date +%s)}")"
    fi
    rm -f "$NOTIFY_STATE/account" "$NOTIFY_STATE/unreachable" "$NOTIFY_STATE/build" "$ACCOUNT_DROPPED"
    echo "=== bitti (0)"
    exit 0
fi

case "$status" in
"$EXIT_NO_ACCOUNT")
    # Yenileme zamanı geldi ama Apple yeni imza vermiyor. Hesap Xcode açıkken silindiyse Xcode'dan çıkmak yeter;
    # yoksa düzeltmek (yeniden giriş) yalnızca kullanıcının elinde.
    if [[ -f "$ACCOUNT_DROPPED" ]]; then
        notify_every account 24 "İmza yenilenemedi: Xcode açıkken Apple hesabı Xcode'un listesinden silindi. $expiry_note Xcode'dan Cmd+Q ile çık; Mac hesabı geri yükleyip imzayı kendisi yeniler."
    else
        notify_every account 24 "İmza yenilenemedi: Xcode'da Apple hesabının oturumu kapanmış. $expiry_note Xcode > Ayarlar > Apple Accounts'ta hesabına tıklayıp Sign In… ile (hesap yoksa + ile) giriş yap; gerisini Mac kendisi yapar."
    fi
    ;;
"$EXIT_IN_USE")
    echo "iPhone kullanımda; açık uygulamayı kapatmamak için bir sonraki denemeye bırakıldı."
    ;;
"$EXIT_UNREACHABLE" | "$EXIT_MAC_BUSY")
    # Telefon uykudayken ya da Mac'in ekranı kilitliyken sık olur; yalnızca süre azaldıysa ve 12 saatte bir uyar.
    if [[ -z "$hours_left" ]] || (( hours_left < 24 )); then
        if (( status == EXIT_UNREACHABLE )); then
            reason="iPhone'a ulaşılamadı. $expiry_note iPhone'u Mac ile aynı Wi-Fi'de bırakın (kilitli olabilir) ya da kabloyla bağlayın."
        else
            reason="Mac'in imza anahtarına erişilemedi. $expiry_note Mac'in kilidini açık bırakın."
        fi
        notify_every unreachable 12 "İmza yenilenemedi: $reason"
    fi
    ;;
*)
    notify_every build 24 "İmza yenilenemedi: derleme hatası. $expiry_note Ayrıntılar: $LOG"
    ;;
esac
echo "=== bitti ($status)"
exit "$status"
