/* FUNC 0x3D0DC 0x88 */
typedef struct {
    char pad[0xB8];
    unsigned char x;    /* 0xB8 */
    unsigned char y;    /* 0xB9 */
} Obj;

extern unsigned short D_A12D8[][16];
extern void F_20694(unsigned short, int);

void F_3D0DC(Obj *a, Obj *b)
{
    F_20694(D_A12D8[a->y][a->x], 0x2c);
    F_20694(D_A12D8[b->y][b->x], 0x2d);
}
