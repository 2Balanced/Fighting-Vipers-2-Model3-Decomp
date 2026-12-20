/* FUNC 0x502FC 0x24 */
/* DATA 0x274A40 */
typedef struct { char pad[0xA4]; } Item;

extern Item D_334EBC[];

void *D_274A40 = D_334EBC;
int D_274A44 = 0;

void F_502FC(void)
{
    D_274A40 = D_334EBC + D_274A44;
}
