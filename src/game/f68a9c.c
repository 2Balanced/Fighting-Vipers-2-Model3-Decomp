/* FUNC 0x68A9C 0x15C */
/* RODATA 0xB21E8 */
typedef struct {
    char pad0[0x30];
    float f30;                     /* 0x30 */
    char pad34[4];
    float f38;                     /* 0x38 */
    char pad3C[0x48 - 0x3C];
    float f48;                     /* 0x48 */
    float f4C;                     /* 0x4C */
} Obj;

typedef struct {
    float r[9];
    float x, y, z;
} Ent;                             /* 0x30 */

typedef struct {
    char pad0[0x6338];
    Ent e[24];                     /* 0x6338 */
} G;

extern int atan2_angle(float, float);
extern float cos_angle(int), sin_angle(int);

void F_68A9C(Obj *p, G *q)
{
    float x = p->f30;
    float y;
    float z = p->f38;
    float r = p->f4C;
    float rr = r * r;
    Ent *e = q->e;
    signed char n = 24;
    float dx, dz;
    short a;

    y = p->f48 + r;
    while ((unsigned int)n-- > 0) {
        if (e->y < y) {
            dx = x - e->x;
            dz = z - e->z;
            if (dx * dx + dz * dz < rr) {
                a = atan2_angle(dx, dz);
                dx = r * cos_angle(a);
                dz = r * sin_angle(a);
                dx *= 0.1;
                dz *= 0.1;
                x += dx;
                z += dz;
            }
        }
        e++;
    }
    p->f30 = x;
    p->f38 = z;
}
