/* FUNC 0x6A31C 0x44 */
#include "camera.h"

extern Camera *D_7515C;
extern unsigned char D_580B49, D_580B48, D_580B4C[], D_58FD9B;

/* Name entry, first state. */
void name_entry_init(void)
{
    D_7515C->cam_mode = 0x22;
    D_580B49 = 0;
    D_580B48 = 0;
    D_580B4C[D_580B48] = 0;
    D_58FD9B = 1;
}
