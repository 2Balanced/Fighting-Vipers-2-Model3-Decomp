/* FUNC 0x56814 0x114 */
extern int D_FFDCB000[];
extern int D_FFDFA000[], D_3003CC[];
extern char D_FFF10000[];
extern int D_580D34, D_580D44;
extern int D_798000[];
extern int count_nodes();
extern void relocate_nodes(int, int *, int, int);
extern void dma_copy_and_wait(int, int *, int);
extern void send_words(int, int *, int);

/* Sends model n to the graphics board: its nodes, then its polygons. */
void send_model(int n)
{
    int cnt, src, dst, pos, k;

    cnt = D_FFDCB000[n * 2];
    if (cnt != 0) {
        pos = D_580D44;
        dst = ((D_3003CC[n] & 0xFFFFFF) << 2) | 0x8C000000;
        src = D_FFDFA000[n] + (int)D_FFF10000;
        D_580D34 = src;
        k = count_nodes(0, 0);
        relocate_nodes(src, D_798000, pos, k);
        dma_copy_and_wait(dst, D_798000, k * 10);
        D_580D44 += cnt;
        send_words(((pos & 0xFFFFFF) << 2) | 0x98000000, (int *)D_FFDCB000[n * 2 + 1], cnt);
    }
}
