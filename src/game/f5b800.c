/* FUNC 0x5B800 0x28C */
/* DATA 0x279657 */
#include "player.h"

extern Player *D_7511C, *D_75120;
extern unsigned char main_mode, sub_mode, adv_page, sko_state, D_279655;
extern int game_para_disp, D_274634;
extern void glow_super_ko_page_colors(void), load_demo_colors(void), load_adv_page_colors(void),
    load_adv_colors(void), load_select_colors(void), flicker_course_colors(void);
extern void load_fight_colors(void), load_fighter_name_colors(Player *, Player *), fight_status_reset(void),
    load_energy_bar_colors(void), load_super_ko_colors(void);
extern void load_after_super_ko_colors(void), glow_armor_colors(void), glow_super_ko_colors(void),
    load_lost_armor_colors(void), load_ending_colors_step(void), flicker_ending_colors(void);
extern void load_name_colors(void), glow_name_colors(void), load_continue_colors(void),
    load_over_colors(void), glow_rank_colors(void);

unsigned char D_279657 = 0;

/* Loads the colours the main mode needs, and the next step of those that glow. Called between two
   frames. */
void send_mode_colors(void)
{
    Player *a = D_7511C;
    Player *b = D_75120;

    switch (main_mode) {
    case 3:
        if (sub_mode == 0xA) {
            if (adv_page == 2)
                glow_super_ko_page_colors();
        } else if (sub_mode == 0xB) {
            load_demo_colors();
            D_274634 = 0;
        } else if (sub_mode == 9) {
            load_adv_page_colors();
            D_274634 = 0;
        } else {
            load_adv_colors();
            D_274634 = 0;
        }
        break;
    case 5:
        load_select_colors();
        D_274634 = 0;
        break;
    case 7:
        if (game_para_disp & 0x4000)
            flicker_course_colors();
        switch (sub_mode) {
        case 2:
            load_fight_colors();
            load_fighter_name_colors(a, b);
            D_274634 = 0;
            break;
        case 4:
            fight_status_reset();
            load_energy_bar_colors();
            break;
        case 14:
            switch (sko_state) {
            case 3:
                load_super_ko_colors();
                D_274634 = 0;
                break;
            case 6:
                load_after_super_ko_colors();
                D_274634 = 0;
                break;
            }
        case 9:
        case 10:
        case 11:
        case 12:
            glow_armor_colors();
            glow_super_ko_colors();
            load_lost_armor_colors();
            break;
        }
        break;
    case 12:
        load_ending_colors_step();
        break;
    case 13:
        flicker_ending_colors();
        break;
    case 15:
        if (D_279657 == 0) {
            load_name_colors();
            D_279657 = 1;
        } else {
            glow_name_colors();
        }
        break;
    case 9:
        if (D_279655 == 0) {
            load_continue_colors();
            D_279655 = 1;
        } else {
            glow_rank_colors();
        }
        break;
    case 23:
        load_over_colors();
        D_274634 = 0;
        break;
    case 19:
        if (D_279655 == 0) {
            load_over_colors();
            D_279655 = 1;
        } else {
            glow_rank_colors();
        }
        break;
    }
}
