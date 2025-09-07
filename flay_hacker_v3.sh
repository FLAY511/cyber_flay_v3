#!/bin/bash

# Warna
red='\033[1;31m'
green='\033[1;32m'
yellow='\033[1;33m'
blue='\033[1;34m'
nc='\033[0m' # reset warna

banner() {
  clear
  echo -e "${yellow}========================================${nc}"
  echo -e "           ${red}CYBER FLAY TOOLS${nc}"
  echo -e "${yellow}========================================${nc}"
  echo -e "     ${green}TOOLS INI DIBUAT OLEH CYBER FLAY${nc}"
  echo ""
  echo -e "${blue}      .----."
  echo -e "     /      \\"
  echo -e "    |  () () |"
  echo -e "     \\  /\\  /"
  echo -e "      '----'${nc}"
  echo ""
}

hacker_ascii() {
  echo -e "${red}      .------."
  echo -e "     /  ~ ~   \\"
  echo -e "    |  ^   ^   |"
  echo -e "    |  (o) (o) |"
  echo -e "     \\   ∆   /"
  echo -e "      '------'${nc}"
}

while true; do
  banner
  echo -e "${yellow}1.${nc} OSINT Tools"
  echo -e "${yellow}2.${nc} Deface (HTML + JS)"
  echo -e "${yellow}3.${nc} Menu Lain"
  echo -e "${yellow}0.${nc} Keluar"
  echo ""
  read -p "Pilih menu: " menu

  case $menu in
    1) # OSINT Submenu
      while true; do
        clear
        hacker_ascii
        echo -e "${yellow}========== OSINT TOOLS =============${nc}"
        echo "1. WHOIS Lookup"
        echo "2. GeoIP Lookup"
        echo "0. Kembali"
        echo "================================="
        read -p "Pilih: " osint
        case $osint in
          1) read -p "Masukkan domain: " domain
             curl -s "https://whoisjs.com/api/v1/whois/$domain" || echo "Coba domain lain."
             read -p "Enter..." ;;
          2) read -p "Masukkan IP/domain: " target
             curl -s "http://ip-api.com/json/$target" | jq .
             read -p "Enter..." ;;
          0) break ;;
          *) echo -e "${red}Pilihan salah!${nc}" ; sleep 1 ;;
        esac
      done
      ;;
    2) # Deface Generator
      clear
      hacker_ascii
      echo -e "${yellow}=== Deface Page Generator (HTML + JS) ===${nc}"
      read -p "Masukkan nama Anda: " nama
      read -p "Masukkan pesan deface: " pesan
      read -p "Masukkan kode JavaScript (contoh: alert('Hacked by $nama');): " js

      cat > deface.html <<EOF
<html>
<head><title>Hacked by $nama</title></head>
<body style="background:black;color:lime;text-align:center;">
<h1>Hacked by $nama</h1>
<p>$pesan</p>

<script>
$js
</script>
</body>
</html>
EOF

      echo -e "${green}File deface.html berhasil dibuat!${nc}"
      echo "Ketik: termux-open deface.html untuk melihat hasil"
      read -p "Enter untuk lanjut..." ;;
    3) # Menu Lain
      while true; do
        clear
        hacker_ascii
        echo -e "${yellow}========== MENU LAIN =============${nc}"
        echo "1. Cek IP Publik"
        echo "2. Cek Cuaca"
        echo "3. Kalkulator"
        echo "4. Cek Tanggal & Jam"
        echo "0. Kembali"
        echo "================================="
        read -p "Pilih: " lain
        case $lain in
          1) curl ifconfig.me ; echo "" ; read -p "Enter..." ;;
          2) read -p "Masukkan nama kota: " kota
             curl -s wttr.in/$kota?format=3 ; echo "" ; read -p "Enter..." ;;
          3) read -p "Masukkan ekspresi matematika (contoh: 5+10*2): " expr
             echo "Hasil = $((expr))"
             read -p "Enter..." ;;
          4) date ; read -p "Enter..." ;;
          0) break ;;
          *) echo -e "${red}Pilihan salah!${nc}" ; sleep 1 ;;
        esac
      done
      ;;
    0) echo "Keluar..." ; exit ;;
    *) echo -e "${red}Pilihan salah!${nc}" ; sleep 1 ;;
  esac
done
