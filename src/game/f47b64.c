/* FUNC 0x47B64 0x44 */
typedef struct {
    char pad[0xDF0];
    float x;      /* 0xDF0 */
    float y;      /* 0xDF4 */
    float z;      /* 0xDF8 */
} Globals;

register Globals *g asm("r14");
register Globals *h asm("r15");

extern void F_47BA8(Globals *, float, float, float);

void F_47B64(void)
{
    F_47BA8(g, g->x, g->y, g->z);
    F_47BA8(h, h->x, h->y, h->z);
}
