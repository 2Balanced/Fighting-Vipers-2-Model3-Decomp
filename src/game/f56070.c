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
extern void crom_bank(int);
extern void F_5655C(unsigned char *, int, unsigned char *);
extern void copy_word_block(unsigned char *, int *, unsigned int);
extern unsigned int frame_time_us(void);
extern void wait_frame_part(void);
extern void F_561E4(int, int, unsigned int);

void F_56070(Job *p, Pack *q)
{
    unsigned int n;

    if (D_58FDBB != 0) {
        if (D_2750BC != 2) {
            crom_bank(p->bank);
            if (q->kind == 2)
                F_5655C(q->data, q->len, D_34050B);
            else if (q->kind == 0)
                copy_word_block(D_34050C, &q->len, ((p->size >> 1) + 2) >> 2);
            crom_bank(3);
        }
        if (D_2750BC == 1)
            return;
        n = frame_time_us();
        if (n <= 0x3DA7) {
            if (n <= 0x100E) {
                D_2750CC++;
                wait_frame_part();
            }
        } else {
            D_2750BC = 2;
            D_2750C8++;
            return;
        }
    } else {
        crom_bank(p->bank);
        if (q->kind == 2)
            F_5655C(q->data, q->len, D_34050B);
        else if (q->kind == 0)
            copy_word_block(D_34050C, &q->len, ((p->size >> 1) + 2) >> 2);
        crom_bank(3);
    }
    F_561E4(p->hE, p->w4, p->size);
}
