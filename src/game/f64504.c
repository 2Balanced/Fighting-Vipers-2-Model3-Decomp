/* FUNC 0x64504 0x44 */
typedef struct {
    char pad[0x60];
    int state;                       /* 0x60 */
    int count;                       /* 0x64 */
    short a;                         /* 0x68 */
    char pad6A[0x6C - 0x6A];
    short b;                         /* 0x6C */
    short c;                         /* 0x6E */
    char pad70[0x91 - 0x70];
    unsigned char d;                 /* 0x91 */
    unsigned char e;                 /* 0x92 */
    unsigned char f;                 /* 0x93 */
} Obj;

register Obj *cur asm("r12");

void F_64504(short a, int b)
{
    cur->state = 2;
    cur->d = 0;
    cur->e = 0;
    cur->f = 0;
    cur->a = a;
    cur->b = a;
    cur->count = b;
    cur->c = 0;
    if (b != 0)
        cur->state |= 0x10;
}
