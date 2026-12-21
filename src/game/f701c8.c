/* FUNC 0x701C8 0x198 */
#include "book.h"
#include "player.h"

extern Player *player0_ptr, *player1_ptr;
extern Fights vs_diagram[];
extern unsigned char round_end, round_winner, super_ko_option;
extern void bookkeep_save_vs_diagram(void);

/* VS DIAGRAM: who fought whom, who won and how. */
void count_vs_result(void)
{
    unsigned char a = player0_ptr->chara;
    unsigned char b = player1_ptr->chara;
    int w, l;

    vs_diagram[a].fights[b]++;
    vs_diagram[b].fights[a]++;
    if (round_winner == 2) {
        vs_diagram[a].draws++;
        vs_diagram[b].draws++;
    } else {
        if (round_winner == 0) {
            w = a;
            l = b;
        } else {
            w = b;
            l = a;
        }
        vs_diagram[w].won[l]++;
        vs_diagram[l].lost[w]++;
        switch (round_end) {
        case 0:
            (vs_diagram + w)->wins_ko = vs_diagram[w].wins_ko + 1;
            break;
        case 2:
            vs_diagram[w].wins_time++;
            break;
        case 3:
            if (super_ko_option != 0)
                vs_diagram[w].wins_sko2++;
            else
                vs_diagram[w].wins_sko1++;
            break;
        default:
            (vs_diagram + w)->wins_ko = vs_diagram[w].wins_ko + 1;
            break;
        }
    }
    bookkeep_save_vs_diagram();
}
