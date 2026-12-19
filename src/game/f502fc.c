/* FUNC 0x502FC 0x24 */
typedef struct { char pad[0xA4]; } Item;

extern int D_274A44;
extern int D_274A40;
extern Item D_334EBC[];

void F_502FC(void)
{
    D_274A40 = (int)(D_334EBC + D_274A44);
}
