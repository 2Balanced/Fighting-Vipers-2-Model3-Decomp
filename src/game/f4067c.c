/* FUNC 0x4067C 0x6C */
typedef struct {
    char pad[0x50];
    int f50;                /* 0x50 */
} G;

register G *g asm("r14");
register G *h asm("r15");

extern void F_410BC(void);
extern void F_406E8(void);

/* Runs F_410BC for the object in r14 and then, swapped into r14, for the one
   in r15; then F_406E8 for the first, and clears f50 in both. The globals are
   set again after the last call (a call may change them): those two copies
   are what the bytes have. */
void F_4067C(void)
{
    G *a = g;
    G *b = h;

    F_410BC();
    g = b;
    F_410BC();
    g = a;
    F_406E8();
    g = a;
    g->f50 = 0;
    h = b;
    h->f50 = 0;
}
