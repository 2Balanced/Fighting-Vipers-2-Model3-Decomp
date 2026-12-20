/* FUNC 0x567AC 0x68 */
extern int D_580D44;
extern void crom_bank(int);
extern void F_56814(int);

/* Between crom_bank(1) and crom_bank(3), with D_580D44 = 0x10000: hands each value of
   the list to F_56814 until a negative one ends it. The loaded value is the
   call's argument (it is loaded into r3), which is why the pointer steps
   apart from the load instead of with lhau. F_567AC and F_56CCC differ only
   in D_580D44. */
void F_567AC(short *p)
{
    short v;

    crom_bank(1);
    D_580D44 = 0x10000;
    while ((v = *p++) >= 0)
        F_56814(v);
    crom_bank(3);
}
