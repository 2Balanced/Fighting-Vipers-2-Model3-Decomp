/* FUNC 0x5CF20 0xBC */
extern unsigned char round_end, round_winner, round_no;
extern unsigned char round_results[];

/* Notes who won the round, and whether by a super K.O., for draw_round_marks. */
void note_round_result(void)
{
    if (round_winner == 2)
        round_results[round_no] = 0xFF;
    else if (round_end == 3) {
        if (round_winner == 0)
            round_results[round_no] = 2;
        else
            round_results[round_no] = 4;
    } else if (round_winner == 0)
        round_results[round_no] = 1;
    else
        round_results[round_no] = 3;
}
