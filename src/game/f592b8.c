/* FUNC 0x592B8 0xC8 */
typedef struct {
    char pad[8];
    signed char idx;                /* 0x8 */
} Obj;

extern void F_1FC0(void);
extern void F_2078(char *);
extern void F_20D4(char *);
extern void F_201C(void);
extern void F_224C0();
extern char D_471C48[];
extern char D_471CA0[];
extern char D_471CE8[];

void F_592B8(Obj *o)
{
    int i = o->idx * 0xA00;
    char *q;
    char *p;

    F_1FC0();
    F_2078((char *)o + 0x63C8);
    F_20D4(D_471CA0 + i);
    F_224C0(D_471C48 + o->idx * 0xA00);
    F_2078((char *)o + 0x6368);
    q = D_471CE8;
    p = q + i;
    F_20D4(p + 0x58);
    F_224C0(q + o->idx * 0xA00);
    F_201C();
}
