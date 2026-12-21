/* FUNC 0x7245C 0x944 */

/* The ending: the replays of the matches */

#include "camera.h"
#include "coli.h"
#include "player.h"
#include "task.h"
#include "book.h"

register Player *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char ending_state, ending_page, smooth_paused, who_plays, sko_state, stage_no, round_end;
extern unsigned char sko_cover_frames, hide_stage, sko_image_on, sko_camera_track, ending_winner;
extern unsigned char mode_request, cpu_match_over, survival_mode, match_no, match_winner;
extern int layer_priority, vblank_count, ending_time, irq_buttons_pressed, ending_part_start;
extern int ending_load_start, ending_texture_wait, tex_send_flag, tile_colors_requested;
extern int ending_load_frames[], ending_replay_start, ending_match_frames[];
extern void (*ending_steps[])(void), (*sko_steps[])();
extern Coli *coli_ptr;
extern MatchRecord ending_matches[];
extern char replay_frames[], ending_replays[];
extern Camera *camera_ptr;
extern Player *player0_ptr, *player1_ptr;
extern Replay *replay_ptr;

extern void set_stage_fog(void);
extern void stop_stage_ambience(void);
extern void load_stage_record(void);
extern void draw_staff_page(int);
extern void player(void);
extern void send_stage_dspcc(void);
extern void play_stage_ambience(void);
extern void player_load_textures();
extern void picture_fade_end(void);
extern void replay(void);
extern void clear_layers_0_2(void);
extern void clear_layer_2_copy(void);
extern void draw_course_title(unsigned char, unsigned char);
extern void copy_word_block(char *, char *, int);
extern void camera_draw_view();
extern void task_start(void *, void (*)(void));
extern void task_stop(void *);

void ending_take_match(void);
void ending_copy_replay(signed char a, signed char b);

/* Sets up the ending. */
void ending_init(void)
{
    ending_state = 0;
    ending_page = 1;
    smooth_paused = 1;
    layer_priority = 0xF00;
    ending_time = vblank_count;
}

/* Runs the ending; start skips its replays. */
void ending_step(void)
{
    ending_steps[ending_state]();
    if (ending_state <= 4) {
        if ((who_plays == 1 && (irq_buttons_pressed & 0x10)) ||
            (who_plays == 2 && (irq_buttons_pressed & 0x20))) {
            task_stop(replay_ptr);
            task_stop(player0_ptr);
            task_stop(player1_ptr);
            set_stage_fog();
            smooth_paused = 0;
            ending_state = 5;
            sko_state = 0;
            stage_no = 4;
            ending_part_start = vblank_count;
            stop_stage_ambience();
            load_stage_record();
            draw_staff_page(0xA);
            if (round_end == 3) {
                sko_cover_frames = 4;
                hide_stage = 0;
                sko_image_on = 0;
            }
        }
    }
}

/* Ending: loads fighters and stage of the next match shown. */
void ending_load_match(void)
{
    int a, b, c, d;

    task_stop(replay_ptr);
    task_stop(player0_ptr);
    task_stop(player1_ptr);
    task_stop(camera_ptr);
    a = player0_ptr->chara;
    b = player1_ptr->chara;
    c = player0_ptr->color;
    d = player1_ptr->color;
    ending_take_match();
    if (a != player0_ptr->chara || c != player0_ptr->color) {
        cur = player0_ptr;
        player();
        player_load_textures(0);
    }
    if (b != player1_ptr->chara || d != player1_ptr->color) {
        cur = player1_ptr;
        player();
        player_load_textures(1);
    }
    ending_texture_wait = 0;
    ending_part_start = ending_load_start = vblank_count;
    coli_ptr->wall_break = 0;
    load_stage_record();
    send_stage_dspcc();
    play_stage_ambience();
    draw_staff_page(ending_page);
    ending_state++;
}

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

