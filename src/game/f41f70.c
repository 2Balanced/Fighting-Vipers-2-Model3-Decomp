/* FUNC 0x41F70 0xF0 */
/* RODATA 0xA1540 */
typedef struct {
    short op;                      /* 0x0 */
    unsigned char b2;              /* 0x2 */
    char pad3;
    float f4;                      /* 0x4 */
    char pad8[0x20 - 0x8];
} Cmd;

typedef struct {
    char pad0[0xC];
    short sC;                      /* 0xC */
    char padE[0x1C - 0xE];
    float f1C;                     /* 0x1C */
    char pad20[0x24 - 0x20];
    float f24;                     /* 0x24 */
    char pad28[0x90 - 0x28];
    float f90;                     /* 0x90 */
    char pad94[0x1AB4 - 0x94];
    float f1AB4;                   /* 0x1AB4 */
    float f1AB8;                   /* 0x1AB8 */
    float f1ABC;                   /* 0x1ABC */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned int D_58FD4C, D_58FD50;
extern float D_58172C[2];
extern float sin_angle(short);
extern float cos_angle(short);
extern int store_three_floats(void);

/* Script command: when nothing pauses play and 0x90 is set, calls store_three_floats as the partner (g and g2 swapped)
   and aims the speeds at 0x1C/0x24 at the point store_three_floats left in D_58172C over the command's time at 4.
   The two switches are stand-ins. The original tested the command's byte at 2 in both places: the byte is
   loaded into ang's register and never read, the angle's sine and cosine are computed for nothing, and the
   first test ends its block. What the cases held can't be read from the code any more: the first one's
   results were never used, and in the second all cases made the same call. */
void F_41F70(int a, int b, Cmd **pp)
{
    Cmd *p = *pp;
    Player *t;
    short ang;
    float s, c, x, z;

    if (!(D_58FD4C & 0xC0000) && !(D_58FD50 & 0x18000)) {
        ang = g->sC;
        s = sin_angle(ang);
        c = cos_angle(ang);
        ang = p->b2;
        switch (ang) {
        case 0:
            x = s;
            z = c;
            break;
        case 1:
            x = c;
            z = s;
            break;
        }
        if (g->f90 != 0.0f) {
            t = g;
            g = g2;
            g2 = t;
            switch (ang) {
            case 0:
                ang = store_three_floats();
                break;
            case 1:
                ang = store_three_floats();
                break;
            default:
                ang = store_three_floats();
                break;
            }
            g2 = g;
            g = t;
            g->sC = ang;
            x = (D_58172C[0] - g2->f1AB4) / p->f4;
            z = (D_58172C[1] - g2->f1ABC) / p->f4;
            g->f1C = x;
            g->f24 = z;
        }
    }
    p++;
    *pp = p;
}
