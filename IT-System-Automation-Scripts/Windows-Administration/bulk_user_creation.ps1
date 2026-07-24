<#
.SYNOPSIS
    Toplu Yerel Kullanıcı Oluşturma Betiği
.DESCRIPTION
    Bu betik, İnsan Kaynaklarından gelen bir CSV dosyasını okuyarak 
    sistemde otomatik olarak Windows kullanıcıları oluşturur.
#>

# Örnek Kullanıcı Listesi (Gerçekte bu bir users.csv dosyasından okunur)
$Users = @(
    [pscustomobject]@{Username='ahmet.yilmaz'; FullName='Ahmet Yılmaz'; Password='Password123!'},
    [pscustomobject]@{Username='ayse.demir'; FullName='Ayşe Demir'; Password='Password123!'}
)

Write-Host "Kullanıcı oluşturma işlemi başlatılıyor..." -ForegroundColor Cyan

foreach ($User in $Users) {
    # Kullanıcı sistemde zaten var mı kontrol et
    if (Get-LocalUser -Name $User.Username -ErrorAction SilentlyContinue) {
        Write-Host "UYARI: $($User.Username) kullanıcısı zaten mevcut. Atlanıyor." -ForegroundColor Yellow
    } else {
        try {
            # Şifreyi güvenli string'e çevir
            $SecurePassword = ConvertTo-SecureString $User.Password -AsPlainText -Force
            
            # Kullanıcıyı oluştur
            New-LocalUser -Name $User.Username -FullName $User.FullName -Password $SecurePassword -Description "BT Tarafından Otomatik Oluşturuldu" -ErrorAction Stop | Out-Null
            
            Write-Host "BAŞARILI: $($User.Username) kullanıcısı sisteme eklendi." -ForegroundColor Green
        } catch {
            Write-Host "HATA: $($User.Username) eklenirken bir sorun oluştu! $($_.Exception.Message)" -ForegroundColor Red
        }
    }
}
Write-Host "İşlem tamamlandı." -ForegroundColor Cyan