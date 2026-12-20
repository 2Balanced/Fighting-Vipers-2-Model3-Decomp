/* FUNC 0x440A0 0x98 */
/* DATA 0x2748C8 */
typedef struct {
    int f0;                         /* 0x0 */
    void (*fn)();                   /* 0x4 */
    signed char type;               /* 0x8 */
    char pad9[3];
    short f_c;                      /* 0xC */
    char padE[2];
    float x;                        /* 0x10 */
    float y;                        /* 0x14 */
    float z;                        /* 0x18 */
    char pad1C[0xB8 - 0x1C];
    unsigned char b8;               /* 0xB8 */
    unsigned char b9;               /* 0xB9 */
    char padBA[0xC0 - 0xBA];
    int f_c0;                       /* 0xC0 */
    char padC4[0xCC - 0xC4];
    int f_cc;                       /* 0xCC */
    char padD0[0xD4 - 0xD0];
    int f_d4;                       /* 0xD4 */
    char padD8[0xE0 - 0xD8];
    int f_e0;                       /* 0xE0 */
    char padE4[0x604F - 0xE4];
    unsigned char f_604f;           /* 0x604F */
    unsigned char f_6050;           /* 0x6050 */
} Big;

extern unsigned char *D_7F9CC[];
extern void F_3F874();

extern Big *D_7511C[];
extern Big *D_75120[];

Big **D_2748C8[] = {D_7511C, D_75120};

void F_440A0(signed char type, float x, float y, float z, short f_c)
{
    Big *obj;
    unsigned char *p;

    obj = *D_2748C8[type];
    obj->fn = F_3F874;
    obj->f_c0 = 0;
    obj->f_d4 = 0;
    obj->f_cc = 0;
    obj->f_e0 = 0;
    obj->type = type;
    obj->x = x;
    obj->y = y;
    obj->z = z;
    obj->f_c = f_c;
    obj->f0 |= 1;
    p = D_7F9CC[obj->b8];
    obj->f_604f = p[obj->b9 * 2 + 0x67];
    obj->f_6050 = p[obj->b9 * 2 + 0x6b];
}
