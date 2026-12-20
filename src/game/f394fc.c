/* FUNC 0x394FC 0x194 */
/* DATA 0x2743B4 */
typedef struct {
    int w0, w4, w8;
} Req;

typedef struct {
    char pad0[0x2E];
    unsigned char b2E;             /* 0x2E */
} Win;

typedef struct Ent Ent;

extern Win *D_79F58[];
extern int D_274384, D_274388, D_27438C, D_274390, D_274394, D_274398;
extern int F_3A100(void);
extern void F_39FA0(), F_3A030(), F_3A084();
extern int F_39EFC(int, int, int *, int *, void (*)());
extern int F_39690(int, int, Ent *, unsigned int);

typedef struct {
    int n0;
    void *p4;
} Rec_2743B4;
typedef struct {
    int n0;
    void *p4;
} Rec_2743C4;
typedef struct {
    int n0;
    void *p4;
} Rec_2743D4;
typedef struct {
    int n0;
    void *p4;
} Rec_2743F4;

extern void F_39870();
extern void F_396F4();
extern void F_39990();
extern void F_399E0();
extern void F_39D84();
extern void F_39DDC();
extern void F_39E40();
extern void F_39E98();
extern void F_39A84();
extern void F_39AD4();
extern void F_39A5C();
extern void F_39AAC();

Rec_2743B4 D_2743B4[] = {
    {16, F_39870},
    {64, F_396F4},
};

Rec_2743C4 D_2743C4[] = {
    {512, F_39990},
    {256, F_399E0},
};

Rec_2743D4 D_2743D4[] = {
    {640, F_39D84},
    {384, F_39DDC},
    {2176, F_39E40},
    {1152, F_39E98},
};

Rec_2743F4 D_2743F4[] = {
    {1184, F_39A84},
    {2208, F_39AD4},
    {1056, F_39A5C},
    {2080, F_39AAC},
};

void F_394FC(Req *p)
{
    int n = F_3A100();
    int m;

    if (n >= 0) {
        if (p->w8 & 2)
            D_79F58[n]->b2E = 1;
        if (F_39EFC(p->w8, 0x20, &D_27438C, &D_274390, F_39FA0) != 0)
            return;
    } else {
        if (F_39EFC(p->w8, 0x10, &D_274394, &D_274398, F_3A084) != 0)
            return;
        F_39EFC(p->w8, 0x40, &D_274384, &D_274388, F_3A030);
        return;
    }
    if (F_39690(n, p->w8, D_2743B4, 2) != 0)
        return;
    if (p->w0 & 0x20) {
        m = p->w4;
        m |= 0x20;
        if (p->w0 & 0x80)
            m |= 0x80;
        if (F_39690(n, m, D_2743F4, 4) != 0)
            return;
    }
    if (p->w0 & 0x80)
        F_39690(n, p->w4 | 0x80, D_2743D4, 4);
    else
        F_39690(n, p->w4, D_2743C4, 2);
}
