/* FUNC 0x6DF30 0x1B8 */
extern unsigned char D_580D77, D_580D7C;
extern signed char D_580D82;
extern int D_580EA4;
extern void (*D_292570[])(int, int);
extern void (*D_292598[])(int, int);
extern int D_292584[], D_2925AC[];
extern void draw_coin_settings(void);

/* The page COIN ASSIGNMENTS: the cursor, and what the buttons change. */
void coin_settings_input(void)
{
    int r = 0;
    int n;
    int w;

    if (D_580D77 == 0) {
        n = 5;
        n--;
    } else {
        n = 5;
        n--;
    }
    w = D_580EA4;
    if (w & 0x202000) {
        if (--D_580D82 < 0)
            D_580D82 = n;
        if (D_580D82 == 3 && D_580D77 == 1 && D_580D7C == 1)
            D_580D82--;
    } else if (w & 0x80101008) {
        if (++D_580D82 > n)
            D_580D82 = 0;
        if (D_580D82 == 3 && D_580D77 == 1 && D_580D7C == 1)
            D_580D82++;
    } else if (w & 0x40424204) {
        r = 1;
    } else if (w & 0x818100) {
        r = -1;
    }
    if (r != 0) {
        if (D_580D77 == 0)
            D_292570[D_580D82](r, D_292584[D_580D82]);
        else
            D_292598[D_580D82](r, D_2925AC[D_580D82]);
    }
    draw_coin_settings();
}
