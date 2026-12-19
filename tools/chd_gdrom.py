"""Minimal CHD v5 reader for GD-ROM/CD images (codecs cdlz, cdzl, plain
lzma/zlib; no FLAC - audio hunks are skipped) and an ISO9660 extractor for
the GD-ROM high-density area.

Usage:
  py -I tools/chd_gdrom.py info    <image.chd>
  py -I tools/chd_gdrom.py extract <image.chd> <outdir>   (IP.BIN + every file)
"""
import lzma
import os
import struct
import sys
import zlib

FRAME = 2448          # 2352 sector + 96 subcode
SECTOR = 2352
SUBCODE = 96
CODEC_NAMES = {b"cdlz", b"cdzl", b"cdfl", b"lzma", b"zlib", b"flac", b"huff", b"zstd", b"cdzs", b"\0\0\0\0"}


class Bits:
    """MSB-first bit reader (libchdr bitstream semantics: reads past the end give 0)."""

    def __init__(self, data):
        self.v = int.from_bytes(data, "big")
        self.n = len(data) * 8
        self.pos = 0

    def peek(self, k):
        if k == 0:
            return 0
        end = self.pos + k
        if end <= self.n:
            return (self.v >> (self.n - end)) & ((1 << k) - 1)
        avail = max(self.n - self.pos, 0)
        part = (self.v & ((1 << avail) - 1)) if avail else 0
        return part << (k - avail)

    def read(self, k):
        x = self.peek(k)
        self.pos += k
        return x


def huffman_rle_table(bits, numcodes=16, maxbits=8):
    nb = 5 if maxbits >= 16 else (4 if maxbits >= 8 else 3)
    lens = []
    while len(lens) < numcodes:
        v = bits.read(nb)
        if v != 1:
            lens.append(v)
        else:
            v = bits.read(nb)
            if v == 1:
                lens.append(1)
            else:
                rep = bits.read(nb) + 3
                lens.extend([v] * rep)
    if len(lens) != numcodes:
        raise ValueError("bad huffman tree")
    # MAME canonical assignment: longest codes get the lowest numbers.
    histo = [0] * 33
    for l in lens:
        histo[l] += 1
    cur = 0
    for codelen in range(32, 0, -1):
        nxt = (cur + histo[codelen]) >> 1
        histo[codelen] = cur
        cur = nxt
    codes = [0] * numcodes
    for i, l in enumerate(lens):
        if l > 0:
            codes[i] = histo[l]
            histo[l] += 1
    table = [None] * (1 << maxbits)
    for sym, (l, c) in enumerate(zip(lens, codes)):
        if l == 0:
            continue
        shift = maxbits - l
        for idx in range(c << shift, (c + 1) << shift):
            table[idx] = (sym, l)
    return table, maxbits


