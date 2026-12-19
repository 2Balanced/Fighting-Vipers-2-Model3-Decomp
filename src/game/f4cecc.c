/* FUNC 0x4CECC 0x4C */
typedef struct {
    char pad[0x4C];
    unsigned int flags;    /* 0x4C */
    char pad50[0x7C - 0x50];
    unsigned int mode;     /* 0x7C */
} Globals;

register Globals *g asm("r14");

extern void F_4CE54(void);

void F_4CECC(void)
{
    unsigned int flags = g->flags;

    if (g->mode & 0x80000) {
        if (flags & 0x200000)
            F_4CE54();
    } else if (g->mode & 0x200000) {
        if (flags & 0x100000)
            F_4CE54();
    }
}
