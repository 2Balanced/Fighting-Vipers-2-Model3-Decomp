/* FUNC 0x56070 0x174 */
typedef struct {
    int w0;                        /* 0x0 */
    int w4;                        /* 0x4 */
    unsigned int size;             /* 0x8 */
    unsigned char bank;            /* 0xC */
    char padD;
    unsigned short hE;             /* 0xE */
} Job;

typedef struct {
    int kind;                      /* 0x0 */
    int len;                       /* 0x4 */
    char pad8[0xF - 8];
    unsigned char data[1];         /* 0xF */
} Pack;

extern unsigned char D_58FDBB;
extern int D_2750BC, D_2750C8, D_2750CC;
extern unsigned char D_34050B[], D_34050C[];
extern void F_7B4C(int);
extern void F_5655C(unsigned char *, int, unsigned char *);
extern void F_20240(unsigned char *, int *, unsigned int);
extern unsigned int F_A49C(void);
extern void F_A068(void);
extern void F_561E4(int, int, unsigned int);

void F_56070(Job *p, Pack *q)
{
    unsigned int n;

    if (D_58FDBB != 0) {
        if (D_2750BC != 2) {
            F_7B4C(p->bank);
            if (q->kind == 2)
                F_5655C(q->data, q->len, D_34050B);
            else if (q->kind == 0)
                F_20240(D_34050C, &q->len, ((p->size >> 1) + 2) >> 2);
            F_7B4C(3);
        }
        if (D_2750BC == 1)
            return;
        n = F_A49C();
        if (n <= 0x3DA7) {
            if (n <= 0x100E) {
                D_2750CC++;
                F_A068();
            }
        } else {
            D_2750BC = 2;
            D_2750C8++;
            return;
        }
    } else {
        F_7B4C(p->bank);
        if (q->kind == 2)
            F_5655C(q->data, q->len, D_34050B);
        else if (q->kind == 0)
            F_20240(D_34050C, &q->len, ((p->size >> 1) + 2) >> 2);
        F_7B4C(3);
    }
    F_561E4(p->hE, p->w4, p->size);
}
