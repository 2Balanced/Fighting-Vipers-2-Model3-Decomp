/* FUNC 0x67A2C 0x24 */
extern float D_581110, D_58110C;
extern unsigned int pmg_flags;

void F_67A2C(float a, float b)
{
    D_581110 = a;
    D_58110C = b;
    pmg_flags |= 0x1000000;
}
