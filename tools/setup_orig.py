"""Make orig/model3/fvipers2_ram.bin, the image the build compares with, from your
own MAME dump of Fighting Vipers 2 Rev A (fvipers2.zip).

    py -3.14 -I tools/setup_orig.py <path to fvipers2.zip>
    py -3.14 -I tools/setup_orig.py <path to fvipers2o.zip>     the older revision, for build.py --older

Builds the 8 MB fixed CROM from the four program ROMs (IC17-20), inflates the gzip
stream at its start (the boot ROM inflates it to RAM 0) and checks the SHA-1. Which of
the two revisions a zip holds is told by that sum, not by its name.
"""
import hashlib
import os
import sys
import zlib

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves the script folder out
import build_crom  # noqa: E402
import fv2  # noqa: E402


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    crom, perm, swap, _ = build_crom.build(sys.argv[1])
    d = zlib.decompressobj(31)
    ram = d.decompress(crom)
    digest = hashlib.sha1(ram).hexdigest()
    if digest == fv2.ORIG_SHA1:
        out = fv2.ORIG
    elif digest == fv2.ORIG_OLDER_SHA1:
        out = fv2.ORIG_OLDER
    else:
        sys.exit(f"inflated image is {len(ram):#x} bytes, sha1 {digest}; expected Rev A "
                 f"{fv2.ORIG_SHA1} (fvipers2.zip) or the older revision {fv2.ORIG_OLDER_SHA1} (fvipers2o.zip)")
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out.replace("_ram.bin", "_crom.bin"), "wb").write(crom)
    open(out, "wb").write(ram)
    print(f"wrote {out} ({len(ram):#x} bytes, sha1 {digest}) and the CROM beside it")


if __name__ == "__main__":
    main()