/* Ending: starts the replay of the match. */
void ending_start_replay(void)
{
    task_start(replay_ptr, replay);
    task_start(camera_ptr, camera_draw_view);
    hide_stage = 0;
    ending_replay_start = vblank_count;
    clear_layers_0_2();
    clear_layer_2_copy();
    if (ending_winner != 0)
        draw_course_title(ending_page, player0_ptr->chara);
    else
        draw_course_title(ending_page, player1_ptr->chara);
    if (round_end == 3) {
        camera_ptr->cam_mode = 0x1A;
        sko_state = 3;
        sko_camera_track = stage_no - 13;
    } else {
        camera_ptr->cam_mode = 0xA;
        sko_state = 0;
    }
    ending_state++;
}

/* Ending: shows the replay for 224 frames. */
void ending_show_replay(void)
{
    if (round_end == 3)
        sko_steps[sko_state]();
    if (vblank_count - ending_replay_start > 0xdf) {
        task_stop(replay_ptr);
        tile_colors_requested = 0;
        ending_state++;
    }
}

/* Ending: the next match, after the last one the end of the staff. */
void ending_next_match(void)
{
    ending_match_frames[ending_page - 1] = vblank_count - ending_part_start;
    ending_page++;
    hide_stage = 0;
    stop_stage_ambience();
    if (ending_page > 9) {
        task_stop(player0_ptr);
        task_stop(player1_ptr);
        set_stage_fog();
        smooth_paused = 0;
        sko_state = 0;
        stage_no = 4;
        ending_state++;
        ending_part_start = vblank_count;
        load_stage_record();
        coli_ptr->wall_break = 0;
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

/* Ending: the last page of the staff after two seconds. */
void ending_last_page(void)
{
    if (vblank_count - ending_part_start > 0x7F) {
        ending_part_start = vblank_count;
        ending_state++;
        draw_staff_page(11);
    }
}

/* Ending: two seconds later the main mode goes on. */
void ending_finish(void)
{
    if (vblank_count - ending_part_start > 0x7f) {
        task_start(camera_ptr, camera_draw_view);
        ending_state = 0;
        ending_time = vblank_count - ending_time;
        mode_request++;
    }
}

/* Keeps the end of a match that was won for the ending. */
void ending_keep_match(void)
{
    Player *a, *b;
    Replay *c;
    MatchRecord *p;

    if (cpu_match_over == 0)
        return;
    if (survival_mode != 0)
        return;
    a = player0_ptr;
    b = player1_ptr;
    c = replay_ptr;
    p = &ending_matches[match_no - 1];
    p->chara1 = a->chara;
    p->chara2 = b->chara;
    p->color1 = a->color;
    p->color2 = b->color;
    p->stage = stage_no;
    p->end = round_end;
    p->winner = match_winner;
    if (round_end != 3) {
        p->first_frame = c->first;
        p->last_frame = c->last;
    } else {
        p->last_frame = c->stop;
        p->first_frame = c->frame;
    }
    ending_copy_replay(0, match_no - 1);
}

/* Takes a match kept for the ending back. */
void ending_take_match(void)
{
    Player *a = player0_ptr, *b = player1_ptr;
    Replay *c = replay_ptr;
    MatchRecord *p = &ending_matches[ending_page - 1];

    a->chara = p->chara1;
    b->chara = p->chara2;
    a->color = p->color1;
    b->color = p->color2;
    stage_no = p->stage;
    round_end = p->end;
    c->last = p->last_frame;
    c->first = p->first_frame;
    ending_winner = p->winner;
    ending_copy_replay(1, ending_page - 1);
}

/* Copies the recorded frames of a match to its place (a = 0) or back. */
void ending_copy_replay(signed char a, signed char b)
{
    if (!a) {
        copy_word_block(ending_replays + b * 0x1C200, replay_frames, 0x7080);
    } else {
        copy_word_block(replay_frames, ending_replays + b * 0x1C200, 0x7080);
    }
}
