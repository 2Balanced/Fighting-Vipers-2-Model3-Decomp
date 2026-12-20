/* FUNC 0x74994 0x1EC */
/* DATA 0x293A9D */
extern unsigned char D_293A9C;
extern int D_581438;
extern unsigned char D_58145B, D_581453, D_581457;
extern int billboard_reset(void);
extern void billboard_write(int);
extern void billboard_show_wins(int, int);
extern void billboard_clear_wins(int), billboard_lamp_fast(int), billboard_lamp_off(int);

unsigned char D_293A9D = 0;

/* Does what the game asked of the billboard. */
void billboard_step(void)
{
    if (D_293A9C == 0)
        return;
    switch (D_293A9C) {
    case 1:
        billboard_reset();
        break;
    case 2:
        if (D_581438 == 0) {
            billboard_write(0xA2);
            billboard_write(0xAA);
        } else if (D_58145B == 1) {
            billboard_show_wins(0, D_581438);
            billboard_write(0xAA);
        } else {
            billboard_show_wins(1, D_581438);
            billboard_write(0xA2);
        }
        break;
    case 3:
        if (D_581453 == 0)
            billboard_write(0x91);
        else if (D_581453 == 1)
            billboard_write(0x99);
        break;
    case 4:
        billboard_clear_wins(2);
        if (D_293A9D == 0) {
            billboard_write(0xF2);
            billboard_write(0xF9);
        } else {
            billboard_write(0xF0);
            billboard_write(0xFA);
        }
        D_293A9D = D_293A9D == 0;
        break;
    case 5:
        billboard_lamp_fast(2);
        break;
    case 6:
        billboard_clear_wins(2);
        break;
    case 7:
        billboard_lamp_off(2);
        break;
    case 8:
        billboard_lamp_off(2);
        if (D_581457 == 0)
            billboard_write(0x91);
        else if (D_581457 == 1)
            billboard_write(0x99);
        if (D_581438 == 0) {
            billboard_write(0xA2);
            billboard_write(0xAA);
        } else if (D_58145B == 1) {
            billboard_show_wins(0, D_581438);
            billboard_write(0xAA);
        } else {
            billboard_show_wins(1, D_581438);
            billboard_write(0xA2);
        }
        break;
    }
    D_293A9C = 0;
}
