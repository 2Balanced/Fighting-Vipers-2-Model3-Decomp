/* FUNC 0x7271C 0x9C */
extern int tex_send_flag, vblank_count, ending_load_start, tile_colors_requested, ending_texture_wait;
extern unsigned char ending_page, ending_state;
extern int ending_load_frames[];
extern void picture_fade_end(void);

/* Ending: waits for the textures and 224 frames. */
void ending_wait(void)
{
    if (tex_send_flag == 0) {
        if (vblank_count - ending_load_start > 0xdf) {
            tile_colors_requested = 1;
            ending_load_frames[ending_page - 1] = ending_texture_wait;
            ending_state++;
            picture_fade_end();
        } else {
            ending_texture_wait++;
        }
    }
}
