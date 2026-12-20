/* FUNC 0x5038C 0x24 */
/* DATA 0x274A60 */
extern char D_274E18[];

int D_274A60 = 0;
void *D_274A64 = D_274E18;

/* The window MIRROR_INFO shows an entry of the bones in the middle. */
void mirror_info_step(void)
{
    D_274A64 = D_274E18 + D_274A60 * 16;
}
