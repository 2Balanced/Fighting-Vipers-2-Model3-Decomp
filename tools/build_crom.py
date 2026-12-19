"""Assemble the Model 3 fixed CROM (8 MB at 0xFF800000) from a MAME zip.

Usage: py -I tools/build_crom.py <zip> <out.bin>
Tries every ordering of the four IC17-20 program ROMs, with and without
byte swapping of each 16-bit word, and keeps the one in which the most
aligned words decode as `blr` / `mflr r0` (big-endian PowerPC).
"""
import itertools
import struct
import sys
import zipfile

BLR, MFLR_R0 = 0x4E800020, 0x7C0802A6


def interleave(roms, swap):
    out = bytearray(len(roms[0]) * 4)
    for lane, data in enumerate(roms):
        even, odd = data[0::2], data[1::2]
        out[lane * 2 :: 8] = odd if swap else even
        out[lane * 2 + 1 :: 8] = even if swap else odd
    return out


def score(img):
    """(blr/mflr count, `lis rD` followed by addi/ori/load using rD) - the second
    term decides between orderings that hold the same words in a different order."""
    n = len(img) // 4
    w = struct.unpack(f">{n}I", img[: n * 4])
    calls = sum(1 for x in w if x == BLR or x == MFLR_R0)
    pairs = 0
    for a, b in zip(w, w[1:]):
        if a >> 26 == 15 and (a >> 16) & 31 == 0:  # lis rD,imm
            rd = (a >> 21) & 31
            if b >> 26 in (14, 24, 32, 34, 36, 40, 48) and (b >> 16) & 31 == rd:
                pairs += 1
    return calls, pairs


def main():
    zpath, outpath = sys.argv[1], sys.argv[2]
    img, perm, swap, s = build(zpath)
    open(outpath, "wb").write(img)
    print(f"lanes (byte offset 0,2,4,6) = {perm} swap16={swap} sample_score={s}")
    print(f"full score blr+mflr = {score(img)}  size = {len(img):#x}")
    reset = struct.unpack(">8I", img[0x700100:0x700120])
    print("0xFFF00100:", " ".join(f"{x:08X}" for x in reset))


def build(zpath):
    """(CROM image, lane order, swap16, score) from a MAME zip."""
    zf = zipfile.ZipFile(zpath)
    names = sorted(
        (n for n in zf.namelist() if n.split(".")[-1] in ("17", "18", "19", "20")),
        key=lambda n: int(n.split(".")[-1]),
    )
    assert len(names) == 4, names
    data = {n: zf.read(n) for n in names}
    # Score on the top 1 MB of the image (0xFFF00000-, reset vectors), then build the winner.
    sample = {n: d[-0x40000:] for n, d in data.items()}
    best = None
    for perm in itertools.permutations(names):
        for swap in (False, True):
            s = score(interleave([sample[n] for n in perm], swap))
            if best is None or s > best[0]:
                best = (s, perm, swap)
    s, perm, swap = best
    return interleave([data[n] for n in perm], swap), perm, swap, s


if __name__ == "__main__":
    main()
