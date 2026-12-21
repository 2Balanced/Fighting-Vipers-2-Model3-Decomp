/* FUNC 0x653BC 0xF4 */
extern unsigned char D_2797A8, main_mode, sub_mode, round_no;
extern unsigned char *D_7515C;

/* Whether all walls are drawn, also those between camera and fighters: outside the fight and in
   some shots. */
void arena_show_all_walls(void)
{
    int mode = main_mode;

    D_2797A8 = 1;
    switch (mode) {
    case 6: case 7: case 8: case 9: case 10: case 11:
    case 20: case 21:
        break;
    default:
        return;
    }
    D_2797A8 = 0;
    if (mode != 7)
        return;
    switch (sub_mode) {
    case 4: case 5: case 16:
        D_2797A8 = 1;
        break;
    case 6: case 7: case 8:
        if (round_no == 1 && D_7515C[0xE2] == 3)
            D_2797A8 = 1;
        break;
    }
}
