/* FUNC 0x5326C 0xB4 */
/* register numbers: 32 + n = fn */
void F_5326C(float *v)
{
    register float m00 asm("52"), m01 asm("53"), m02 asm("54");
    register float m10 asm("55"), m11 asm("56"), m12 asm("57");
    register float m20 asm("58"), m21 asm("59"), m22 asm("60");
    register float tx asm("61"), ty asm("62"), tz asm("63");
    float x, y, z;

    x = v[0] - tx;
    y = v[1] - ty;
    z = v[2] - tz;
    v[0] = m00 * x + m01 * y + m02 * z;
    v[1] = m10 * x + m11 * y + m12 * z;
    v[2] = m20 * x + m21 * y + m22 * z;
}
