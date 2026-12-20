/* FUNC 0x52DD8 0x4C */
/* RODATA 0xA24D8 */

/* Makes m the identity. */
void mtx_set_identity(float *m)
{
    m[8] = 1.0f;
    m[4] = 1.0f;
    m[0] = 1.0f;
    m[11] = 0.0f;
    m[10] = 0.0f;
    m[9] = 0.0f;
    m[7] = 0.0f;
    m[6] = 0.0f;
    m[5] = 0.0f;
    m[3] = 0.0f;
    m[2] = 0.0f;
    m[1] = 0.0f;
}
