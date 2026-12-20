/* FUNC 0x32B68 0x7C */
typedef struct {
    int n;                  /* 0x0 */
    char pad[0x14C];
} Buf;                      /* 0x150 */

extern int D_580BEC;
extern char D_580C6C[];
extern void F_335A0();
extern void wait_vblank(void);

void F_32B68(void)
{
    Buf a;
    Buf b;
    Buf c;

    a.n = 0;
    c.n = 0xC;
    F_335A0(&b, &a, &c, D_580BEC + 0x20, 0, 0, 8, 5, D_580C6C);
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
}
