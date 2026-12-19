/* FUNC 0x66FA8 0xE0 */
/* RODATA 0xB1F80 */
typedef struct {
    float x, y, z;
    unsigned short a, b;
} Rec;

extern void F_1FC0(void);
extern void F_2610(float, float, float);
extern void F_25E8(float, float, float);
extern void F_81F4(int);
extern void F_8238(int);
extern void F_6B3C(int);
extern void F_201C(void);
extern unsigned short D_5819F8[];

void F_66FA8(void)
{
    Rec tbl[4] = {
        { 111.7f, 95.3f, 3759.9f, 0, 5033 },
        { 460.0f, 95.3f, 3469.5f, 16384, 5033 },
        { 292.1f, 84.3f, 3435.0f, 32768, 5033 },
        { 30.8f, 84.3f, 3525.0f, 49152, 5033 }
    };
    unsigned char i;

    for (i = 0; i <= 3; i++) {
        F_1FC0();
        F_2610(tbl[i].x, tbl[i].y, tbl[i].z);
        F_25E8(100.0f, 100.0f, 100.0f);
        F_81F4(tbl[i].a + (D_5819F8[1] << 7));
        F_8238(0x2000);
        F_6B3C(tbl[i].b);
        F_201C();
    }
}
