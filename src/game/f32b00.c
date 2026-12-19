/* FUNC 0x32B00 0x68 */
typedef struct {
    int n;                  /* 0x0 */
    char pad[0x14C];
} Buf;                      /* 0x150 */

extern int D_580BEC;
extern char D_580C6C[];
extern void F_335A0();

void F_32B00(void)
{
    Buf a;
    Buf b;
    Buf c;

    a.n = 4;
    c.n = 0xC;
    F_335A0(&b, &a, &c, D_580BEC + 0x20, 0, 0, 8, 5, D_580C6C);
}
