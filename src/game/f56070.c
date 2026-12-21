/* FUNC 0x56070 0x174 */
#include "texture.h"

extern unsigned char load_in_spare_time;
extern int D_2750BC, D_2750C8, D_2750CC;
extern unsigned char texture_buffer[];
extern void crom_bank(int);
extern void lzss_unpack(unsigned char *, int, unsigned char *);
extern void copy_word_block(unsigned char *, int *, unsigned int);
extern unsigned int frame_time_us(void);
extern void wait_frame_part(void);
extern void texture_send(int, int, unsigned int);

/* Unpacks a piece of texture and sends it to the graphics board. It stops when the frame is over
   and goes on in the next. */
void texture_load_piece(TextureJob *p, PackedTexture *q)
{
    unsigned int n;

    if (load_in_spare_time != 0) {
        if (D_2750BC != 2) {
            crom_bank(p->bank);
            if (q->kind == 2)
                lzss_unpack(q->data, q->length, texture_buffer + 7);
            else if (q->kind == 0)
                copy_word_block(texture_buffer + 8, &q->length, ((p->size >> 1) + 2) >> 2);
            crom_bank(3);
        }
        if (D_2750BC == 1)
            return;
        n = frame_time_us();
        if (n <= 0x3DA7) {
            if (n <= 0x100E) {
                D_2750CC++;
                wait_frame_part();
            }
        } else {
            D_2750BC = 2;
            D_2750C8++;
            return;
        }
    } else {
        crom_bank(p->bank);
        if (q->kind == 2)
            lzss_unpack(q->data, q->length, texture_buffer + 7);
        else if (q->kind == 0)
            copy_word_block(texture_buffer + 8, &q->length, ((p->size >> 1) + 2) >> 2);
        crom_bank(3);
    }
    texture_send(p->kind, p->place, p->size);
}
