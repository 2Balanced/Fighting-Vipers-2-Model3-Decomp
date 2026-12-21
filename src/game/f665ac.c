/* FUNC 0x665AC 0x160 */
/* RODATA 0xB1E8C */
/* DATA 0x27981C */
typedef struct {
    short standing;                     /* 0x0 */
    short lying;                        /* 0x2 */
    int bit;                            /* 0x4 */
} Piece;                                /* 0x8 */

extern int arena_view_bits, knocked_pieces, vblank_count;
extern unsigned char all_walls_shown;
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_turn_y(int), mtx_turn_z(int), pmg_draw_model(int);

/* 14 pieces around the ring of WESTERN, houses, fences, a trough, barrels and a wagon: the model of
   each while it stands, the one once it lies (-1: none), and its bit in knocked_pieces. */
Piece western_pieces[] = {
    {1976, 1972, 1},
    {1977, 1971, 2},
    {1979, 1975, 4},
    {1980, 1973, 8},
    {1983, 1968, 16},
    {1985, 1967, 32},
    {1992, 1970, 64},
    {1999, 1969, 128},
    {1926, 1965, 256},
    {1930, 1964, 512},
    {1929, -1, 1024},
    {1925, 1989, 2048},
    {1932, 1991, 8192},
    {1946, 1987, 32768},
};

/* The pieces around the ring of the stage WESTERN, standing or knocked down: houses, fences, barrels,
   a cut-out cowboy, and a big figure with a hat that sways slowly. */
void western_draw_pieces(void)
{
    int v = knocked_pieces;
    unsigned char i;
    short t;
    Piece *e;

    if (all_walls_shown | (arena_view_bits & 0x20000000)) {
        if (!(v & 0x10000))
            pmg_draw_model(0x8CA);
        mtx_push();
        mtx_identity();
        mtx_translate(-4.2f, 0.0f, 10.6f);
        mtx_turn_y(-0x160B);
        t = (vblank_count & 0x3FF) - 0x200;
        t = abs(t);
        mtx_turn_z((t - 0x100) << 3);
        if (!(v & 0x1000))
            pmg_draw_model(0x793);
        mtx_pop();
    }
    if (all_walls_shown | (arena_view_bits & 0x80000000))
    {
        if (v & 0x4000)
            pmg_draw_model(0x7C2);
        else
            pmg_draw_model(0x7A2);
    }
    for (i = 0, e = western_pieces; i < 14; i++, e++) {
        if (v & e->bit) {
            if (e->lying > 0)
                pmg_draw_model(e->lying);
        } else
            pmg_draw_model(e->standing);
    }
}
