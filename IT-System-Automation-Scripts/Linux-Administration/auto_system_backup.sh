#!/bin/bash

# --- Linux Otomatik Yedekleme Betiği ---
# Bu betik cronjob ile her gece 02:00'da çalışacak şekilde planlanmalıdır.

SOURCE_DIR="/var/www/html" # Yedeklenecek hedef klasör (Örn: Web sitesi)
BACKUP_DIR="/backup/daily" # Yedeklerin tutulacağı klasör
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/backup_$DATE.tar.gz"

echo "Yedekleme başlatılıyor: $DATE"

# Yedekleme klasörü yoksa oluştur
mkdir -p $BACKUP_DIR

# Dosyaları sıkıştır ve yedekle
tar -czf $BACKUP_FILE $SOURCE_DIR

if [ $? -eq 0 ]; then
    echo "Yedekleme başarılı: $BACKUP_FILE"
else
    echo "HATA: Yedekleme sırasında bir sorun oluştu!"
    exit 1
fi

# DİSK YÖNETİMİ: 7 günden eski yedekleri temizle (Disk dolmasını önlemek için)
echo "Eski yedekler temizleniyor..."
find $BACKUP_DIR -type f -name "*.tar.gz" -mtime +7 -exec rm {} \;

echo "İşlem tamamlandı."