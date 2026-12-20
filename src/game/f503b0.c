/* FUNC 0x503B0 0x24 */
/* DATA 0x274A68 */

extern int D_274ED8[][3];

unsigned int D_274A68 = 0;
int (*D_274A6C)[3] = D_274ED8;

/* The window MIRROR_INFO2 shows a pair of bones that exchange their angles. */
void mirror_info2_step(void)
{
    D_274A6C = D_274ED8 + D_274A68;
}
