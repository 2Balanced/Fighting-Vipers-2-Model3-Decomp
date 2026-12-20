/* FUNC 0x5FBA4 0xC0 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xB8 - 0x4];
    signed char bB8;               /* 0xB8 */
    signed char bB9;               /* 0xB9 */
} G;

typedef struct {
    char pad0[0x8];
    signed char b8;                /* 0x8 */
} Obj;

register Obj *cur asm("r12");
register G *g asm("r14");

extern G *D_7511C;
extern G *D_75120;
extern signed char D_279668[];
extern signed char D_279670[];
extern void sound_play_game(int);
extern signed char F_60184(signed char i);
extern void F_67BE4(void);
extern void F_44138(unsigned char);

void F_5FBA4(void)
{
    G *tbl[2];
    Obj *o;
    G *p;

    tbl[0] = D_7511C;
    tbl[1] = D_75120;
    o = cur;
    sound_play_game(0xA02C0D);
    g = tbl[o->b8];
    p = g;
    p->bB8 = F_60184(D_279668[o->b8]);
    p->bB9 = D_279670[o->b8];
    F_67BE4();
    p->w0 &= ~1;
    F_44138(o->b8);
}
