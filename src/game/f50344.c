/* FUNC 0x50344 0x24 */
/* DATA 0x274A50 */
typedef struct { char pad[0xA4]; } Rec;
extern Rec D_329D18[];

Rec *D_274A50 = D_329D18;
int D_274A54 = 0;

void F_50344(void)
{
    D_274A50 = D_329D18 + D_274A54;
}
