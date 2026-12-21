/* FUNC 0x5BA8C 0x64 */
extern unsigned char main_mode;
extern void *player0_ptr, *player1_ptr;
extern void load_fight_tiles(void);
extern void load_fighter_name_tiles(void *, void *);

/* Loads the tiles of the fight in its two main modes, 6 and 7. Called between two frames. A switch
   with the two cases is two compares (> 7, < 6); an && of the same tests folds into one range
   check. */
void send_fight_tiles(void)
{
    void *a = player0_ptr;
    void *b = player1_ptr;

    switch (main_mode) {
    case 6:
    case 7:
        load_fight_tiles();
        load_fighter_name_tiles(a, b);
        break;
    }
}
