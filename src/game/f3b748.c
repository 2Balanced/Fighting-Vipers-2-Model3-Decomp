/* FUNC 0x3B748 0x114 */
/* DATA 0x274680 */
extern short D_274670, D_274674, D_274678, D_27467C;
extern unsigned short D_274672, D_274676, D_27467A, D_27467E;
extern int D_274660, D_274664, D_274668, D_27466C;

unsigned char D_274680 = 1;
unsigned char D_274681 = 1;
unsigned char D_274682 = 1;
unsigned char D_274683 = 1;
unsigned char D_274684 = 0;
unsigned char D_274685 = 0;
unsigned char D_274686 = 0;
unsigned char D_274687 = 0;

/* Packs the scroll and the switches of the four layers into the words for their registers. */
void tilemap_pack_scroll(void)
{
    D_274660 = (D_274670 << 16) | (D_274672 & 0x1FF) | (D_274680 << 31) | (D_274684 << 15);
    D_274664 = (D_274674 << 16) | (D_274676 & 0x1FF) | (D_274681 << 31) | (D_274685 << 15);
    D_274668 = (D_274678 << 16) | (D_27467A & 0x1FF) | (D_274682 << 31) | (D_274686 << 15);
    D_27466C = (D_27467C << 16) | (D_27467E & 0x1FF) | (D_274683 << 31) | (D_274687 << 15);
}
