/* FUNC 0x6B058 0x94 */
extern float sin_angle(unsigned short);
extern float cos_angle(unsigned short);
extern unsigned short D_580B78, D_580B7A;
extern float D_580B74;

typedef struct {
    char pad0[0xC];
    unsigned short c;              /* 0xC */
    char pad1[0x10 - 0xE];
    float d;                       /* 0x10 */
    char pad2[0x18 - 0x14];
    float e;                       /* 0x18 */
} Rec;

extern Rec *D_7515C;

void F_6B058(void)
{
    Rec *p;

    p = D_7515C;
    D_580B78 += D_580B7A;
    p->d = D_580B74 * sin_angle(D_580B78);
    p->e = D_580B74 * cos_angle(D_580B78);
    p->c = D_580B78;
}
