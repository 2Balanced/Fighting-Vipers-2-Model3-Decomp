/* FUNC 0x6A31C 0x44 */
#include "camera.h"

extern Camera *D_7515C;
extern unsigned char name_letter_step, name_letter_no, name_letters[], sub_mode_request;

/* Name entry, first state. */
void name_entry_init(void)
{
    D_7515C->cam_mode = 0x22;
    name_letter_step = 0;
    name_letter_no = 0;
    name_letters[name_letter_no] = 0;
    sub_mode_request = 1;
}
