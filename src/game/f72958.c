/* FUNC 0x72958 0x14C */
typedef struct {
    char pad0[0xC0];
    int wC0;                       /* 0xC0 */
} Obj;

extern Obj *D_7511C, *D_75120, *D_75124;
extern unsigned char D_58FD9F, D_58FDA3, D_58FDA6, D_58FDA7, D_58FDB0, D_58FDB4, D_58FDB5, D_581452, D_5818ED;
extern int D_5819F8, D_580DA0;
extern int D_483728[];
extern void stop_stage_ambience(void), set_stage_fog(void), load_stage_record(void);
extern void F_67B94(Obj *);
extern void F_5E010(int);

void F_72958(void)
{
    D_483728[D_58FDB5] = D_5819F8 - D_580DA0;
    D_58FDB5++;
    D_58FDA7 = 0;
    stop_stage_ambience();
    if (D_58FDB5 > 9) {
        F_67B94(D_7511C);
        F_67B94(D_75120);
        set_stage_fog();
        D_58FDB0 = 0;
        D_58FDA3 = 0;
        D_58FD9F = 4;
        D_58FDB4++;
        D_580DA0 = D_5819F8;
        load_stage_record();
        D_75124->wC0 = 0;
        F_5E010(0xA);
        if (D_581452 == 3) {
            D_5818ED = 4;
            D_58FDA7 = 0;
            D_58FDA6 = 0;
        }
    } else {
        if (D_58FDB5 == 8)
            D_58FDB5++;
        D_58FDB4 = 0;
        D_58FDA3 = 0;
    }
}
