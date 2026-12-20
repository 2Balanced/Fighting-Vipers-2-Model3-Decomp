/* FUNC 0x690F0 0x88 */
typedef struct {
    char pad[8];
    signed char sel;
} Globals;

typedef struct {
    char pad[0x2E];
    short type;
    char pad2[0xA0 - 0x30];
} Item;

register Globals *g asm("r14");

extern int ramobj_load();
extern Item D_473048[];
extern char D_473188[];

void F_690F0(void)
{
    ramobj_load(&D_473048[g->sel], 0x43A, &D_473188[g->sel << 15]);
    D_473048[g->sel].type = 2;
}
