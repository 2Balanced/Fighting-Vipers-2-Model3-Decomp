/* FUNC 0x44980 0x1F8 */
/* RODATA 0xA15A8 */
#include "move.h"
#include "skeleton.h"

extern unsigned char board_switches;
extern int CROM_MOTION_COUNT;
extern MotionData CROM_MOTIONS[];
extern MoveHead *const moves[];
extern struct { char *name[0x200]; } *motion_names;
extern unsigned char text_layer[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);

/* Test of the data: lists the moves whose last frame lies behind the end of the motion, and
   stops. */
void check_move_frames(void)
{
    short no[0x200];
    short want[0x200];
    short len[0x200];
    char buf[16];
    short i, n, cnt;
    FramesCmd *f;

    if (!(board_switches & 0x80))
        return;
    cnt = CROM_MOTION_COUNT;
    n = 0;
    f = 0;
    for (i = 1; i <= cnt; i++) {
        MotionData *m = &CROM_MOTIONS[i];
        MoveHead *p = moves[i - 1];
        short l;

        p++;
        f = (FramesCmd *)p;
        l = *m[-1].length;
        if (f->kind == 2) {
            short w = f->total;

            if (w > l) {
                no[n] = i;
                want[n] = w;
                len[n] = l;
                n++;
            }
        }
    }
    if (n != 0) {
        draw_text("wrong data for mothead. follow2_coma > length", text_layer, 0xA, 2, 0, 0);
        for (i = 0; i < n; i++) {
            *(char **)buf = motion_names->name[no[i]];
            draw_text(*(char **)buf, text_layer, 0xA, i + 5, 0, 0);
            sprintf(buf, "%d", want[i]);
            draw_text(buf, text_layer, 0x26, i + 5, 0, 0);
            sprintf(buf, "%d", len[i]);
            draw_text(buf, text_layer, 0x32, i + 5, 0, 0);
        }
        while (1)
            ;
    }
}
