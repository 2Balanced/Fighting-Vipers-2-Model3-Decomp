/* FUNC 0x503B0 0x24 */
/* DATA 0x274A68 */
typedef struct { char pad[12]; } Ent;

extern Ent D_274ED8[];

unsigned int D_274A68 = 0;
Ent *D_274A6C = D_274ED8;

void F_503B0(void)
{
    D_274A6C = D_274ED8 + D_274A68;
}
