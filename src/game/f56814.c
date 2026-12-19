/* FUNC 0x56814 0x114 */
extern int D_FFDCB000[];
extern int D_FFDFA000[], D_3003CC[];
extern char D_FFF10000[];
extern int D_580D34, D_580D44;
extern int D_798000[];
extern int F_56928();
extern void F_569A0(int, int *, int, int);
extern void F_333F4(int, int *, int);
extern void F_56A98(int, int *, int);

void F_56814(int n)
{
    int cnt, src, dst, pos, k;

    cnt = D_FFDCB000[n * 2];
    if (cnt != 0) {
        pos = D_580D44;
        dst = ((D_3003CC[n] & 0xFFFFFF) << 2) | 0x8C000000;
        src = D_FFDFA000[n] + (int)D_FFF10000;
        D_580D34 = src;
        k = F_56928(0, 0);
        F_569A0(src, D_798000, pos, k);
        F_333F4(dst, D_798000, k * 10);
        D_580D44 += cnt;
        F_56A98(((pos & 0xFFFFFF) << 2) | 0x98000000, (int *)D_FFDCB000[n * 2 + 1], cnt);
    }
}
