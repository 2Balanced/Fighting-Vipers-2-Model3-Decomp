/* FUNC 0x52ED0 0x58 */
typedef float Mtx[4][3];

extern void F_52DD8(Mtx);       /* identity */
extern void mtx_mul(Mtx);        /* multiply into the current matrix (asm) */

/* Rotation about Z by the angle with sine s and cosine c. */
void F_52ED0(float s, float c)
{
    Mtx m;

    F_52DD8(m);
    m[0][0] = m[1][1] = c;
    m[0][1] = s;
    m[1][0] = -s;
    mtx_mul(m);
}
