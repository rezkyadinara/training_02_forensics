#!/bin/bash

# ==========================================================
# Skrip Verifikasi Flag Lab Forensik 15 Soal
# Memvalidasi flag dengan SHA-256 (tanpa menyimpan plaintext flag)
# Cara 1: bash cek.sh ~/flags/lab01.txt
# Cara 2: bash cek.sh   (mode interaktif)
# ==========================================================

set -uo pipefail

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

HASHES=(
    "fc467fbd00b710b788fe0b5935dda0ec751d353b8fa362d49f5e0e75381122a0"
    "b60b2791455dd427d5bf85850db79f3809088df562edd9610c18417dafb10ed1"
    "6e51d05e68efcb8f1b866b52f1661b76a4d9ab1e4fe59b7737562f595cd11327"
    "0c865902c6fc4d9f9633e4ebb78c4968ce3be1bc53737fc06c23a7cd9a6278c7"
    "bfcf09de02dc8653f58ba47d218ab7843df3d5bf9d4011c3ea6cfadcb85a55de"
    "9dc0e7d07ca400b6861847a601b33ec58be1adbbab70565ce03e17c50c159cfc"
    "bba4cfb15fabab19b4424153fdaa8d1fb7e7d0018561a1e1fae424f03266e941"
    "1c7554d724aa1afe47d2e6c4f27db0a7a89eb1dbe38c56d4772bb1b55907aa17"
    "417d013a3afeb001ff5ecdd04cab1b56d0489877e8d7ce7b50143b65a2993f8d"
    "e3937a60da45f347da6c602d33773859a453b36f3a939e3394817be08ad18481"
    "1382045a3fcec6da9336e93534717a2d529f66aa9703521af34af7dcb6ccfb8d"
    "892f3b763a690c521a6235d47a7fa2596e812aba78035647d66c5794493de9c9"
    "638138005f13496d976410a4d90bba0a3459f12195612fd4e17d5f6d6a7b268f"
    "b5e302f33d73e6feda8baa84af03e95027e7c6452c5006e44f6fe36bf49ca672"
    "dc02ab6cc5dbe7f225d60ee12b98459b436259d169b3e0953780bd1e3856f0ef"
)

TITLES=(
    "Soal 01 - Metadata EXIF (Easy, 4 poin) [soal01.jpg]"
    "Soal 02 - Metadata EXIF (Normal, 6 poin) [soal02.jpg]"
    "Soal 03 - Metadata EXIF (Medium, 10 poin) [soal03.jpg]"
    "Soal 04 - Strings & Base64 (Easy, 4 poin) [soal04.png]"
    "Soal 05 - Strings & Base64 (Normal, 6 poin) [soal05.png]"
    "Soal 06 - Strings & Base64 (Medium, 10 poin) [soal06.png]"
    "Soal 07 - File Carving (Easy, 4 poin) [soal07.png]"
    "Soal 08 - File Carving (Normal, 6 poin) [soal08.png]"
    "Soal 09 - File Carving (Medium, 10 poin) [soal09.png]"
    "Soal 10 - Magic Bytes (Easy, 4 poin) [soal10.txt]"
    "Soal 11 - Magic Bytes (Normal, 6 poin) [soal11.pdf]"
    "Soal 12 - Magic Bytes (Medium, 10 poin) [soal12.jpg]"
    "Soal 13 - Steganografi LSB (Easy, 4 poin) [soal13.png]"
    "Soal 14 - Steganografi LSB (Normal, 6 poin) [soal14.png]"
    "Soal 15 - Steganografi LSB (Medium, 10 poin) [soal15.png]"
)

POINTS=(4 6 10 4 6 10 4 6 10 4 6 10 4 6 10)

sha256_str() {
    printf '%s' "$1" | sha256sum | awk '{print $1}'
}

[ -t 1 ] && clear 2>/dev/null || true
echo -e "${CYAN}==========================================================${NC}"
echo -e "${CYAN}     VERIFIKASI FLAG LAB FORENSIK (15 SOAL)               ${NC}"
echo -e "${CYAN}==========================================================${NC}"
echo ""

SCORE=0
MAX_SCORE=100
BENAR=0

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
            if [ "$h" = "${HASHES[$i]}" ]; then
                matched=1
                break
            fi
        done
        if [ "$matched" -eq 1 ]; then
            SCORE=$((SCORE + POINTS[i])); BENAR=$((BENAR + 1))
            echo -e "  [${GREEN}BENAR +${POINTS[$i]}${NC}] ${TITLES[$i]}"
        else
            echo -e "  [${RED}BELUM  0/${POINTS[$i]}${NC}] ${TITLES[$i]}"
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
            SCORE=$((SCORE + POINTS[i])); BENAR=$((BENAR + 1))
            echo -e "  -> [${GREEN}BENAR +${POINTS[$i]}${NC}] Flag valid!"
        elif [ -z "$INPUT_FLAG" ]; then
            echo -e "  -> [${YELLOW}SKIP   0/${POINTS[$i]}${NC}] Dilewati."
        else
            echo -e "  -> [${RED}SALAH  0/${POINTS[$i]}${NC}] Flag belum tepat, periksa kembali analisis Anda."
        fi
        echo ""
    done
fi

echo ""
echo -e "${CYAN}----------------------------------------------------------${NC}"
echo -e "TOTAL SKOR : ${CYAN}${SCORE} / ${MAX_SCORE}${NC}   (benar: ${BENAR} / 15 soal)"
echo -e "${CYAN}----------------------------------------------------------${NC}"
if [ "$SCORE" -eq "$MAX_SCORE" ]; then
    echo -e "${GREEN}SEMPURNA! Semua 15 soal tuntas!${NC}"
elif [ "$SCORE" -ge 60 ]; then
    echo -e "${YELLOW}BAGUS! Lanjutkan memecahkan soal yang tersisa.${NC}"
else
    echo -e "${YELLOW}Gunakan panduan di README.md dan ulangi investigasi berkas di folder challenges/.${NC}"
fi
echo ""
