/* FUNC 0x5633C 0xF4 */
#include "ppc.h"

extern void wait_frame_part(void);
extern int texture_page_word(int, int);
extern void dma_copy_and_wait(int, unsigned int *, int);
extern void real3d_flush(int);
extern int CROM_TEXTURE_SETS[];
extern int CROM_TEXTURES[];
extern unsigned int dma_buffer[];

/* Has the board copy a texture from its own ROM: set i, entry j, or page k instead of the one in
   the list. */
void texture_send_vrom(int i, int j, int k)
{
    int idx, index, a, b, c;
    unsigned int *q;

    idx = CROM_TEXTURE_SETS[i * 2];
    if (CROM_TEXTURES[idx] != 0x90000000)
        return;
    wait_frame_part();
    q = dma_buffer;
    index = j * 3 + idx;
    b = CROM_TEXTURES[index + 2];
    a = CROM_TEXTURES[index + 1];
    c = CROM_TEXTURES[index + 3];
    if (k != -1)
        b = texture_page_word(k, b);
    STORE_LE32(q++, a);
    STORE_LE32(q++, b);
    STORE_LE32(q++, c);
    dma_copy_and_wait(0x90000000, dma_buffer, 3);
    real3d_flush(2);
}
