/* FUNC 0x55D5C 0x13C */
/* DATA 0x2750D0 */
extern unsigned char load_in_spare_time;
extern int D_2750E0, D_2750BC, D_2750E4, D_2750D4;
extern int frame_time_us(void);
extern void texture_loader_step(void);

int D_2750D0 = 0;

/* Loads textures in what is left of the frame. */
void texture_loader_run(void)
{
    if (load_in_spare_time != 0) {
        frame_time_us();
        D_2750E0++;
        D_2750D0 = 0;
        texture_loader_step();
        if (D_2750BC == 0) {
            D_2750D0 = 1;
            while (D_2750E4 == 0 && frame_time_us() <= 0x40C7) {
                texture_loader_step();
                if (D_2750BC != 0) {
                    if (D_2750D4 < D_2750D0)
                        D_2750D4 = D_2750D0;
                    return;
                }
                D_2750D0++;
            }
            if (D_2750D4 < D_2750D0)
                D_2750D4 = D_2750D0;
            if (D_2750E4 == 1)
                D_2750E0--;
        }
    } else {
        texture_loader_step();
        texture_loader_step();
        texture_loader_step();
    }
}
