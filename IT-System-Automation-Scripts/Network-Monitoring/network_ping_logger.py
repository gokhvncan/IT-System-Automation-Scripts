import os
import platform
import subprocess
from datetime import datetime
import time

# Kontrol edilecek IP adresleri veya domainler (Örnek şirket altyapısı)
HOSTS = [
    "8.8.8.8",        # Dış İnternet / DNS
    "192.168.1.1",    # Ana Router / Firewall (Örnek)
    "10.0.0.5"        # Şirket İçi Veritabanı Sunucusu (Örnek)
]

LOG_FILE = "network_status.log"

def ping_host(host):
    """
    İşletim sistemine göre doğru ping komutunu seçer ve çalıştırır.
    """
    param = '-n' if platform.system().lower() == 'windows' else '-c'
    command = ['ping', param, '1', host]
    
    # Komutu çalıştır ve çıktısını gizle
    response = subprocess.call(command, stdout=subprocess.DEVNULL, stderr=subprocess.STDOUT)
    return response == 0

def log_status(host, is_online):
    """
    Durumu zaman damgasıyla birlikte log dosyasına yazar.
    """
    status = "ONLINE" if is_online else "OFFLINE"
    timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    log_message = f"[{timestamp}] HOST: {host} | STATUS: {status}\n"
    
    print(log_message.strip()) # Konsola da yazdır
    
    with open(LOG_FILE, "a") as file:
        file.write(log_message)

if __name__ == "__main__":
    print("Ağ İzleme Aracı Başlatıldı... Çıkış için CTRL+C'ye basın.\n")
    try:
        while True: # Sürekli izleme döngüsü (örneğin her 60 saniyede bir)
            for host in HOSTS:
                is_alive = ping_host(host)
                log_status(host, is_alive)
            
            print("-" * 40)
            time.sleep(10) # Test için 10 saniye, gerçek senaryoda 60 veya 300 olabilir
    except KeyboardInterrupt:
        print("\nİzleme durduruldu.")