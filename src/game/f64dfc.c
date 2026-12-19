/* FUNC 0x64DFC 0xDC */
typedef struct {
    char pad[2];
    short v;
    char pad2[2];
} Rec;

extern Rec D_B1A38[];
extern int D_B1C34[];
extern unsigned char D_58FD9F;
extern float D_580D58;
extern int D_581738;

extern void F_1FC0(void);
extern void F_827C(float);
extern void F_82CC(float);
extern void F_6B3C(int);
extern void F_81F4(int);
extern void F_201C(void);

void F_64DFC(void)
{
    unsigned char i = 0;

    if (D_B1A38[D_58FD9F].v >= 0) {
        F_1FC0();
        F_827C(D_580D58);
        F_82CC(D_580D58);
        for (; i <= 3; i++) {
            if (D_581738 & D_B1C34[i])
                F_6B3C(D_B1A38[D_58FD9F].v);
            F_81F4(0x4000);
        }
        F_201C();
    }
}
