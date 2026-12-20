/* FUNC 0x6CF74 0x14C */
extern unsigned char D_581465, D_2924FC, D_12054D, D_120557;
extern int D_591D14;
extern void change_match_count_1p(signed char), change_match_count_vs(signed char),
    change_round_time_1p(signed char), change_round_time_vs(signed char);
extern void change_difficulty(signed char), change_energy_1p(signed char), change_energy_vs(signed char),
    change_country(signed char);
extern void toggle_advertise_sound(void), toggle_survival_mode(void), country_code_step(void),
    toggle_vs_finish(void), toggle_super_ko(void), toggle_bike_logo(void);
extern void game_assignments_default(void), game_assignments_exit(void);

/* Changes the option under the cursor. */
void game_assignment_change(signed char dir)
{
    switch (D_581465) {
    case 0:
        change_match_count_1p(dir);
        break;
    case 1:
        change_match_count_vs(dir);
        break;
    case 2:
        change_round_time_1p(dir);
        break;
    case 3:
        change_round_time_vs(dir);
        break;
    case 4:
        change_difficulty(dir);
        break;
    case 5:
        change_energy_1p(dir);
        break;
    case 6:
        change_energy_vs(dir);
        break;
    case 7:
        toggle_advertise_sound();
        break;
    case 8:
        toggle_survival_mode();
        break;
    case 9:
        if (D_2924FC != 0 || (D_591D14 & 0x400000))
            change_country(dir);
        else
            country_code_step();
        break;
    case 10:
        toggle_vs_finish();
        break;
    case 11:
        if (D_12054D > 2)
            toggle_super_ko();
        break;
    case 12:
        if (D_120557 == 0)
            toggle_bike_logo();
        break;
    case 13:
        game_assignments_default();
        break;
    case 14:
        game_assignments_exit();
        break;
    }
}
