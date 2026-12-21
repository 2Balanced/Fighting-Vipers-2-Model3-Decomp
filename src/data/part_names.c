/* RODATA 0xA2390 */
/* DATA 0x274D14 */
#include "player.h"

/* Names of the 32 parts of a fighter

   These are the parts that are drawn, each with a model of its own; the skeleton has more bones
   than that. After the names player_works, the records of the two players. */

extern Player player0_work[];
extern Player player1_work[];

char *part_names[] = {
    "MUNE_1", "MUNE_2", "KAO", "KATA_R_1", "KATA_R_2", "UDE_R_1", "UDE_R_2", "TE_R",
    "KATA_L_1", "KATA_L_2", "UDE_L_1", "UDE_L_2", "TE_L", "KOSI", "MOMO_R_1", "MOMO_R_2",
    "MOMO_R_3", "HIZA_R_1", "HIZA_R_2", "ASI_R", "TOE_R", "MOMO_L_1", "MOMO_L_2", "MOMO_L_3",
    "HIZA_L_1", "HIZA_L_2", "ASI_L", "TOE_L", "BUKI_R", "BUKI2_R", "BUKI_L", "BUKI2_L",
};

Player *player_works[] = {player0_work, player1_work};
