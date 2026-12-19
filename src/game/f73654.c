/* FUNC 0x73654 0x90 */
/* RODATA 0xB4288 */
typedef struct {
    int field0;              /* 0x0 */
    char pad1[0x1A];         /* 0x4 to 0x1E */
    unsigned short field1E;  /* 0x1E */
    char pad2[0x4];          /* 0x20 to 0x24 */
    unsigned short field24;  /* 0x24 */
} Type1;

typedef struct {
    char pad0[0x58];         /* 0x0 to 0x58 */
    float field58;           /* 0x58 */
    unsigned short field5C;  /* 0x5C */
    unsigned short field5E;  /* 0x5E */
    char pad1[0x19C8];       /* 0x60 to 0x1A28 */
    unsigned short field1A28; /* 0x1A28 */
    char pad2[0x4582];       /* 0x1A2A to 0x5FAC */
    int field5FAC;           /* 0x5FAC */
} Type2;

extern void F_431F4(unsigned short);
extern void F_53384(unsigned short);
extern void F_53A8C(void);
extern void F_41444(void);
extern void F_53484(void);

void F_73654(Type1 *a, Type2 *b)
{
    if (a->field0 == -1)
        return;
    b->field5C = a->field24;
    b->field1A28 = a->field1E;
    b->field5E = 1;
    b->field58 = 1.0f;
    F_431F4(a->field24);
    F_53384(a->field24);
    if (b->field5FAC & 0x20)
        F_53A8C();
    F_41444();
    F_53484();
}
