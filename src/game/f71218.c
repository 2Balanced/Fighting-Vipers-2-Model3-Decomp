/* FUNC 0x71218 0x54 */
typedef struct {
    char pad[0xB8];
    unsigned char a;   /* 0xB8 */
    unsigned char b;   /* 0xB9 */
} Obj;

extern int F_70FA0(int);

void F_71218(Obj *o, unsigned char b)
{
    o->a = F_70FA0(0);
    o->b = b;
}
