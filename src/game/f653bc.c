/* FUNC 0x653BC 0xF4 */
extern unsigned char all_walls_shown, main_mode, sub_mode, round_no;
extern unsigned char *camera_ptr;

/* Whether all walls are drawn, also those between camera and fighters: outside the fight and in
   some shots. */
void arena_show_all_walls(void)
{
    int mode = main_mode;

    all_walls_shown = 1;
    switch (mode) {
    case 6: case 7: case 8: case 9: case 10: case 11:
    case 20: case 21:
        break;
    default:
        return;
    }
    all_walls_shown = 0;
    if (mode != 7)
        return;
    switch (sub_mode) {
    case 4: case 5: case 16:
        all_walls_shown = 1;
        break;
    case 6: case 7: case 8:
        if (round_no == 1 && camera_ptr[0xE2] == 3)
            all_walls_shown = 1;
        break;
    }
}
