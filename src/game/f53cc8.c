/* FUNC 0x53CC8 0x90 */
/* RODATA 0xA2560 */
typedef struct {
    char pad0[0x10];
    int a;                          /* 0x10 */
    int b;                          /* 0x14 */
    char pad1[0x1E - 0x18];
    unsigned short c;               /* 0x1E */
} Obj;

extern void F_1FC0(Obj *);
extern void F_52D18(Obj *);
extern void F_51B9C(int, int, float);
extern void F_201C(void);

void F_53CC8(Obj *p)
{
    float f;

    F_1FC0(p);
    F_52D18(p);
    f = p->c;
    F_51B9C(p->b, p->a, f * 0.03333333333333333);
    F_201C();
}
