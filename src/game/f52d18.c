/* FUNC 0x52D18 0x28 */
typedef struct {
    char pad[0x74];
    void *a;        /* 0x74  */
    char pad2[0xA0];
    void *b;        /* 0x118 */
    char pad3[0xA0];
    void *c;        /* 0x1BC */
    char pad4[0xA0];
    void *d;        /* 0x260 */
} Dst;

void F_52D18(char *s)
{
    Dst *d = *(Dst **)(s + 0x14);

    d->a = s + 0x24;
    d->b = s + 0x54;
    d->c = s + 0x84;
    d->d = s + 0xB4;
}
