/* FUNC 0x64548 0x34 */
typedef struct {
    char pad0[0x60];
    int f60;                /* 0x60 */
    int f64;                /* 0x64 */
    short f68;              /* 0x68 */
    short f6a;              /* 0x6A */
    short f6c;              /* 0x6C */
    short f6e;              /* 0x6E */
    char pad70[0x21];
    unsigned char f91;      /* 0x91 */
    unsigned char f92;      /* 0x92 */
    unsigned char f93;      /* 0x93 */
} Obj;

register Obj *cur asm("r12");

/* The statement order was found by search: the scheduler, not the order of the
   stores, gives it away (li r9,0 sits before the first store). */
void F_64548(void)
{
    cur->f60 = 1;
    cur->f68 = 0;
    cur->f6c = 0;
    cur->f91 = 0;
    cur->f92 = 0;
    cur->f93 = 0;
    cur->f64 = 0;
    cur->f6e = 0;
}
