/* FUNC 0x67088 0xE0 */
/* RODATA 0xB1FC4 */
typedef struct {
    float x, y, z;
    unsigned short a;
    unsigned short b;
} Vec;

typedef struct {
    char pad[2];
    unsigned short b;
} Ctrl;

extern Ctrl D_5819F8;
extern void F_1FC0(void);
extern void F_2610(float, float, float);
extern void F_25E8(float, float, float);
extern void F_81F4(int);
extern void F_8238(int);
extern void F_6B3C(int);
extern void F_201C(void);

void F_67088(void)
{
    Vec v[4] = {
        { 1075.6f, 69.8f, 3976.4f, 0, 5032 },
        { 951.6f, 62.5f, 3951.2f, 16384, 5032 },
        { 759.9f, 62.5f, 4017.2f, 32768, 5032 },
        { 819.3f, 69.8f, 4189.5f, 49152, 5032 }
    };
    unsigned char i;

    for (i = 0; i <= 3; i++) {
        F_1FC0();
        F_2610(v[i].x, v[i].y, v[i].z);
        F_25E8(100.0f, 100.0f, 100.0f);
        F_81F4(v[i].a + D_5819F8.b * 0x80);
        F_8238(0x2000);
        F_6B3C(v[i].b);
        F_201C();
    }
}
