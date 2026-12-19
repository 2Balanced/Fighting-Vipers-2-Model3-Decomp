/* FUNC 0x3D164 0x88 */
extern unsigned short D_A12D8[][16];
extern void F_206B8(unsigned short, int);

typedef struct {
    char pad[0xB8];
    unsigned char col;      /* 0xB8 */
    unsigned char row;      /* 0xB9 */
} Obj;

void F_3D164(Obj *a, Obj *b)
{
    F_206B8(D_A12D8[a->row][a->col], 0x2c);
    F_206B8(D_A12D8[b->row][b->col], 0x2d);
}
