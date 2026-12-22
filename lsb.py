import struct, zlib, sys
# Pemakaian: python3 lsb.py FILE [saluran: rgb|r|g|b] [urutan: baris|kolom]
f = sys.argv[1]
chan = sys.argv[2] if len(sys.argv) > 2 else "rgb"
order = sys.argv[3] if len(sys.argv) > 3 else "baris"
data = open(f, "rb").read()
pos, w, h, idat = 8, 0, 0, bytearray()
while pos < len(data):
    n, t = struct.unpack(">I4s", data[pos:pos+8])
    c = data[pos+8:pos+8+n]; pos += 12 + n
    if t == b"IHDR": w, h = struct.unpack(">II", c[:8])
    elif t == b"IDAT": idat += c
    elif t == b"IEND": break
raw = zlib.decompress(bytes(idat))
rows = [raw[y*(1+w*3)+1:(y+1)*(1+w*3)] for y in range(h)]
cs = [0, 1, 2] if chan == "rgb" else [{"r": 0, "g": 1, "b": 2}[chan]]
pts = [(y, x) for y in range(h) for x in range(w)] if order == "baris" else [(y, x) for x in range(w) for y in range(h)]
bits = [rows[y][x*3+c] & 1 for (y, x) in pts for c in cs]
out = bytearray()
for i in range(0, len(bits) - 7, 8):
    v = int("".join(map(str, bits[i:i+8])), 2)
    if v == 0: break
    out.append(v)
print(out.decode(errors="replace"))
