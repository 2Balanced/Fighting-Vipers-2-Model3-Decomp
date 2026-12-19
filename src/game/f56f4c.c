/* FUNC 0x56F4C 0x5C */
typedef struct {
    char pad[0x44];
    int n;                      /* 0x44 */
} Obj;

register Obj *cur asm("r12");

extern unsigned int D_591D14;
extern void *D_7511C, *D_75120;
extern void F_56FA8(void *);

void F_56F4C(void)
{
    if (!(D_591D14 & 0x4000000)) {
        if (++cur->n > 16)
            cur->n = D_591D14 & 0x4000000;
    }
    F_56FA8(D_7511C);
    F_56FA8(D_75120);
}
