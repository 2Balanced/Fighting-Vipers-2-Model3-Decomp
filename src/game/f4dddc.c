/* FUNC 0x4DDDC 0xBC */
typedef struct {
    unsigned int flags;
} Obj;

register Obj *p asm("r14");
register Obj *q asm("r15");

extern unsigned int D_591D14, D_58FD4C, D_58FD50;
extern Obj *D_7511C, *D_75120;
extern void F_4DE98(void);
extern void F_4E6C8(void);

void F_4DDDC(void)
{
    if (!(D_591D14 & 0x4000000) && !(D_58FD4C & 0xC00000)
        && (!(D_58FD4C & 0x1000000) || !(D_58FD50 & 0x1000))) {
        if (D_7511C->flags & 1) {
            if (D_75120->flags & 1) {
                p = D_7511C;
                q = D_75120;
                F_4DE98();
                p = D_75120;
                q = D_7511C;
                F_4DE98();
                p = D_7511C;
                q = D_75120;
                F_4E6C8();
                p = D_75120;
                q = D_7511C;
                F_4E6C8();
            }
        }
    }
}
