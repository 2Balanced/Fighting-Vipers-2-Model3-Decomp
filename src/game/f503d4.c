/* FUNC 0x503D4 0x24 */
/* DATA 0x274A70 */
typedef struct { char pad[12]; } Ent;

extern Ent D_274F80[];

int D_274A70 = 0;
Ent *D_274A74 = D_274F80;

void F_503D4(void)
{
    D_274A74 = D_274F80 + D_274A70;
}
