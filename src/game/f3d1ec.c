/* FUNC 0x3D1EC 0x88 */
typedef struct {
    char pad[0xB8];
    unsigned char b;    /* 0xB8 */
    unsigned char c;    /* 0xB9 */
} Obj;

extern unsigned short D_A12D8[][16];
extern void load_tileset_colors(unsigned short, int);

void F_3D1EC(Obj *a, Obj *b)
{
    load_tileset_colors(D_A12D8[a->c][a->b], 0x2c);
    load_tileset_colors(D_A12D8[b->c][b->b], 0x2d);
}
