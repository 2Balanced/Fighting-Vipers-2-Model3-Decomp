/* FUNC 0x62FB8 0x20 */
typedef struct {
    char pad[0x54];
    int flags;        /* 0x54 */
    char pad2[4];
    int field5C;      /* 0x5C */
    char pad3[0x30];
    unsigned char b90; /* 0x90 */
} Obj;

register Obj *cur asm("r12");

void F_62FB8(void)
{
    cur->field5C = 0;
    cur->b90 = 0;
    cur->flags |= 2;
}
