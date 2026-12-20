/* FUNC 0x38184 0x168 */
/* RODATA 0xA0FE0 */
extern unsigned char D_120557;
extern unsigned char D_30EDCC[];
extern void draw_text(char *, unsigned char *, int, int, int, int);

/* Main mode WARNING_DSP: the warning that the game is for Japan only. */
void game_disp_warning(void)
{
    if (D_120557 == 0) {
        draw_text("          W  A  R  N  I  N  G", D_30EDCC, 0xA, 0xA, 0, 0);
        draw_text("THIS GAME IS TO BE USED ONLY IN JAPAN.", D_30EDCC, 0xA, 0xE, 0, 0);
        draw_text("EXPORT,SALES,DISTRIBUTION AND/OR", D_30EDCC, 0xA, 0x11, 0, 0);
        draw_text("OPERATION OUTSIDE THIS AREA MAY", D_30EDCC, 0xA, 0x14, 0, 0);
        draw_text("CONSTITUTE A VIOLATION OF INTERNATIONAL", D_30EDCC, 0xA, 0x17, 0, 0);
        draw_text("LAWS ON COPYRIGHTS AND/OR INDUSTRIAL", D_30EDCC, 0xA, 0x1A, 0, 0);
        draw_text("PROPERTY RIGHTS AND SUBJECT THE", D_30EDCC, 0xA, 0x1D, 0, 0);
        draw_text("VIOLATING PARTY TO LEGAL PROCEEDINGS.", D_30EDCC, 0xA, 0x20, 0, 0);
        draw_text("SEGA ENTERPRISES,LTD.", D_30EDCC, 0xA, 0x23, 0, 0);
    }
}
