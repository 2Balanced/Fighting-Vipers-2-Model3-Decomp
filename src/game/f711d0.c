/* FUNC 0x711D0 0x48 */
extern unsigned char F_7111C(void);
extern void F_71218(void *, int);
extern unsigned char D_58FD9F;
extern void *D_7511C, *D_75120;

void F_711D0(void)
{
    D_58FD9F = F_7111C();
    F_71218(D_7511C, 0);
    F_71218(D_75120, 1);
}
