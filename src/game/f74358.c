/* FUNC 0x74358 0x58 */
typedef struct {
    float m[4][3];              /* rotation rows, then the translation row (0x24) */
} Mtx;

typedef struct {
    char pad[0x24];
    Mtx mtx;                    /* 0x24 */
} Obj;

extern Obj *D_274DB4;
extern Obj *D_580E20;
extern short D_5813F6, D_5813F4;
extern int atan2_angle(float, float);    /* asm; an angle from two coordinates */

/* Takes the object in D_274DB4 and points D_5813F6 from its position (the
   translation's -z and -x); D_5813F4 = 0x2000. The matrix is reached through a
   struct pointer: as a bare float[4][3] the offsets fold differently. */
void F_74358(void)
{
    Obj *v = D_274DB4;
    Mtx *m = &v->mtx;

    D_580E20 = v;
    D_5813F6 = atan2_angle(-m->m[3][2], -m->m[3][0]);
    D_5813F4 = 0x2000;
}
