/* FUNC 0x72D20 0x80 */
extern void copy_word_block(char *, char *, int);
extern char replay_frames[];
extern char ending_replays[];

/* Copies the recorded frames of a match to its place (a = 0) or back. */
void ending_copy_replay(signed char a, signed char b)
{
    if (!a) {
        copy_word_block(ending_replays + b * 0x1C200, replay_frames, 0x7080);
    } else {
        copy_word_block(replay_frames, ending_replays + b * 0x1C200, 0x7080);
    }
}
