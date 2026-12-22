# Lab Forensik Medium: 10 Soal

Semua soal level **medium**. Format flag: `LKS{...}`.
Letak flag **berbeda-beda**: ada yang dibalik, dipecah, dikubur di tengah berkas, atau berlapis.

Cek jawaban: `bash cek.sh ~/flags/medium.txt`

## Materi 1: Metadata EXIF
Metadata = data tentang file (pembuat, kamera, dll).

### Soal 1: `soal01.jpg`
```bash
exiftool challenges/soal01.jpg
echo "<TEKS>" | rev   # rev = membalik urutan huruf
echo "<TEKS_BASE64>" | base64 -d; echo
```

### Soal 2: `soal02.jpg`
```bash
exiftool challenges/soal02.jpg
echo "<TEKS>" | rev   # rev = membalik urutan huruf
echo "<TEKS_BASE64>" | base64 -d; echo
```

## Materi 2: Strings, Hex & Base64
Hex = angka basis 16 (0-9, A-F). Satu byte ditulis dua karakter hex.

### Soal 3: `soal03.png`
```bash
exiftool challenges/soal03.png
strings challenges/soal03.png | tail -n 15
echo "<TEKS_BASE64>" | base64 -d; echo
echo "<TEKS_HEX>" | xxd -r -p; echo   # xxd -r -p = hex kembali ke teks
```

### Soal 4: `soal04.png`
```bash
exiftool challenges/soal04.png
strings challenges/soal04.png | tail -n 15
echo "<TEKS_BASE64>" | base64 -d; echo
echo "<TEKS_HEX>" | xxd -r -p; echo   # xxd -r -p = hex kembali ke teks
```

## Materi 3: File Carving
Carving = mengeluarkan file yang terselip di dalam file lain.

### Soal 5: `soal05.png`
```bash
binwalk challenges/soal05.png
mkdir -p ~/loot/soal05
binwalk -e -C ~/loot/soal05 challenges/soal05.png
find ~/loot/soal05 -type f
# bila ada ZIP lagi: unzip <file.zip> -d ~/loot/soal05/isi
```

### Soal 6: `soal06.png`
```bash
binwalk challenges/soal06.png
mkdir -p ~/loot/soal06
binwalk -e -C ~/loot/soal06 challenges/soal06.png
find ~/loot/soal06 -type f
# bila ada ZIP lagi: unzip <file.zip> -d ~/loot/soal06/isi
```

## Materi 4: Magic Bytes
Header = bagian awal file. Rusak = tanda pengenalnya diubah.

### Soal 7: `soal07.png`
```bash
file challenges/soal07.png
xxd challenges/soal07.png | head -n 3
mkdir -p ~/loot/soal07
cp challenges/soal07.png ~/loot/soal07/asli
# Perbaiki 4 byte pertama bila rusak, mis. ke ZIP (50 4b 03 04):
printf '\x50\x4b\x03\x04' | dd of=~/loot/soal07/asli bs=1 count=4 conv=notrunc
# Bila gzip: zcat ~/loot/soal07/asli
```

### Soal 8: `soal08.jpg`
```bash
file challenges/soal08.jpg
xxd challenges/soal08.jpg | head -n 3
mkdir -p ~/loot/soal08
cp challenges/soal08.jpg ~/loot/soal08/asli
# Perbaiki 4 byte pertama bila rusak, mis. ke ZIP (50 4b 03 04):
printf '\x50\x4b\x03\x04' | dd of=~/loot/soal08/asli bs=1 count=4 conv=notrunc
# Bila gzip: zcat ~/loot/soal08/asli
```

## Materi 5: Steganografi LSB
LSB = bit paling kanan pada nilai warna piksel. Saluran = R, G, atau B.

### Soal 9: `soal09.png`
```bash
exiftool challenges/soal09.png
python3 lsb.py challenges/soal09.png            # semua saluran, per baris
python3 lsb.py challenges/soal09.png b          # saluran biru saja
python3 lsb.py challenges/soal09.png r kolom    # saluran merah, per kolom
# atau coba semua kombinasi: zsteg -a challenges/soal09.png
```

### Soal 10: `soal10.png`
```bash
exiftool challenges/soal10.png
python3 lsb.py challenges/soal10.png            # semua saluran, per baris
python3 lsb.py challenges/soal10.png b          # saluran biru saja
python3 lsb.py challenges/soal10.png r kolom    # saluran merah, per kolom
# atau coba semua kombinasi: zsteg -a challenges/soal10.png
```
