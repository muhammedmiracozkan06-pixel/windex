#!/bin/bash

# WindexOS Kurulum Sihirbazı - Wind Developers Mobile and Software
# Geliştirici: Mirac

# Gerekli araç kontrolü
if ! command -v yad &> /dev/null; then
    sudo apt update && sudo apt install yad -y
fi

# TEMA AYARLARI (Windows Tarzı Modern Yeşil)
BG_GREEN="#e8f5e9"
TEXT_GREEN="#1b5e20"

# BÖLÜM 1: HOŞ GELDİNİZ VE KOŞULLAR
yad --title="WindexOS Setup" --window-icon="distributor-logo" \
    --text="<span font='18' color='$TEXT_GREEN'><b>WindexOS'a hoş geldiniz.</b></span>\n\nDevam etmek için hüküm ve koşulları kabul edin.\n\n<span foreground='gray'>Wind 2026® | Destek</span>" \
    --button="İptal:1" --button="Kabul Ediyorum:0" \
    --width=600 --height=400 --center

if [ $? -ne 0 ]; then exit 1; fi

# BÖLÜM 2: ÜLKE SEÇİMİ
yad --title="Bölge Ayarları" \
    --text="Ülkenizi seçin:" \
    --form --field="Ülke:CB"!"Türkiye|ABD|Almanya|İngiltere" \
    --button="Devam:0" --button="Destek:1" --center

# BÖLÜM 3: YÜKLEME VE OPTİMİZE
(
echo "33" ; echo "# Windex os yükleniyor..." ; sleep 2
echo "100" ; echo "# Yükleme tamamlandı optimize süreci başlıyor." ; sleep 1
) | yad --progress --title="Yükleniyor" --width=400 --auto-close --center

(
echo "50" ; echo "# Optimize ediliyor...." ; sleep 2
echo "100" ; echo "# Optimizasyon tamam." ; sleep 1
) | yad --progress --title="Optimize" --width=400 --auto-close --center

# BÖLÜM 4: PROFİL VE ADLANDIRMA
USER_INFO=$(yad --title="Kullanıcı Profili" \
    --text="Bu bilgisayar kim/ne olarak kullanılacak?" \
    --form --field="Profil:CB"!"Normal kullanıcı(adminstrator)|İş resmi profili" \
    --field="Bu bilgisayara ad verin:" \
    --button="Devam:0" --center)

# BÖLÜM 5: DONANIM SEÇİMİ
yad --title="Donanım Optimizasyonu" \
    --text="Bilgisayarınızın özelliklerini seçin:" \
    --form --field="Ram kapasitesi:CB"!"4GB|8GB|16GB|32GB+" \
    --field="Hdd mi ssd mi?:CB"!"SSD|HDD" \
    --button="Devam:0" --center

(
echo "100" ; echo "# Seçime göre optimize ediliyor..." ; sleep 2
) | yad --progress --title="Son Optimize" --width=400 --auto-close --center

# BÖLÜM 6: AĞ BAĞLANTISI
yad --title="Ağ Bağlantısı" \
    --text="Hadi sizi bir ağa bağlayalım.\nMevcut ağlar:" \
    --form --field="Ağ Seçin:CB"!"Ev_WiFi|Windex_Net|Mobil_Veri" \
    --field="Şifre::H" \
    --button="Bağlantım yok:1" --button="Devam:0" --center

# FİNAL: YENİDEN BAŞLATMA VE KÜNYE
yad --title="Tamamlanıyor" \
    --text="Süreç tamamlanıyor..\nPC niz 3 kez yeniden başlatılacak." \
    --button="Bitir:0" --center

# Sistem Bilgisi (Final)
yad --title="WindexOS 1" \
    --text="<b>Hoş geldiniz</b>\n\nLazım olursa bilgiler:\nGeliştirici: wind developers mobile and software\nTaban/kernel: linux software lite education.\nAd: windex os 1" \
    --button="Karargaha Gir:0" --width=500 --center
