/* FUNC 0x6D864 0xF8 */
/* RODATA 0xB2D28 */
typedef struct {
    signed char x;        /* 0x0 */
    signed char y;        /* 0x1 */
    char pad[2];
    unsigned int mask;    /* 0x4 */
} Item;

extern Item D_B2BFC[];
extern unsigned int D_580EB0;
extern unsigned char D_58FD9B;
extern void draw_text(char *, short *, int, int, int, int);
extern short D_30EDCC[];

void F_6D864(void)
{
    unsigned char i;

    for (i = 0; i <= 19; i++) {
        draw_text((D_580EB0 & D_B2BFC[i].mask) ? "ON " : "OFF", D_30EDCC, D_B2BFC[i].x, D_B2BFC[i].y, 0, 0);
    }
    if ((D_580EB0 & 0x40000008) && (D_580EB0 & 0x80000004))
        D_58FD9B = 0;
}
