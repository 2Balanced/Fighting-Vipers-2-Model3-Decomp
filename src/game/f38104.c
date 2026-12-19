/* FUNC 0x38104 0x70 */
/* RODATA 0xA0F80 */
/* SYM memcpy 0x1E18 */
typedef void (*Fn)(void);
extern void F_38174(void);
extern void F_38184(void);
extern void F_382EC(void);
extern void F_3832C(void);
extern void F_38410(void);
extern void F_38468(void);
extern void F_384AC(void);
extern void F_38518(void);
extern void F_38738(void);
extern void F_38784(void);
extern void F_387C8(void);
extern void F_38804(void);
extern void F_38824(void);
extern void F_38838(void);
extern void F_3883C(void);
extern void F_38878(void);
extern void F_3887C(void);
extern void F_38880(void);
extern void F_38884(void);
extern void F_388DC(void);
extern void F_38900(void);
extern void F_38930(void);
extern void F_38934(void);
extern void F_38980(void);
extern unsigned int D_591D14, D_58FD5C;
extern unsigned char D_58FD98;

void F_38104(void)
{
    Fn tbl[24] = {
        F_38174, F_38184, F_382EC, F_3832C,
        F_38410, F_38468, F_384AC, F_38518,
        F_38738, F_38784, F_387C8, F_38804,
        F_38824, F_38838, F_3883C, F_38878,
        F_3887C, F_38880, F_38884, F_388DC,
        F_38900, F_38930, F_38934, F_38980
    };

    if (!(D_591D14 & 0x4000000) && !(D_58FD5C & 0x8000))
        tbl[D_58FD98]();
}
