/* FUNC 0x3A030 0x54 */
typedef struct {
    char pad[0x2E];
    unsigned char active;   /* 0x2E */
    unsigned char flag;     /* 0x2F */
} Obj;

extern int F_3A14C(void);
extern Obj *D_79F58[];

void F_3A030(void)
{
    Obj *o;
    int i = F_3A14C();

    if (i == -1) {
        o = D_79F58[0];
        o->flag = 1;
    } else {
        o = D_79F58[i];
    }
    o->active = 2;
}
