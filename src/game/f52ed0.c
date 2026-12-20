/* FUNC 0x52ED0 0x58 */
typedef float Mtx[4][3];

extern void mtx_set_identity(Mtx);
extern void mtx_mul(Mtx);           /* multiply into the current matrix (asm) */

/* Rotation about Z by the angle with sine s and cosine c. */
void mtx_turn_z_sc(float s, float c)
{
    Mtx m;

    mtx_set_identity(m);
    m[0][0] = m[1][1] = c;
    m[0][1] = s;
    m[1][0] = -s;
    mtx_mul(m);
}
