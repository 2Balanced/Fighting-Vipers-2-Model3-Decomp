/* FUNC 0x683B0 0xAC */
#include "player.h"

register Player *g asm("r14");

extern void armor_throw_pieces(void);
extern void sound_play_game(int);
extern void armor_piece_meet_fighters(ArmorPiece *);
extern void armor_piece_move(ArmorPiece *);
extern void armor_piece_turn(ArmorPiece *);
extern void armor_piece_matrix(ArmorPiece *, signed char);

/* One frame of the pieces that fly or lie around. */
void armor_pieces_step(void)
{
    signed char count;
    signed char i;
    ArmorPiece *p;

    count = 0;
    if (g->armor_flag & 0x30) {
        armor_throw_pieces();
        sound_play_game(0xA02E01);
    }
    p = &g->pieces[0];
    i = 23;
    do {
        if (p->flag & 1) {
            armor_piece_meet_fighters(p);
            armor_piece_move(p);
            armor_piece_turn(p);
            armor_piece_matrix(p, count);
            count++;
        }
        p++;
    } while (i-- != 0U);
}