class CHD:
    def __init__(self, path):
        self.f = open(path, "rb")
        h = self.f.read(124)
        if h[:8] != b"MComprHD":
            raise ValueError("not a CHD")
        length, version = struct.unpack(">II", h[8:16])
        if version != 5:
            raise ValueError(f"CHD v{version} unsupported")
        self.codecs = [h[16 + 4 * i : 20 + 4 * i] for i in range(4)]
        (self.logical, self.mapoff, self.metaoff, self.hunkbytes, self.unitbytes) = struct.unpack(">QQQII", h[32:64])
        self.hunks = (self.logical + self.hunkbytes - 1) // self.hunkbytes
        self._read_map()
        self.cache = {}

    def _read_map(self):
        f = self.f
        f.seek(self.mapoff)
        raw = f.read(16)
        mapbytes = struct.unpack(">I", raw[0:4])[0]
        firstoffs = int.from_bytes(raw[4:10], "big")
        lengthbits, selfbits, parentbits = raw[12], raw[13], raw[14]
        bits = Bits(f.read(mapbytes))
        table, maxbits = huffman_rle_table(bits)

        def sym():
            s, l = table[bits.peek(maxbits)]
            bits.pos += l
            return s

        types = []
        rep, last = 0, 0
        for _ in range(self.hunks):
            if rep > 0:
                types.append(last)
                rep -= 1
                continue
            v = sym()
            if v == 7:  # RLE small: this hunk plus 2+n more repeat the last type
                rep = 2 + sym()
                types.append(last)
            elif v == 8:  # RLE large
                rep = 2 + 16 + (sym() << 4)
                rep += sym()
                types.append(last)
            else:
                last = v
                types.append(v)
        self.map = []
        cur = firstoffs
        last_self = last_parent = 0
        for hn, t in enumerate(types):
            off = length = 0
            if t in (0, 1, 2, 3):
                off, length = cur, bits.read(lengthbits)
                cur += length
                bits.read(16)
            elif t == 4:
                off, length = cur, self.hunkbytes
                cur += length
                bits.read(16)
            elif t == 5:
                off = last_self = bits.read(selfbits)
            elif t == 6:
                off = last_parent = bits.read(parentbits)
            elif t in (9, 10):
                if t == 10:
                    last_self += 1
                t, off = 5, last_self
            elif t == 11:
                t = 6
                off = last_parent = hn * self.hunkbytes // self.unitbytes
            elif t in (12, 13):
                if t == 13:
                    last_parent += self.hunkbytes // self.unitbytes
                t, off = 6, last_parent
            self.map.append((t, off, length))

    def metadata(self):
        out = []
        off = self.metaoff
        while off:
            self.f.seek(off)
            tag, fl_len, nxt = struct.unpack(">IIQ", self.f.read(16))
            data = self.f.read(fl_len & 0xFFFFFF)
            out.append((tag.to_bytes(4, "big"), data))
            off = nxt
        return out

    def _cd_decompress(self, src, base):
        frames = self.hunkbytes // FRAME
        cbytes = 2 if self.hunkbytes < 65536 else 3
        eccb = (frames + 7) // 8
        hb = eccb + cbytes
        clen = int.from_bytes(src[eccb : eccb + cbytes], "big")
        if base == "lzma":
            d = lzma.LZMADecompressor(lzma.FORMAT_RAW, filters=[{"id": lzma.FILTER_LZMA1, "lc": 3, "lp": 0, "pb": 2, "dict_size": max(self.hunkbytes, 1 << 16)}])
            data = d.decompress(src[hb : hb + clen], max_length=frames * SECTOR)
        else:
            data = zlib.decompressobj(-15).decompress(src[hb : hb + clen], frames * SECTOR)
        if len(data) < frames * SECTOR:
            data += bytes(frames * SECTOR - len(data))
        out = bytearray(self.hunkbytes)
        for i in range(frames):
            out[i * FRAME : i * FRAME + SECTOR] = data[i * SECTOR : (i + 1) * SECTOR]
        return bytes(out)

    def hunk(self, n):
        if n in self.cache:
            return self.cache[n]
        t, off, length = self.map[n]
        if t == 4:
            self.f.seek(off)
            data = self.f.read(self.hunkbytes)
        elif t == 5:
            data = self.hunk(off)
        elif t == 6:
            raise ValueError("parent CHD needed")
        else:
            codec = self.codecs[t]
            self.f.seek(off)
            src = self.f.read(length)
            if codec == b"cdlz":
                data = self._cd_decompress(src, "lzma")
            elif codec == b"cdzl":
                data = self._cd_decompress(src, "zlib")
            elif codec == b"cdfl":
                data = bytes(self.hunkbytes)   # audio: not needed here
            else:
                raise ValueError(f"codec {codec} not supported")
        if len(self.cache) > 64:
            self.cache.clear()
        self.cache[n] = data
        return data

    def frame(self, n):
        per = self.hunkbytes // FRAME
        h = self.hunk(n // per)
        o = (n % per) * FRAME
        return h[o : o + FRAME]


def parse_tracks(chd):
    tracks = []
    for tag, data in chd.metadata():
        if tag in (b"CHGD", b"CHT2", b"CHTR"):
            fields = dict(kv.split(":", 1) for kv in data.rstrip(b"\0").decode().split())
            tracks.append(fields)
    chdofs = 0
    for t in tracks:
        frames = int(t["FRAMES"])
        t["chdframe"] = chdofs
        chdofs += frames + ((4 - frames % 4) % 4)
    return tracks


def user_data(raw, ttype):
    if ttype.startswith("MODE1_RAW") or ttype == "MODE1/2352":
        return raw[16 : 16 + 2048]
    if ttype.startswith("MODE2_FORM1") or ttype.startswith("MODE2_RAW"):
        return raw[24 : 24 + 2048]
    return raw[:2048]  # cooked MODE1


class HDArea:
    """Maps absolute GD-ROM LBAs (45000+) of the last data track to CHD frames."""

    def __init__(self, chd, tracks):
        self.chd = chd
        data_tracks = [t for t in tracks if t["TYPE"] != "AUDIO"]
        self.track = data_tracks[-1]
        if len(data_tracks) > 2 and data_tracks[-1] is not data_tracks[1]:
            pass
        t3 = [t for t in tracks if int(t["TRACK"]) >= 3]
        # Find IP.BIN (LBA 45000) in the first HD track by scanning its first frames.
        first = t3[0]
        base = first["chdframe"]
        for k in range(0, 400):
            ud = user_data(chd.frame(base + k), first["TYPE"])
            if ud.startswith(b"SEGA SEGAKATANA"):
                self.lba45000 = base + k
                break
        else:
            raise ValueError("IP.BIN not found")
        self.ttype = first["TYPE"]
        # Absolute LBA -> chd frame, assuming HD tracks are stored back to back
        # with their pregaps (true for chdman GD-ROM images).
        self.segments = []
        lba = 45000
        for i, t in enumerate(t3):
            frames = int(t["FRAMES"])
            start_chd = t["chdframe"]
            if i == 0:
                start_lba = 45000 - (self.lba45000 - start_chd)
            else:
                start_lba = lba
            self.segments.append((start_lba, start_lba + frames, start_chd, t["TYPE"]))
            lba = start_lba + frames

    def sector(self, lba):
        for s, e, c, ty in self.segments:
            if s <= lba < e:
                return user_data(self.chd.frame(c + lba - s), ty)
        raise ValueError(f"LBA {lba} outside HD area")

    def read(self, lba, size):
        out = bytearray()
        n = (size + 2047) // 2048
        for i in range(n):
            out += self.sector(lba + i)
        return bytes(out[:size])


def iso_walk(hd, lba, size, path=""):
    data = hd.read(lba, size)
    i = 0
    while i < len(data):
        ln = data[i]
        if ln == 0:
            i = (i // 2048 + 1) * 2048
            continue
        rec = data[i : i + ln]
        ext = struct.unpack("<I", rec[2:6])[0]
        sz = struct.unpack("<I", rec[10:14])[0]
        flags = rec[25]
        nl = rec[32]
        name = rec[33 : 33 + nl]
        i += ln
        if name in (b"\0", b"\1"):
            continue
        nm = name.decode("ascii", "replace").split(";")[0]
        full = f"{path}/{nm}"
        if flags & 2:
            yield from iso_walk(hd, ext, sz, full)
        else:
            yield full, ext, sz


def main():
    cmd, path = sys.argv[1], sys.argv[2]
    chd = CHD(path)
    tracks = parse_tracks(chd)
    if cmd == "info":
        print(f"hunkbytes {chd.hunkbytes} unitbytes {chd.unitbytes} hunks {chd.hunks} codecs {[c.decode('latin1') for c in chd.codecs]}")
        kinds = {}
        for t, _, _ in chd.map:
            kinds[t] = kinds.get(t, 0) + 1
        print("hunk types", kinds)
        for t in tracks:
            print(t)
        return
    out = sys.argv[3]
    os.makedirs(out, exist_ok=True)
    hd = HDArea(chd, tracks)
    ip = hd.read(45000, 16 * 2048)
    open(os.path.join(out, "IP.BIN"), "wb").write(ip)
    pvd = hd.sector(45016)
    assert pvd[1:6] == b"CD001", pvd[:8]
    root = pvd[156:190]
    rlba, rsize = struct.unpack("<I", root[2:6])[0], struct.unpack("<I", root[10:14])[0]
    for name, lba, size in iso_walk(hd, rlba, rsize):
        print(f"{lba:7d} {size:10d} {name}")
        dest = os.path.join(out, name.lstrip("/"))
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        if size <= 64 * 1024 * 1024:
            open(dest, "wb").write(hd.read(lba, size))


if __name__ == "__main__":
    main()
