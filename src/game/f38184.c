/* FUNC 0x38184 0x168 */
/* RODATA 0xA0FE0 */
extern unsigned char D_120557;
extern unsigned char text_layer[];
extern void draw_text(char *, unsigned char *, int, int, int, int);

/* Main mode WARNING_DSP: the warning that the game is for Japan only. */
void game_disp_warning(void)
{
    if (D_120557 == 0) {
        draw_text("          W  A  R  N  I  N  G", text_layer, 0xA, 0xA, 0, 0);
        draw_text("THIS GAME IS TO BE USED ONLY IN JAPAN.", text_layer, 0xA, 0xE, 0, 0);
        draw_text("EXPORT,SALES,DISTRIBUTION AND/OR", text_layer, 0xA, 0x11, 0, 0);
        draw_text("OPERATION OUTSIDE THIS AREA MAY", text_layer, 0xA, 0x14, 0, 0);
        draw_text("CONSTITUTE A VIOLATION OF INTERNATIONAL", text_layer, 0xA, 0x17, 0, 0);
        draw_text("LAWS ON COPYRIGHTS AND/OR INDUSTRIAL", text_layer, 0xA, 0x1A, 0, 0);
        draw_text("PROPERTY RIGHTS AND SUBJECT THE", text_layer, 0xA, 0x1D, 0, 0);
        draw_text("VIOLATING PARTY TO LEGAL PROCEEDINGS.", text_layer, 0xA, 0x20, 0, 0);
        draw_text("SEGA ENTERPRISES,LTD.", text_layer, 0xA, 0x23, 0, 0);
    }
}
