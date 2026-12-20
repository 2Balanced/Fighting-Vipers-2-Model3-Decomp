/* FUNC 0x717FC 0xEC */
/* RODATA 0xB41A0 */
typedef struct {
    char pad0[0x94];
    float f94;                      /* 0x94 */
    char pad98[0x9C - 0x98];
    float f9C;                      /* 0x9C */
    char padA0[0x6E18 - 0xA0];
    short s6E18;                    /* 0x6E18 */
    short s6E1A;                    /* 0x6E1A */
} Globals;

register Globals *g asm("r14");

extern float fabsf(float);
extern float length2(float, float);
extern short atan2_angle(float, float);
extern short angle_between(float, float, float, float);
extern unsigned char D_58FD9F;
extern unsigned short D_5813F4, D_5813F6;

void F_717FC(void)
{
    switch (D_58FD9F) {
    case 3:
        g->s6E18 = atan2_angle(length2(g->f94, g->f9C), 3.0f);
        g->s6E1A = angle_between(g->f94, g->f9C, 0.0f, 0.0f);
        break;
    case 10:
    case 11:
        g->s6E18 = atan2_angle(length2(fabsf(g->f94), fabsf(g->f9C)), 5.0f);
        g->s6E1A = angle_between(0.0f, 0.0f, g->f94, g->f9C);
        break;
    default:
        g->s6E18 = D_5813F4;
        g->s6E1A = D_5813F6;
        break;
    }
}
