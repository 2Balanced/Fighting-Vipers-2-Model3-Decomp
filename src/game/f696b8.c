/* FUNC 0x696B8 0x5C */
extern void F_6A31C(void);
extern void F_6A360(void);
extern void F_6A7CC(void);
extern unsigned char D_58FD9B;

void F_696B8(void)
{
    switch (D_58FD9B) {
    case 0: F_6A31C(); break;
    case 1: F_6A360(); break;
    case 2: F_6A7CC(); break;
    }
}
