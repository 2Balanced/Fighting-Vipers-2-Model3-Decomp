/* FUNC 0x55D5C 0x13C */
/* DATA 0x2750D0 */
extern unsigned char load_in_spare_time;
extern int tex_exec_count, lzss_retry, tex_trans, lzss_max_comp;
extern int frame_time_us(void);
extern void texture_loader_step(void);

int lzss_comp = 0;

/* Loads textures in what is left of the frame. */
void texture_loader_run(void)
{
    if (load_in_spare_time != 0) {
        frame_time_us();
        tex_exec_count++;
        lzss_comp = 0;
        texture_loader_step();
        if (lzss_retry == 0) {
            lzss_comp = 1;
            while (tex_trans == 0 && frame_time_us() <= 0x40C7) {
                texture_loader_step();
                if (lzss_retry != 0) {
                    if (lzss_max_comp < lzss_comp)
                        lzss_max_comp = lzss_comp;
                    return;
                }
                lzss_comp++;
            }
            if (lzss_max_comp < lzss_comp)
                lzss_max_comp = lzss_comp;
            if (tex_trans == 1)
                tex_exec_count--;
        }
    } else {
        texture_loader_step();
        texture_loader_step();
        texture_loader_step();
    }
}
