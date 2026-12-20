/* FUNC 0x730E4 0x24C */
/* RODATA 0xB4278 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x1C - 4];
    unsigned short h1C;            /* 0x1C */
    short len;                     /* 0x1E */
    unsigned short scene;          /* 0x20 */
    char pad22[0x27 - 0x22];
    unsigned char b27;             /* 0x27 */
    float f28;                     /* 0x28 */
    float f2C;                     /* 0x2C */
    int w30;                       /* 0x30 */
} Setup;                           /* 0x34 */

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[4];
    signed char b8;                /* 0x8 */
    char pad9[0x60A3 - 9];
    unsigned char b60A3;           /* 0x60A3 */
} G;

typedef struct {
    char pad0[0x3EC];
    short s3EC;                    /* 0x3EC */
} Cam;

register G *cur asm("r12");
register G *g asm("r14");
register G *g2 asm("r15");

extern unsigned char D_580DFC, D_580DCC, D_580E08, D_58FD9F;
extern int D_580DEC, D_580E10, D_580E0C, D_580DE4, D_580E18;
extern short D_580DD2, D_580DB4;
extern int D_581A08, D_580DB0, D_58FD54;
extern float D_580E04, D_5813FC;
extern Setup D_293754[];
extern Setup *D_580DF0;
extern G *D_580DF8, *D_580DE8;
extern Cam *D_7515C;
extern int *D_75130;
extern void F_440A0(signed char type, float x, float y, float z, short f_c);
extern void F_3F874(void), load_stage_record(void), F_5E64C(void), F_73764(void);
extern void F_73614(Setup *, G *), F_73654(Setup *, G *), F_73B38(Setup *), F_73330(Setup *);

void F_730E4(void)
{
    Setup *s, *q;

    s = D_580DF0 = &D_293754[D_580DFC];
    D_580DB4 = s->len;
    if (D_580DD2 < D_580DB4 && D_580DD2 > 0) {
        F_73330(s);
        return;
    }
    g->w0 = 0;
    g2->w0 = 0;
    if (D_580DD2 > 0) {
        D_580DD2 = 1;
        q = s + 1;
        D_580DFC++;
    } else if (D_580DFC > 1) {
        q = s - 1;
        D_580DFC--;
        D_580DD2 = q->len;
    } else {
        q = D_293754;
        D_580DFC = 0;
        D_580DD2 = q->len;
    }
    if (q->w0 == -1) {
        D_580E08 = 3;
        D_58FD54 = 0xCC;
        F_5E64C();
        return;
    }
    if (q->scene != 0xF) {
        if (s->scene != q->scene) {
            F_73764();
            D_580E04 = q->f2C;
            F_440A0(D_580DF8->b8, 0, D_580E04, 0, 0);
            F_73614(q, D_580DE8);
            cur = D_580DF8;
            F_3F874();
            if (q->scene == 0xB) {
                D_580DF8->b60A3 = 1;
                *D_75130 |= 2;
            }
        }
        F_73654(q, D_580DF8);
    }
    D_580DCC = 0;
    D_580DEC = 0;
    D_580E10 = 0;
    D_580E0C = 0;
    D_580DE4 = 0;
    D_580E18 = 0;
    D_7515C->s3EC = 0;
    D_580DB0 = q->h1C;
    D_581A08 = q->w30;
    D_58FD9F = q->b27;
    load_stage_record();
    D_5813FC = q->f28;
    F_73B38(q);
    F_73330(q);
}
