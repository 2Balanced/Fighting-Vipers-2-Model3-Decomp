/* FUNC 0x45CC4 0x3C */
typedef struct {
    char pad[0xABC];
    float a[32];    /* 0xABC */
    float b[32];    /* 0xB3C */
    float c[32];    /* 0xBBC */
} Mix;

void F_45CC4(Mix *m)
{
    float *a = m->a, *b = m->b, *c = m->c;
    int i;

    for (i = 0; i < 32; i++)
        *c++ = *b++ * *a++;
}
