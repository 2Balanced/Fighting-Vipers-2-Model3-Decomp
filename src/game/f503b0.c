/* FUNC 0x503B0 0x24 */
typedef struct { char pad[12]; } Ent;

extern Ent D_274ED8[];
extern Ent *D_274A6C;
extern unsigned int D_274A68;

void F_503B0(void)
{
    D_274A6C = D_274ED8 + D_274A68;
}
