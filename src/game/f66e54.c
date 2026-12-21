/* FUNC 0x66E54 0xB0 */
extern int knocked_pieces;
extern int arena_view_bits;
extern unsigned char all_walls_shown;
extern void pmg_draw_model(int);

/* Three walls of the building around the ring of the stage STORE, until they are knocked down. */
void store_draw_pieces(void)
{
    int flags = knocked_pieces;

    if ((all_walls_shown | (arena_view_bits & 0x40000000)) != 0 && !(flags & 2))
        pmg_draw_model(0x5f8);
    if ((all_walls_shown | (arena_view_bits & 0x20000000)) != 0 && !(flags & 8))
        pmg_draw_model(0x5fa);
    if ((all_walls_shown | (arena_view_bits & 0x10000000)) != 0 && !(flags & 4))
        pmg_draw_model(0x5f9);
}
