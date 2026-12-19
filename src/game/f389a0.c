/* FUNC 0x389A0 0x218 */
typedef struct {
    char pad0[0x6C];
    int w6C;                       /* 0x6C */
    char pad70[0x1A5A - 0x70];
    short s1A5A;                   /* 0x1A5A */
} Player;

extern int D_11F04C, D_58FD5C;
extern unsigned char D_58145F, D_58145A, D_58FD99;
extern Player *D_7511C, *D_75120;
extern void F_5A2E4(void), F_59970(void), F_59C2C(void), F_5AA58(void), F_59E24(void);
extern void F_5ADE8(void), F_5CD14(void), F_5CCCC(void), F_5ACD4(void), F_5B45C(void), F_5D690(void);
extern void F_59760(void), F_5B188(void), F_5AEE8(void), F_5B2F4(void), F_5BC3C(void), F_5B08C(void);
extern void F_5BAF0(unsigned char), F_5BBAC(unsigned char);

void F_389A0(void)
{
    if ((D_11F04C & 0x80) || (D_58FD5C & 0x2000))
        return;
    if (D_58FD5C & 1)
        F_5A2E4();
    if (D_58FD5C & 2)
        F_59970();
    if (D_58FD5C & 4)
        F_59C2C();
    if (D_58FD5C & 0x10)
        F_5AA58();
    if (D_58FD5C & 8)
        F_59E24();
    if (D_58FD5C & 8) {
        if (D_58145F == 0)
            F_5ADE8();
        else
            F_5CD14();
    }
    if (D_58FD5C & 0x20) {
        if (D_58145F != 0) {
            F_5CCCC();
        } else {
            if (D_58145A == 3)
                F_5ACD4();
            else
                F_5B45C();
            F_5D690();
        }
    }
    if (D_58FD5C & 4)
        F_59760();
    if (D_58FD5C & 0x80)
        F_5B188();
    if (D_58FD5C & 0x100)
        F_5AEE8();
    if (D_58FD5C & 0x200)
        F_5B2F4();
    if (D_58FD5C & 0x4000) {
        if (D_58145F == 0)
            F_5BC3C();
    }
    if (D_58FD5C & 0x400)
        F_5B08C();
    if (D_58FD99 == 0xC) {
        if ((D_7511C->w6C & 0x80) || D_7511C->s1A5A > 0 || (D_7511C->w6C & 0x18000) == 0x8000)
            F_5BAF0(0);
        else
            F_5BBAC(0);
        if ((D_75120->w6C & 0x80) || D_75120->s1A5A > 0 || (D_75120->w6C & 0x18000) == 0x8000)
            F_5BAF0(1);
        else
            F_5BBAC(1);
    }
}
