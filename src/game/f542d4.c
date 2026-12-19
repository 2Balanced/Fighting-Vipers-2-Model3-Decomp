/* FUNC 0x542D4 0xC0 */
/* RODATA 0xA2588 */
typedef struct {
    char pad[4];
    float x;                       /* 0x4 */
    float y;                       /* 0x8 */
    float z;                       /* 0xC */
} Vec;

extern float *D_580CF4;

void F_542D4(int n, Vec *v)
{
    float x, y, z;

    z = 0.0f;
    y = 0.0f;
    x = 0.0f;
    switch (n) {
    case 0:
        break;
    case 1:
        z = *D_580CF4++;
        break;
    case 2:
        y = *D_580CF4++;
        z = *D_580CF4++;
        x = y;
        break;
    case 3:
        x = *D_580CF4++;
        y = *D_580CF4++;
        z = *D_580CF4++;
        break;
    }
    v->x = x;
    v->y = y;
    v->z = z;
}
