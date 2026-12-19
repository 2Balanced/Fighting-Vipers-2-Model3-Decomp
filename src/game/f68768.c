/* FUNC 0x68768 0x60 */
typedef struct {
    char pad0[0x34];
    float a;                /* 0x34 */
    char pad1[0x10];
    float b;                /* 0x48 */
    char pad2[0x8];
    int flags;              /* 0x54 */
    char pad3[0x18];
} Obj;                      /* 0x70 */

typedef struct {
    char pad[0xF48];
    Obj obj[24];            /* 0xF48; six functions take its address */
} G;

register G *g asm("r14");
extern unsigned char D_58145F;

/* For each of the 24 objects that has bit 0 set and bit 1 clear: copy b into
   a and set bit 1 (and bit 2 too while D_58145F is set).

   Three details are what the bytes require. The flags are read once into a
   local: CSE forgets every value read through a pointer after any store
   through a pointer, and the original reuses the loaded flags for both
   stores. The two tests are separate ifs: as one && they fold into
   (f & 3) == 1. The count is compared with 0U: against a signed 0 the
   comparison is narrowed to signed char and fold turns i-- != 0 into
   --i != -1. */
void F_68768(void)
{
    Obj *p = g->obj;
    signed char i = 23;

    do {
        int f = p->flags;

        if (f & 1) {
            if (!(f & 2)) {
                p->a = p->b;
                p->flags = f | 2;
                if (D_58145F)
                    p->flags = f | 6;
            }
        }
        p++;
    } while (i-- != 0U);
}
