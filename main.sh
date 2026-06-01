#!/bin/bash
# Sefer Coşkun AYDIN
# 2420191040
# Sertifika Bağlantıları (3 Adet bağlantı)
# https://www.btkakademi.gov.tr/portal/certificate/validate?certificateId=MAZUEjK7Aj
# https://www.btkakademi.gov.tr/portal/certificate/validate?certificateId=AJaS7017xM
# https://credsverse.com/credentials/d3c9305b-25e9-4d4c-8028-f21220dd6208


LOG="report.log"

echo "Lutfen parolayi giriniz:"
read -s PAROLA
echo ""


if [ "$PAROLA" != "MYO+202" ]; then
    echo "Yanlis parola."
    exit 1
fi


echo "$(date '+%Y-%m-%dT%H:%M:%S%z')" > "$LOG"

echo "=== Islemci Bilgisi ===" >> "$LOG"
wmic.exe cpu get Name /value >> "$LOG"

echo "=== RAM Bilgisi ===" >> "$LOG"
wmic.exe computersystem get TotalPhysicalMemory /value >> "$LOG"

echo "=== Anakart Bilgisi ===" >> "$LOG"
wmic.exe baseboard get Manufacturer,Product /value >> "$LOG"

echo "=== UUID Bilgisi ===" >> "$LOG"
wmic.exe csproduct get UUID /value >> "$LOG"

echo "=== Disk Bilgisi ===" >> "$LOG"
wmic.exe diskdrive get SerialNumber /value >> "$LOG"

echo "=== MAC Adresi Bilgisi ===" >> "$LOG"
getmac.exe /V >> "$LOG"

echo "Donanim bilgileri."

gpg --batch --yes --symmetric --cipher-algo AES256 --passphrase "$PAROLA" "$LOG"

if [ -f "$LOG.gpg" ]; then
    rm "$LOG"
    echo "Sifreleme tamamlandi."
    echo "Orijinal silindi."
else
    echo " hata olustu"
fi