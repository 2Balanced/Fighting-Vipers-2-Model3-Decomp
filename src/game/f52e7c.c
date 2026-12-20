/* FUNC 0x52E7C 0x54 */
typedef float Mtx[4][3];

extern void F_52DD8(Mtx);       /* identity */
extern void mtx_mul(Mtx);        /* multiply into the current matrix (asm) */

/* Rotation about Y by the angle with sine s and cosine c. */
void F_52E7C(float s, float c)
{
    Mtx m;

    F_52DD8(m);
    m[0][0] = m[2][2] = c;
    m[0][2] = -s;
    m[2][0] = s;
    mtx_mul(m);
}
