/* FUNC 0x50344 0x24 */
typedef struct { char pad[0xA4]; } Rec;
extern int D_274A54;
extern Rec D_329D18[];
extern Rec *D_274A50;

void F_50344(void)
{
    D_274A50 = D_329D18 + D_274A54;
}
