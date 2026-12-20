/* FUNC 0x52E24 0x58 */
typedef float Mtx[4][3];

extern void F_52DD8(Mtx);       /* identity */
extern void mtx_mul(Mtx);        /* multiply into the current matrix (asm) */

/* Rotation about X by the angle with sine s and cosine c. */
void F_52E24(float s, float c)
{
    Mtx m;

    F_52DD8(m);
    m[1][1] = m[2][2] = c;
    m[1][2] = s;
    m[2][1] = -s;
    mtx_mul(m);
}
