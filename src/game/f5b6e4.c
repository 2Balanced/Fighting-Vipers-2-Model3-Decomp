/* FUNC 0x5B6E4 0xBC */
typedef struct {
    char pad[0xF44];
    int flags;                      /* 0xF44 */
} Obj;

extern Obj *D_7511C, *D_75120;
extern char D_2774C4[], D_277564[];
extern void F_209B8(void *, int, int, int);

void F_5B6E4(void)
{
    int v;

    v = D_7511C->flags & 0xC;
    if (v)
        F_209B8(D_2774C4, 5, 0, 0x50);
    if (v == 0xC)
        F_209B8(D_277564, 5, 0, 0x50);
    v = D_75120->flags & 0xC;
    if (v)
        F_209B8(D_2774C4, 6, 0, 0x50);
    if (v == 0xC)
        F_209B8(D_277564, 6, 0, 0x50);
}
