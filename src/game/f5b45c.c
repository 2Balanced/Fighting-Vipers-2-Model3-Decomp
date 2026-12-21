/* FUNC 0x5B45C 0x288 */
#include "book.h"

extern Bookkeeping D_11F024;
extern unsigned char who_plays, chute_type, D_27963C;
extern signed char credit_to_start, coin_setting_no;
extern const signed char D_B30D4[];
extern unsigned char slide_lines(unsigned short a, unsigned short b);

/* The line at the top against the computer: on the free side the credits or PRESS START BUTTON. */
void draw_join_line(void)
{
    unsigned short v[2] = { 0x97, 0x97 };
    int i = 0;
    unsigned short last[2] = { 0x97, 0x94 };
    unsigned char n[2] = { D_11F024.left[0], D_11F024.left[1] };
    unsigned short first[3] = { 0x95, 0x93, 0x9A };
    unsigned short more[2] = { 0x96, 0x93 };
    unsigned short all[2] = { 0x97, 0x93 };
    int k;
    int c;                         /* also set below without being read: keeps the branches */

    if (who_plays == 1) {
        v[0] = 0;
        i = 1;
    } else {
        v[1] = 0;
    }
    if (chute_type == 0) {
        k = 0;
        if (n[0] == 0) {
            k = 1;
        } else if (n[0] < credit_to_start) {
            k = 2;
            c = 2;
        } else {
            k = 3;
        }
        if (coin_setting_no == 0x1B)
            k = 0;
    } else {
        k = 0;
        if (n[i] == 0) {
            k = 1;
        } else if (n[i] < credit_to_start) {
            k = 2;
            c = 2;
        } else {
            k = 3;
        }
        if (D_B30D4[coin_setting_no] == 0x1B)
            k = 0;
    }
    switch (k) {
    case 0:
        v[i] = last[D_27963C];
        break;
    case 1:
        v[i] = first[D_27963C];
        break;
    case 2:
        v[i] = more[D_27963C];
        break;
    case 3:
        v[i] = all[D_27963C];
        break;
    }
    c = slide_lines(v[0], v[1]);
    if (c == 1)
        D_27963C++;
    if (k == 1) {
        if (D_27963C > 2)
            D_27963C = 0;
    } else {
        if (D_27963C > 1)
            D_27963C = 0;
    }
}
