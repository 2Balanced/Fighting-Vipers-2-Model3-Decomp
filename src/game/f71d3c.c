/* FUNC 0x71D3C 0xA0 */
extern unsigned int D_591D14;
extern unsigned char D_58145F;
extern unsigned int D_58FD4C;
extern unsigned int D_58FD50;
extern int D_581408;
extern void F_71EC8(void);
extern void F_7209C(void);
extern void F_71DDC(void);

void F_71D3C(void)
{
    unsigned int flags;

    if ((D_591D14 & 0x24000000) || D_58145F)
        return;
    flags = D_58FD4C;
    if (!(flags & 0x3FC00000))
        return;
    if ((flags & 0x3000000) && (D_58FD50 & 0x78000))
        return;
    if (flags & 0xC00000) {
        F_71EC8();
        return;
    }
    if (flags & 0x30000000) {
        F_7209C();
        return;
    }
    if (flags & 0xC000000) {
        if (D_581408 > 0)
            F_7209C();
        return;
    }
    F_71DDC();
}
