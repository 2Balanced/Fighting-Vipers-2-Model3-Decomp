/* FUNC 0x50DA4 0x18 */
typedef struct {
    char pad[0xE2];
    unsigned char b;    /* 0xE2 */
} T;

extern T *D_7515C;
extern unsigned char D_580CB9;

void F_50DA4(void)
{
    D_7515C->b = D_580CB9;
}
