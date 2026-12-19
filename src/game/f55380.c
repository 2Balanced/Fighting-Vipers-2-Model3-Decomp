/* FUNC 0x55380 0x88 */
/* RODATA 0xA25D8 */
extern float D_274FE4;

short F_55380(unsigned short a, unsigned short b)
{
    float k = D_274FE4;
    float x = (int)a, y = (int)b;

    return x * k + y * (1.0 - k);
}
