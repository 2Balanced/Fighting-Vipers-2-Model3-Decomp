/* FUNC 0x3D164 0x88 */
extern unsigned short D_A12D8[][16];
extern void load_tileset_tiles(unsigned short, int);

typedef struct {
    char pad[0xB8];
    unsigned char col;      /* 0xB8 */
    unsigned char row;      /* 0xB9 */
} Obj;

void F_3D164(Obj *a, Obj *b)
{
    load_tileset_tiles(D_A12D8[a->row][a->col], 0x2c);
    load_tileset_tiles(D_A12D8[b->row][b->col], 0x2d);
}
