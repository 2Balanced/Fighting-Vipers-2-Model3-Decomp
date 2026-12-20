/* FUNC 0x727B8 0x110 */
typedef struct {
    char pad0[0xB8];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0xE2 - 0xB9];
    unsigned char bE2;             /* 0xE2 */
} Obj;

extern Obj *D_7511C, *D_75120, *D_75128, *D_7515C;
extern unsigned char D_581452, D_581887, D_580DA4;
extern unsigned char D_58FD9F, D_58FDA3, D_58FDA7, D_58FDB4, D_58FDB5;
extern int D_5819F8, D_58FD8C;
extern void replay(void), camera_draw_view(void);
extern void F_67B80(Obj *, void (*)(void));
extern void F_3B5E4(void), F_3B534(void);
extern void F_5E13C(unsigned char, unsigned char);

void F_727B8(void)
{
    F_67B80(D_75128, replay);
    F_67B80(D_7515C, camera_draw_view);
    D_58FDA7 = 0;
    D_58FD8C = D_5819F8;
    F_3B5E4();
    F_3B534();
    if (D_580DA4 != 0)
        F_5E13C(D_58FDB5, D_7511C->bB8);
    else
        F_5E13C(D_58FDB5, D_75120->bB8);
    if (D_581452 == 3) {
        D_7515C->bE2 = 0x1A;
        D_58FDA3 = 3;
        D_581887 = D_58FD9F - 13;
    } else {
        D_7515C->bE2 = 0xA;
        D_58FDA3 = 0;
    }
    D_58FDB4++;
}
