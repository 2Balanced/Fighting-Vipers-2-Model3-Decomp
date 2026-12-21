/* FUNC 0x60DB8 0xD4 */
#include "book.h"

extern unsigned char adv_page;
extern Settings bookkeep_assignment;
extern int adv_page_time;

/* The next page of the attract mode, and how long it stays: ranking, survival mode, super K.O. */
void adv_next_page(void)
{
    adv_page = (adv_page + 1) & 3;
    switch (adv_page) {
    case 0:
        if (bookkeep_assignment.survival)
            adv_page_time = 0x800;
        else if (bookkeep_assignment.super_ko)
            adv_page_time = 0x800;
        else
            adv_page_time = 0xA00;
        break;
    case 1:
        if (bookkeep_assignment.survival)
            adv_page_time = 0xDC0;
        else
            adv_page_time = 0xA00;
        break;
    case 2:
        if (bookkeep_assignment.super_ko)
            adv_page_time = 0x800;
        else if (bookkeep_assignment.survival)
            adv_page_time = 0x800;
        else
            adv_page_time = 0xA00;
        break;
    case 3:
        if (bookkeep_assignment.survival)
            adv_page_time = 0xDC0;
        else
            adv_page_time = 0xA00;
        break;
    }
}
