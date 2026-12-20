/* FUNC 0x3832C 0xE4 */
extern void clear_layers_0_2(void), draw_sega_logo(void), clear_text_layer(void), draw_title(void);
extern void draw_advisory(void), clear_layer_2_copy(void), adv_next_page(void), adv_draw_page(void),
    draw_adv_credits(void);
extern unsigned char D_58FD99, D_293A9C, D_279653;
extern int D_274654;

/* Main mode ADV_DSP: what the parts of the attract mode put on the screen. */
void game_disp_adv(void)
{
    switch (D_58FD99) {
    case 0:
        clear_layers_0_2();
        break;
    case 2:
        clear_layers_0_2();
        draw_sega_logo();
        D_293A9C = 4;
        break;
    case 4:
        clear_text_layer();
        D_274654 = 0xF00;
        draw_title();
        break;
    case 6:
        draw_advisory();
        break;
    case 9:
        D_279653 = 0;
        clear_layers_0_2();
        clear_layer_2_copy();
        adv_next_page();
        break;
    case 10:
        adv_draw_page();
    case 3:
    case 5:
    case 11:
        draw_adv_credits();
        break;
    }
}
