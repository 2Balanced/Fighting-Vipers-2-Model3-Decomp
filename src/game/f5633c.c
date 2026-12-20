/* FUNC 0x5633C 0xF4 */
#include "ppc.h"

extern void wait_frame_part(void);
extern int texture_page_word(int, int);
extern void dma_copy_and_wait(int, unsigned int *, int);
extern void real3d_flush(int);
extern int D_FFDD7000[];
extern int D_FFDD7400[];
extern int D_FFDD7404[];
extern int D_FFDD7408[];
extern int D_FFDD740C[];
extern unsigned int D_798000[];

/* Has the board copy a texture from its own ROM: set i, entry j, or page k instead of the one in
   the list. */
void texture_send_vrom(int i, int j, int k)
{
    int idx, index, a, b, c;
    unsigned int *q;

    idx = D_FFDD7000[i * 2];
    if (D_FFDD7400[idx] != 0x90000000)
        return;
    wait_frame_part();
    q = D_798000;
    index = j * 3 + idx;
    b = D_FFDD7408[index];
    a = D_FFDD7404[index];
    c = D_FFDD740C[index];
    if (k != -1)
        b = texture_page_word(k, b);
    STORE_LE32(q++, a);
    STORE_LE32(q++, b);
    STORE_LE32(q++, c);
    dma_copy_and_wait(0x90000000, D_798000, 3);
    real3d_flush(2);
}
