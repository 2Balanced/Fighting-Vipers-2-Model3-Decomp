/* FUNC 0x467A8 0x3C */
typedef struct {
    char pad[0x1AE];
    unsigned short t;
} S;

typedef struct {
    char pad[0xD4];
    short v;
} Obj;

register Obj *cur asm("r12");

extern S *D_7511C, *D_75120;

void F_467A8(void)
{
    short d = (short)(D_7511C->t - D_75120->t - 0x8000);

    if (d < 0)
        d = -d;
    cur->v = d;
}
