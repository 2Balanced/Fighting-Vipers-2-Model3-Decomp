/* FUNC 0x64680 0x14 */
typedef struct {
    char pad[0x91];
    unsigned char a;   /* 0x91 */
    char pad2;         /* 0x92 */
    unsigned char b;   /* 0x93 */
} Obj;

register Obj *cur asm("r12");

void F_64680(unsigned char a, signed char b)
{
    cur->a = a;
    cur->b = b - 1;
}
