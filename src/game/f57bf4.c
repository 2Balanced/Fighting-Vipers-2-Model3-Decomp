/* FUNC 0x57BF4 0x84 */
/* RODATA 0xB0EBC */
typedef struct {
    char pad[0x2A];
    short count;              /* 0x2A */
    char pad2[0x3C - 0x2C];
    float *src;               /* 0x3C */
    float *dst;               /* 0x40 */
} Data;

typedef struct {
    char pad[0x8];
    signed char idx;          /* 0x8 */
} Info;

extern float D_421C48[];
extern float D_429C48[];

void F_57BF4(Info *info, Data *data)
{
    float *a, *b, *s, *d;
    int val = info->idx;
    int i;

    a = D_421C48 + val * 4096;
    b = D_429C48 + val * 4096;
    s = data->src;
    d = data->dst;
    for (i = 0; i < data->count * 3; i++) {
        *a++ = 0;
        *b++ = 0;
        *d++ = *s++;
    }
}
