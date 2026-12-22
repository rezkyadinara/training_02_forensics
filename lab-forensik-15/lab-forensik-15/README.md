# Lab Forensik: 15 Soal

Format flag: `LKS{...}`

Cek jawaban: `bash cek.sh`

## Materi 1: Metadata
Metadata = data tentang file.

### Soal 1 (Easy): `soal01.jpg`
```bash
exiftool challenges/soal01.jpg
echo "<TEKS_BASE64>" | base64 -d; echo
```

### Soal 2 (Normal): `soal02.jpg`
```bash
exiftool challenges/soal02.jpg
echo "<TEKS_BASE64>" | base64 -d; echo
```

### Soal 3 (Medium): `soal03.jpg`
```bash
exiftool challenges/soal03.jpg
echo "<TEKS_BASE64>" | base64 -d; echo
```

## Materi 2: String & Base64
String = potongan teks di dalam file. Base64 = cara mengubah data jadi huruf dan angka (bukan enkripsi).

### Soal 4 (Easy): `soal04.png`
```bash
exiftool challenges/soal04.png
strings challenges/soal04.png | tail -n 10
echo "<TEKS_BASE64>" | base64 -d; echo
```

### Soal 5 (Normal): `soal05.png`
```bash
exiftool challenges/soal05.png
strings challenges/soal05.png | tail -n 10
echo "<TEKS_BASE64>" | base64 -d; echo
```

### Soal 6 (Medium): `soal06.png`
```bash
exiftool challenges/soal06.png
strings challenges/soal06.png | tail -n 10
echo "<TEKS_BASE64>" | base64 -d; echo
```

## Materi 3: File Carving
Carving = mengeluarkan file yang menempel di dalam file lain.

### Soal 7 (Easy): `soal07.png`
```bash
binwalk challenges/soal07.png
mkdir -p ~/loot/soal07
binwalk -e -C ~/loot/soal07 challenges/soal07.png
find ~/loot/soal07 -type f
```

### Soal 8 (Normal): `soal08.png`
```bash
binwalk challenges/soal08.png
mkdir -p ~/loot/soal08
binwalk -e -C ~/loot/soal08 challenges/soal08.png
find ~/loot/soal08 -type f
```

### Soal 9 (Medium): `soal09.png`
```bash
binwalk challenges/soal09.png
mkdir -p ~/loot/soal09
binwalk -e -C ~/loot/soal09 challenges/soal09.png
find ~/loot/soal09 -type f
```

## Materi 4: Magic Bytes
Magic bytes = tanda pengenal di awal file yang menunjukkan jenis aslinya.

### Soal 10 (Easy): `soal10.txt`
```bash
file challenges/soal10.txt
xxd challenges/soal10.txt | head -n 3
mkdir -p ~/loot/soal10
cp challenges/soal10.txt ~/loot/soal10/asli
# lanjutkan sesuai jenis aslinya (mis. unzip atau exiftool)
```

### Soal 11 (Normal): `soal11.pdf`
```bash
file challenges/soal11.pdf
xxd challenges/soal11.pdf | head -n 3
mkdir -p ~/loot/soal11
cp challenges/soal11.pdf ~/loot/soal11/asli
# lanjutkan sesuai jenis aslinya (mis. unzip atau exiftool)
```

### Soal 12 (Medium): `soal12.jpg`
```bash
file challenges/soal12.jpg
xxd challenges/soal12.jpg | head -n 3
mkdir -p ~/loot/soal12
cp challenges/soal12.jpg ~/loot/soal12/asli
# lanjutkan sesuai jenis aslinya (mis. unzip atau exiftool)
```

## Materi 5: Steganografi LSB
LSB = bit paling kanan pada warna piksel, dipakai untuk menitipkan pesan.

### Soal 13 (Easy): `soal13.png`
```bash
exiftool challenges/soal13.png
python3 lsb.py challenges/soal13.png
# atau: zsteg challenges/soal13.png
```

### Soal 14 (Normal): `soal14.png`
```bash
exiftool challenges/soal14.png
python3 lsb.py challenges/soal14.png
# atau: zsteg challenges/soal14.png
```

### Soal 15 (Medium): `soal15.png`
```bash
exiftool challenges/soal15.png
python3 lsb.py challenges/soal15.png
# atau: zsteg challenges/soal15.png
```
