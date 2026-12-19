/* FUNC 0x6BFA4 0x60 */
/* RODATA 0xB2634 */
extern float F_6C004(float);

float F_6BFA4(float *p, int sel, float x)
{
    float r = 0.0f;

    switch (sel) {
    case 3:
        p -= 4;
    case 1:
        r = p[3];
        break;
    case 2:
        r = F_6C004(x);
        break;
    }
    return r;
}
