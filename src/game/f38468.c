/* FUNC 0x38468 0x44 */
extern void F_60420(void);
extern void F_60798(void);
extern unsigned int D_58FD50;
extern unsigned char D_58145F;

void F_38468(void)
{
    F_60420();
    if ((D_58FD50 & 0x40000000) && D_58145F == 0)
        F_60798();
}
