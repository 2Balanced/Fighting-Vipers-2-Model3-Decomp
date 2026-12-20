/* FUNC 0x725D0 0x14C */
typedef struct {
    char pad0[0xB8];
    unsigned char bB8;             /* 0xB8 */
    unsigned char bB9;             /* 0xB9 */
    char padBA[0xC0 - 0xBA];
    int wC0;                       /* 0xC0 */
} Obj;

register Obj *cur asm("r12");

extern Obj *D_7511C, *D_75120, *D_75124, *D_75128, *D_7515C;
extern int D_580D9C, D_580DA0, D_580DA8, D_5819F8;
extern unsigned char D_58FDB4, D_58FDB5;
extern void F_67B94(Obj *);
extern void F_72C70(void), F_3F874(void), load_stage_record(void), send_stage_dspcc(void), play_stage_ambience(void);
extern void F_44138();
extern void F_5E010(int);

void F_725D0(void)
{
    int a, b, c, d;

    F_67B94(D_75128);
    F_67B94(D_7511C);
    F_67B94(D_75120);
    F_67B94(D_7515C);
    a = D_7511C->bB8;
    b = D_75120->bB8;
    c = D_7511C->bB9;
    d = D_75120->bB9;
    F_72C70();
    if (a != D_7511C->bB8 || c != D_7511C->bB9) {
        cur = D_7511C;
        F_3F874();
        F_44138(0);
    }
    if (b != D_75120->bB8 || d != D_75120->bB9) {
        cur = D_75120;
        F_3F874();
        F_44138(1);
    }
    D_580DA8 = 0;
    D_580DA0 = D_580D9C = D_5819F8;
    D_75124->wC0 = 0;
    load_stage_record();
    send_stage_dspcc();
    play_stage_ambience();
    F_5E010(D_58FDB5);
    D_58FDB4++;
}
