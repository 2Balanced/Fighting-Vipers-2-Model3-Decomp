/* FUNC 0x503D4 0x24 */
typedef struct { char pad[12]; } Ent;

extern int D_274A70;
extern Ent D_274F80[];
extern Ent *D_274A74;

void F_503D4(void)
{
    D_274A74 = D_274F80 + D_274A70;
}
