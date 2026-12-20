/* RODATA 0xB4100 */
/* The course against the computer

   course_choose_match takes the next match from here: the stage and the opponent. The second
   way is for a player who has won the last match with more than half of the life ahead of the
   opponent, or with a super K.O. BM waits at the end, and KUHN is hidden just before. */

/* By the number of the match: the stage and the opponent, first the usual way, then the other one.
   The last two pairs are never taken. */
const unsigned char D_B4100[][4][2] = {
    {{9, 10}, {0, 9}, {0, 9}, {0, 9}},
    {{1, 11}, {0, 9}, {0, 9}, {0, 9}},
    {{7}, {11, 6}, {0, 9}, {0, 9}},
    {{2, 2}, {10, 7}, {0, 9}, {0, 9}},
    {{6, 1}, {0, 9}, {0, 9}, {0, 9}},
    {{12, 3}, {5, 4}, {0, 9}, {0, 9}},
    {{8, 5}, {3, 8}, {0, 9}, {0, 9}},
    {{0, 9}, {3, 12}, {0, 9}, {0, 9}},
    {{4, 9}, {0, 9}, {0, 9}, {0, 9}},
    {{0, 9}, {0, 9}, {0, 9}, {0, 9}},
};
