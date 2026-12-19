/* FUNC 0x64D74 0x88 */
typedef struct {
    char pad[4];
    short v;
} Rec;

extern Rec D_B1A38[];
extern unsigned char D_58FD9F;
extern float D_580D58;

extern void F_1FC0(void);
extern void F_827C(float);
extern void F_82CC(float);
extern void F_6B3C(int);
extern void F_201C(void);

void F_64D74(void)
{
    if (D_B1A38[D_58FD9F].v >= 0) {
        F_1FC0();
        F_827C(D_580D58);
        F_82CC(D_580D58);
        F_6B3C(D_B1A38[D_58FD9F].v);
        F_201C();
    }
}
