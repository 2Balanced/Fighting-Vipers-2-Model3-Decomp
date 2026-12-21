/* FUNC 0x3A1B4 0x54 */
/* DATA 0x27435C */
extern void window_draw_frame(void *, int, void *);
extern void window_draw(void *, int);

char window_frame_back[8] = "\025\026\030\031\032\033";

/* Draws a window that does not have the keys. */
void window_draw_back(void *p)
{
    window_draw_frame(p, 0, window_frame_back);
    window_draw(p, 0);
}
