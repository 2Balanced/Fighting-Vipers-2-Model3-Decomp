/* FUNC 0x72E8C 0x238 */
/* RODATA 0xB4274 */
typedef struct {
    char pad0[0x1C];
    unsigned short h1C;            /* 0x1C */
    char pad1E[0x27 - 0x1E];
    unsigned char b27;             /* 0x27 */
    float f28;                     /* 0x28 */
    float f2C;                     /* 0x2C */
    int w30;                       /* 0x30 */
} Setup;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[4];
    signed char b8;                /* 0x8 */
} G;

typedef struct {
    char pad0[0xE2];
    unsigned char bE2;             /* 0xE2 */
    char padE3[0x3EC - 0xE3];
    short s3EC;                    /* 0x3EC */
} Cam;

typedef struct {
    int w0;
    char pad4[0xC];
} Pad;                             /* 0x10 */

register G *cur asm("r12");
register G *g asm("r14");
register G *g2 asm("r15");

extern unsigned char D_580DFC, D_580DDA, D_580E08, D_58FD9F, D_292916;
extern int D_580DEC, D_580E10, D_580E0C, D_580DE4, D_580E18, D_580DC4;
extern short D_580DD2;
extern int D_274654, D_5813F0, D_5814B4, D_581A08, D_580DB0, D_274640, D_274634;
extern float D_580E04, D_5813FC;
extern Setup D_293754;
extern G *D_7511C, *D_75120, *D_580DF8, *D_580DE8;
extern Cam *D_7515C;
extern Pad D_3179CC[2];
extern char D_3111CC[];
extern volatile int D_F110003C;
extern char D_F1000000[];
extern void F_440A0(signed char type, float x, float y, float z, short f_c);
extern void F_3F874(void), load_stage_record(void), F_3B498(void), F_3D9DC(void);
extern void F_73614(Setup *, G *), F_73654(Setup *, G *), F_73B38(Setup *);
extern void fill_word_block(void *, int, int);

void F_72E8C(void)
{
    Setup *s = &D_293754;
    int n = 0;

    D_580DFC = 0;
    D_580DEC = n;
    D_580E10 = n;
    D_580E0C = n;
    D_580DE4 = n;
    D_580E18 = n;
    D_580DC4 = n;
    D_580DDA = 0;
    D_580DD2 = 1;
    D_580E08 = 2;
    D_274654 = 0x300;
    D_5813F0 |= 0x20;
    D_5814B4 = 1;
    D_580DF8 = D_7511C;
    D_580DE8 = D_75120;
    g = D_580DF8;
    g->w0 = 0;
    g2 = D_580DE8;
    g2->w0 = 0;
    D_7515C->s3EC = 0;
    D_7515C->bE2 = 0x1C;
    D_581A08 = s->w30;
    D_580E04 = s->f2C;
    D_580DB0 = s->h1C;
    F_440A0(D_580DF8->b8, 0, s->f2C, 0, 0);
    cur = D_580DF8;
    F_3F874();
    D_58FD9F = s->b27;
    load_stage_record();
    D_5813FC = s->f28;
    F_73614(s, D_580DE8);
    F_73654(s, D_580DF8);
    F_73B38(s);
    if (D_3179CC[0].w0 == 0x20 && D_3179CC[1].w0 == 0x20)
        D_292916 = 1;
    else
        D_292916 = 0;
    F_3B498();
    F_3D9DC();
    fill_word_block(D_3111CC, 0x800, 0);
    fill_word_block(D_F1000000, 0x10, 0xF0F0F0F);
    D_F110003C = 0;
    D_274640 = 1;
    D_274634 = 1;
}
