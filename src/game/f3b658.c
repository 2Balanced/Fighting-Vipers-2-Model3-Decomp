/* FUNC 0x3B658 0x5C */
extern void F_3B498(void);
extern void F_3B4CC(void);
extern void F_2033C(char *, int, int);
extern void F_3B500(void);
extern void F_3B568(void);
extern char D_F10F8000[];
extern char D_F10FC000[];

void F_3B658(void)
{
    F_3B498();
    F_3B4CC();
    F_2033C(&D_F10F8000, 0x800, 0x200020);
    F_2033C(&D_F10FC000, 0x800, 0x200020);
    F_3B500();
    F_3B568();
}
