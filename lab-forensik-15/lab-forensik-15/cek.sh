#!/bin/bash
# Pemeriksa flag. Cara 1: bash cek.sh ~/flags.txt   Cara 2: bash cek.sh (ketik satu per satu)
h=(fc467fbd00b710b788fe0b5935dda0ec751d353b8fa362d49f5e0e75381122a0 b60b2791455dd427d5bf85850db79f3809088df562edd9610c18417dafb10ed1 6e51d05e68efcb8f1b866b52f1661b76a4d9ab1e4fe59b7737562f595cd11327 0c865902c6fc4d9f9633e4ebb78c4968ce3be1bc53737fc06c23a7cd9a6278c7 bfcf09de02dc8653f58ba47d218ab7843df3d5bf9d4011c3ea6cfadcb85a55de 9dc0e7d07ca400b6861847a601b33ec58be1adbbab70565ce03e17c50c159cfc bba4cfb15fabab19b4424153fdaa8d1fb7e7d0018561a1e1fae424f03266e941 1c7554d724aa1afe47d2e6c4f27db0a7a89eb1dbe38c56d4772bb1b55907aa17 417d013a3afeb001ff5ecdd04cab1b56d0489877e8d7ce7b50143b65a2993f8d e3937a60da45f347da6c602d33773859a453b36f3a939e3394817be08ad18481 1382045a3fcec6da9336e93534717a2d529f66aa9703521af34af7dcb6ccfb8d 892f3b763a690c521a6235d47a7fa2596e812aba78035647d66c5794493de9c9 638138005f13496d976410a4d90bba0a3459f12195612fd4e17d5f6d6a7b268f b5e302f33d73e6feda8baa84af03e95027e7c6452c5006e44f6fe36bf49ca672 dc02ab6cc5dbe7f225d60ee12b98459b436259d169b3e0953780bd1e3856f0ef)
cek() {
  x=$(printf '%s' "$1" | tr -d '\r' | sed 's/^ *//;s/ *$//' | sha256sum | cut -d' ' -f1)
  for i in "${!h[@]}"; do [ "$x" = "${h[$i]}" ] && echo $((i+1)) && return; done
}
benar=(); salah=0
if [ -n "$1" ]; then
  [ -f "$1" ] || { echo "File tidak ditemukan: $1"; exit 1; }
  while IFS= read -r baris || [ -n "$baris" ]; do
    [ -z "${baris// /}" ] && continue
    n=$(cek "$baris")
    if [ -n "$n" ]; then echo "Soal $n: BENAR"; benar+=("$n"); else echo "SALAH : $baris"; salah=$((salah+1)); fi
  done < "$1"
else
  echo "Ketik flag satu per satu (Enter kosong untuk selesai)"
  while read -r -p "Flag: " baris && [ -n "$baris" ]; do
    n=$(cek "$baris")
    [ -n "$n" ] && { echo "Soal $n: BENAR"; benar+=("$n"); } || { echo "SALAH"; salah=$((salah+1)); }
  done
fi
uniq=$(printf '%s\n' "${benar[@]}" | sort -u | grep -c .)
echo "-----"; echo "Skor: $uniq / 15 (salah: $salah)"
