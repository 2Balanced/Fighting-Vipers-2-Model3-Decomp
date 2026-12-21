/* FUNC 0x72958 0x14C */
#include "coli.h"
#include "player.h"

extern Player *D_7511C, *D_75120;
extern Coli *D_75124;
extern unsigned char stage_no, sko_state, sko_image_on, hide_stage, smooth_paused, ending_state, ending_page,
    round_end, sko_cover_frames;
extern int vblank_count, ending_part_start;
extern int ending_match_frames[];
extern void stop_stage_ambience(void), set_stage_fog(void), load_stage_record(void);
extern void task_stop(void *);
extern void draw_staff_page(int);

/* Ending: the next match, after the last one the end of the staff. */
void ending_next_match(void)
{
    ending_match_frames[ending_page - 1] = vblank_count - ending_part_start;
    ending_page++;
    hide_stage = 0;
    stop_stage_ambience();
    if (ending_page > 9) {
        task_stop(D_7511C);
        task_stop(D_75120);
        set_stage_fog();
        smooth_paused = 0;
        sko_state = 0;
        stage_no = 4;
        ending_state++;
        ending_part_start = vblank_count;
        load_stage_record();
        D_75124->wall_break = 0;
        draw_staff_page(0xA);
        if (round_end == 3) {
            sko_cover_frames = 4;
            hide_stage = 0;
            sko_image_on = 0;
        }
    } else {
        if (ending_page == 8)
            ending_page++;
        ending_state = 0;
        sko_state = 0;
    }
}
