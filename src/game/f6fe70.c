/* FUNC 0x6FE70 0x7C */
extern unsigned char D_58145B;
extern void F_70054(int);
extern void F_70080(int);

void F_6FE70(void)
{
    switch (D_58145B) {
    case 0:
        F_70054(0);
        F_70054(1);
        break;
    case 1:
        F_70054(1);
        F_70080(0);
        break;
    case 2:
        F_70054(0);
        F_70080(1);
        break;
    }
}
