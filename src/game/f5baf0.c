/* FUNC 0x5BAF0 0xBC */
/* DATA 0x279638 */
extern unsigned int D_58FD54;
extern void draw_picture(int, short, short, short);

unsigned char D_279638[2] = {0};

/* The stick that goes left and right: the player of side c is to shake it. */
void draw_shake_stick(unsigned char c)
{
    short b[2][2] = {{5, 9}, {0x35, 9}};
    unsigned short a[2] = {0x5f, 0x60};

    if ((D_58FD54 & 7) == 0)
        D_279638[c]++;
    draw_picture(a[D_279638[c] & 1], b[c][0], b[c][1], 0);
}
