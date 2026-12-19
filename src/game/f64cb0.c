/* FUNC 0x64CB0 0xC4 */
/* RODATA 0xB1CF8 */
typedef struct {
    short v;      /* 0x0 */
    short a;      /* 0x2 */
    short b;      /* 0x4 */
} Rec;

extern Rec D_B1A38[];
extern unsigned char D_58FD9F;
extern float D_580D58;

extern void F_1FC0(void);
extern void F_8160(float);
extern void F_827C(float);
extern void F_82CC(float);
extern void F_6B3C(int);
extern void F_201C(void);

void F_64CB0(void)
{
    if (D_B1A38[D_58FD9F].v >= 0) {
        F_1FC0();
        switch (D_58FD9F) {
        case 1:
            F_8160(-0.018f);
            break;
        case 10:
        case 11:
            F_8160(-0.01f);
            break;
        }
        F_827C(D_580D58);
        F_82CC(D_580D58);
        F_6B3C(D_B1A38[D_58FD9F].v);
        F_201C();
    }
}
