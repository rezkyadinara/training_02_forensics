#!/bin/bash

# ==========================================================
# Skrip Verifikasi Flag Lab Forensik Medium (10 Soal)
# Memvalidasi flag dengan SHA-256 (tanpa menyimpan plaintext flag)
# Cara 1: bash cek.sh ~/flags/medium.txt
# Cara 2: bash cek.sh   (mode interaktif)
# ==========================================================

set -uo pipefail

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

HASHES=(
    "333ac3d05e707146d015991cf06fd9f77b7cc6359021fe2f1d07cd963eae0a5b"
    "d7a3fe61778f285752f13c3180195d9c7780a2986505fa892a56e0e51314e784"
    "195e6606ab94580770f60e372d5f7d4d28aeaa74dba516756c4bb4b24ae9ba8a"
    "b3633b0fa1b1489bcbf6fc7f09b89ca4ab51695325da3ba6a8ca9d118fd54295"
    "826548e203d19158c788715373727fb8f6525f775ab62961c4791b35353fa19e"
    "b0c0b2f287a4691b42bcb2ed49809c9f17dfeb39be8f489a27fc86af00bf2c32"
    "a5563865932616e1f9c9d642791647de6df66734386024db979b19044b2913f1"
    "e2879beb1c9b9fb67f7886afd4e4dff8527e4810c2e2371f3826a7fd19fffed6"
    "6cbf372b9f9624353bf254136cea31bd09b1fdc64655a2bb93969759b08b423e"
    "5d74dbafc33aec9afa76c07c7ae0752de9cead3bf579634f1c0ef4e2561b488f"
)

TITLES=(
    "Soal 01 - Metadata EXIF (Medium, 10 poin) [soal01.jpg]"
    "Soal 02 - Metadata EXIF (Medium, 10 poin) [soal02.jpg]"
    "Soal 03 - Strings, Hex & Base64 (Medium, 10 poin) [soal03.png]"
    "Soal 04 - Strings, Hex & Base64 (Medium, 10 poin) [soal04.png]"
    "Soal 05 - File Carving (Medium, 10 poin) [soal05.png]"
    "Soal 06 - File Carving (Medium, 10 poin) [soal06.png]"
    "Soal 07 - Magic Bytes (Medium, 10 poin) [soal07.png]"
    "Soal 08 - Magic Bytes (Medium, 10 poin) [soal08.jpg]"
    "Soal 09 - Steganografi LSB (Medium, 10 poin) [soal09.png]"
    "Soal 10 - Steganografi LSB (Medium, 10 poin) [soal10.png]"
)

sha256_str() {
    printf '%s' "$1" | sha256sum | awk '{print $1}'
}

[ -t 1 ] && clear 2>/dev/null || true
echo -e "${CYAN}==========================================================${NC}"
echo -e "${CYAN}     VERIFIKASI FLAG LAB FORENSIK MEDIUM (10 SOAL)        ${NC}"
echo -e "${CYAN}==========================================================${NC}"
echo ""

SCORE=0
MAX_SCORE=100

if [ $# -ge 1 ]; then
    FLAG_FILE="$1"
    if [ ! -f "$FLAG_FILE" ]; then
        echo -e "${RED}[ERROR] Berkas flag tidak ditemukan: ${FLAG_FILE}${NC}"
        exit 1
    fi
    echo -e "${YELLOW}[INFO] Memeriksa flag dari berkas: ${CYAN}${FLAG_FILE}${NC}"
    echo ""
    FOUND_HASHES=()
    while IFS= read -r token; do
        token="$(printf '%s' "$token" | tr -d '\r')"
        [ -n "$token" ] && FOUND_HASHES+=("$(sha256_str "$token")")
    done < <(grep -oE 'LKS\{[^}]+\}' "$FLAG_FILE" 2>/dev/null | sort -u || true)
    for i in "${!HASHES[@]}"; do
        matched=0
        for h in "${FOUND_HASHES[@]:-}"; do
            [ "$h" = "${HASHES[$i]}" ] && { matched=1; break; }
        done
        if [ "$matched" -eq 1 ]; then
            SCORE=$((SCORE + 10))
            echo -e "  [${GREEN}BENAR +10${NC}] ${TITLES[$i]}"
        else
            echo -e "  [${RED}BELUM  0/10${NC}] ${TITLES[$i]}"
        fi
    done
else
    echo -e "${YELLOW}[MODE INTERAKTIF] Masukkan flag (format LKS{...}), atau tekan Enter untuk melewati:${NC}"
    echo ""
    for i in "${!HASHES[@]}"; do
        echo -e "${CYAN}${TITLES[$i]}${NC}"
        read -r -p "  Flag $((i + 1)): " INPUT_FLAG || INPUT_FLAG=""
        INPUT_FLAG="$(printf '%s' "$INPUT_FLAG" | tr -d '\r' | xargs)"
        if [ -n "$INPUT_FLAG" ] && [ "$(sha256_str "$INPUT_FLAG")" = "${HASHES[$i]}" ]; then
            SCORE=$((SCORE + 10))
            echo -e "  -> [${GREEN}BENAR +10${NC}] Flag valid!"
        elif [ -z "$INPUT_FLAG" ]; then
            echo -e "  -> [${YELLOW}SKIP   0/10${NC}] Dilewati."
        else
            echo -e "  -> [${RED}SALAH  0/10${NC}] Flag belum tepat, periksa kembali analisis Anda."
        fi
        echo ""
    done
fi

echo ""
echo -e "${CYAN}----------------------------------------------------------${NC}"
echo -e "TOTAL SKOR : ${CYAN}${SCORE} / ${MAX_SCORE}${NC}"
echo -e "${CYAN}----------------------------------------------------------${NC}"
if [ "$SCORE" -eq "$MAX_SCORE" ]; then
    echo -e "${GREEN}SEMPURNA! Semua 10 soal medium tuntas!${NC}"
elif [ "$SCORE" -ge 60 ]; then
    echo -e "${YELLOW}BAGUS! Lanjutkan memecahkan soal yang tersisa.${NC}"
else
    echo -e "${YELLOW}Gunakan panduan di README.md dan ulangi investigasi berkas di folder challenges/.${NC}"
fi
echo ""
