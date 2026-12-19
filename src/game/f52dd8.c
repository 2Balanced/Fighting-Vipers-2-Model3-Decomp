/* FUNC 0x52DD8 0x4C */
/* RODATA 0xA24D8 */
typedef struct {
    float m[3][4];
} Mat;

void F_52DD8(Mat *m)
{
    m->m[2][0] = 1.0f;
    m->m[1][0] = 1.0f;
    m->m[0][0] = 1.0f;
    m->m[2][3] = 0.0f;
    m->m[2][2] = 0.0f;
    m->m[2][1] = 0.0f;
    m->m[1][3] = 0.0f;
    m->m[1][2] = 0.0f;
    m->m[1][1] = 0.0f;
    m->m[0][3] = 0.0f;
    m->m[0][2] = 0.0f;
    m->m[0][1] = 0.0f;
}
