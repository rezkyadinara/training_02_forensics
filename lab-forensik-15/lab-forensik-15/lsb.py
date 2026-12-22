import struct, zlib, sys
data = open(sys.argv[1], "rb").read()
pos, width, idat = 8, 0, bytearray()
while pos < len(data):
    length, ctype = struct.unpack(">I4s", data[pos:pos+8])
    chunk = data[pos+8:pos+8+length]
    pos += 12 + length
    if ctype == b"IHDR": width = struct.unpack(">I", chunk[:4])[0]
    elif ctype == b"IDAT": idat += chunk
    elif ctype == b"IEND": break
raw = zlib.decompress(bytes(idat))
row = 1 + width * 3
rgb = bytearray()
for i in range(0, len(raw), row): rgb += raw[i+1:i+row]
out = bytearray()
for i in range(0, len(rgb) - 7, 8):
    v = int("".join(str(b & 1) for b in rgb[i:i+8]), 2)
    if v == 0: break
    out.append(v)
print(out.decode(errors="replace"))
