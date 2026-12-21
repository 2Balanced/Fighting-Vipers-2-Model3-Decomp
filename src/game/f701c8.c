/* FUNC 0x701C8 0x198 */
#include "book.h"
#include "player.h"

extern Player *D_7511C, *D_75120;
extern Fights D_11F7E0[];
extern unsigned char round_end, round_winner, D_120554;
extern void bookkeep_save_vs_diagram(void);

/* VS DIAGRAM: who fought whom, who won and how. */
void count_vs_result(void)
{
    unsigned char a = D_7511C->chara;
    unsigned char b = D_75120->chara;
    int w, l;

    D_11F7E0[a].fights[b]++;
    D_11F7E0[b].fights[a]++;
    if (round_winner == 2) {
        D_11F7E0[a].draws++;
        D_11F7E0[b].draws++;
    } else {
        if (round_winner == 0) {
            w = a;
            l = b;
        } else {
            w = b;
            l = a;
        }
        D_11F7E0[w].won[l]++;
        D_11F7E0[l].lost[w]++;
        switch (round_end) {
        case 0:
            (D_11F7E0 + w)->wins_ko = D_11F7E0[w].wins_ko + 1;
            break;
        case 2:
            D_11F7E0[w].wins_time++;
            break;
        case 3:
            if (D_120554 != 0)
                D_11F7E0[w].wins_sko2++;
            else
                D_11F7E0[w].wins_sko1++;
            break;
        default:
            (D_11F7E0 + w)->wins_ko = D_11F7E0[w].wins_ko + 1;
            break;
        }
    }
    bookkeep_save_vs_diagram();
}
