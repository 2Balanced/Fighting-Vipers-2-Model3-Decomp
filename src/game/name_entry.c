/* FUNC 0x69574 0x1A70 */
/* RODATA 0xB2230 */
/* DATA 0x279BEC */

/* Entering a name for the rankings */

#include "vec.h"
#include "letter.h"
#include "book.h"
#include "camera.h"
#include "pad.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

/* The letters for entering a name

   There are two versions of that screen: letter_models has the letters as models that turn,
   letter_pictures as pictures, large for the letter that is being chosen and small for the
   ones before it. "<" goes back one letter, "@" ends the entry. */

typedef unsigned short Glyph;

extern Vec3 tower_view_boxes[][8];
extern unsigned char who_plays, match_no, survival_mode, ranking_place, ranking_chara, mode_request;
extern unsigned char sub_mode_request, *player0_ptr, *player1_ptr, lightning_flags, name_rude;
extern unsigned char entry_name[4];
extern unsigned int game_time_copy, time_ranking_last, ranking_time, ranking_wins;
extern Best best_times[], survival_records[];
extern Camera *camera_ptr;
extern short name_cube_ystep, name_cube_xstep, name_cam_angle, name_cam_step, name_cube_xang[];
extern short name_cube_yang[];
extern float name_cube_slide, name_cam_distance;
extern Pad player_pads[];
extern Rank time_ranking[];
extern unsigned short tiles_name_end[], tiles_name_back[], tiles_letter_f[], tiles_letter_v[];
extern unsigned short tiles_letter_2[], tiles_clear_time[], tiles_name_entry[], tiles_place_nd[];
extern unsigned short tiles_place_rd[], tiles_place_st[], tiles_place_th[], tiles_wins[];
extern int mode_timer, ranking_entries;
extern signed char name_letter_no, name_letter_step[], name_letters[];

extern void pmg_push_state(void);
extern void pmg_pop_state(void);
extern void light_set_direction(float, float, float);
extern void light_set_direct(float);
extern void light_set_ambient(float, float);
extern void view_set_priority(int);
extern void pmg_new_node(void);
extern void mtx_push(void);
extern void mtx_pop(void);
extern void mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void pmg_draw_model(int);
extern void mtx_turn_x(short);
extern void draw_digit_3x2(short, short, short, short);
extern void draw_picture(int, int, int, int);
extern void clear_layers_0_1(void);
extern void draw_tiles();
extern void bookkeep_save_rankings(void);
extern void clear_layers_0_2(void);
extern void mtx_turn_y(short);

void ranking_make_place(void);
void name_entry_init(void);
void name_entry_input(void);
void name_entry_show(void);
void name_cube_draw(void);
void name_cube_done(void);
void name_cube_save();
void name_entry_draw(void);
void name_entry_done(void);
void name_entry_save(void);
int name_is_rude(void);

int unused_after_tower_view_boxes[] = {0x8000000, 0x9000000, 0xA000000, 0xB000000};

/* The models of the letters that turn, in the order of letter_pictures. */
const TurningLetter letter_models[] = {
    {-1, ' '},
    {4632, 'A'},
    {4817, 'B'},
    {4818, 'C'},
    {4816, 'D'},
    {4629, 'E'},
    {4631, 'F'},
    {4630, 'G'},
    {4626, 'H'},
    {4625, 'I'},
    {4628, 'J'},
    {4627, 'K'},
    {4622, 'L'},
    {4621, 'M'},
    {4624, 'N'},
    {4623, 'O'},
    {4641, 'P'},
    {4640, 'Q'},
    {4643, 'R'},
    {4642, 'S'},
    {4637, 'T'},
    {4636, 'U'},
    {4639, 'V'},
    {4638, 'W'},
    {4634, 'X'},
    {4633, 'Y'},
    {4635, 'Z'},
    {4803, '.'},
    {4716, '?'},
    {4727, '!'},
    {4804, ' '},
    {4700, ' '},
};

/* The pictures of each letter, large and small, and its character. */
const Letter letter_pictures[] = {
    {0x19B7B8, 0x216620, 'A'},
    {0x19B97C, 0x2167E4, 'B'},
    {0x19BB40, 0x2169A8, 'C'},
    {0x19BD04, 0x216B6C, 'D'},
    {0x19BEC8, 0x216D30, 'E'},
    {0x19C414, 0x21727C, 'F'},
    {0x19C5D8, 0x217440, 'G'},
    {0x19C79C, 0x217604, 'H'},
    {0x19C960, 0x2177C8, 'I'},
    {0x19CB24, 0x21798C, 'J'},
    {0x19CCE8, 0x217B50, 'K'},
    {0x19CEAC, 0x217D14, 'L'},
    {0x19D234, 0x21809C, 'M'},
    {0x19D3F8, 0x218260, 'N'},
    {0x19D5BC, 0x218424, 'O'},
    {0x19D780, 0x2185E8, 'P'},
    {0x19DB08, 0x218970, 'Q'},
    {0x19DE90, 0x218CF8, 'R'},
    {0x19E054, 0x218EBC, 'S'},
    {0x19E484, 0x219244, 'T'},
    {0x19E648, 0x219408, 'U'},
    {0x19E80C, 0x2195CC, 'V'},
    {0x19E9D0, 0x219790, 'W'},
    {0x19EB94, 0x219954, 'X'},
    {0x19ED58, 0x219B18, 'Y'},
    {0x19EF1C, 0x219CDC, 'Z'},
    {0x19A610, 0x215478, '0'},
    {0x19A7D4, 0x21563C, '1'},
    {0x19A998, 0x215800, '2'},
    {0x19AB5C, 0x2159C4, '3'},
    {0x19AD20, 0x215B88, '4'},
    {0x19AEE4, 0x215D4C, '5'},
    {0x19B0A8, 0x215F10, '6'},
    {0x19B26C, 0x2160D4, '7'},
    {0x19B430, 0x216298, '8'},
    {0x19B5F4, 0x21645C, '9'},
    {0x19C250, 0x2170B8, '!'},
    {0x19DCCC, 0x218B34, '?'},
    {0x19D944, 0x2187AC, '.'},
    {0x19E2C0, 0x219080, ' '},
    {0x19C08C, 0x216EF4, '@'},
    {0x19D070, 0x217ED8, '<'},
};

/* Has the player a place in one of the rankings? Then the name entry is next, else GAME OVER. */
void name_entry_check(void)
{
    unsigned char *p;
    int n;
    unsigned int t;

    if (who_plays != 1)
        p = player1_ptr;
    else
        p = player0_ptr;
    n = p[0xB8];
    ranking_chara = n;
    ranking_entries = 0;
    if (survival_mode != 0) {
        t = match_no - 1;
        ranking_wins = t;
        if (survival_records[n].value < t)
            ranking_entries = 8;
    } else {
        t = game_time_copy;
        ranking_place = 0;
        ranking_time = t;
        if (t < best_times[n].value)
            ranking_entries = 4;
        if (t < time_ranking_last) {
            ranking_make_place();
            ranking_entries |= 2;
        }
    }
    if (ranking_entries != 0) {
        mode_request = 0xF;
        sub_mode_request = 0;
        mode_timer = 0x800;
    } else
        mode_request = 0x12;
}

/* Runs the state of the name entry. */
void name_entry_run(void)
{
    switch (sub_mode_request) {
    case 0: name_entry_init(); break;
    case 1: name_entry_input(); break;
    case 2: name_entry_show(); break;
    }
}

/* An older name entry with letters on turning cubes: sets it up. */
void name_cube_init(void)
{
    Camera *p = camera_ptr;

    p->xang = 0;
    p->yang = 0;
    p->view_ang = 0x2000;
    p->cam_mode = 0;
    name_letter_step[0] = 0;
    name_letter_no = 0;
    name_cube_ystep = 0;
    name_cube_xstep = 0;
    p->pos.x = 0.0f;
    p->pos.y = 1.0f;
    p->pos.z = 5.0f;
    name_cube_yang[0] = 0;
    name_cube_xang[0] = 0;
    name_letters[0] = 1;
    sub_mode_request = 1;
}

/* The older name entry: turns the cubes with the stick and takes the letters. */
void name_cube_input(void)
{
    int lo = 0, hi = 0;
    int n = who_plays != 1;

    switch (name_letter_no) {
    case 0:
        lo = 1;
        hi = 0x1E;
        break;
    case 1:
    case 2:
        lo = 1;
        hi = 0x1F;
        break;
    case 3:
        lo = 0x1E;
        hi = 0x1F;
        break;
    }
    if (name_cube_xang[name_letter_no] == 0) {
        if (player_pads[n].held & 0x200) {
            name_cube_xstep = -0x1000;
            name_letter_step[0] = -1;
        } else if (player_pads[n].held & 0x100) {
            name_cube_xstep = 0x1000;
            name_letter_step[0] = 1;
        } else if (player_pads[n].held & 0x800) {
            name_cube_ystep = -0x1000;
            name_letter_step[0] = -1;
        } else if (player_pads[n].held & 0x400) {
            name_cube_ystep = 0x1000;
            name_letter_step[0] = 1;
        }
    }
    name_cube_xang[name_letter_no] += name_cube_xstep;
    if (name_cube_xang[name_letter_no] == 0x4000 || name_cube_xang[name_letter_no] == -0x4000) {
        name_cube_xang[name_letter_no] += 0x8000;
        name_letters[name_letter_no] += name_letter_step[0];
        if (name_letters[name_letter_no] < lo)
            name_letters[name_letter_no] = hi;
        if (name_letters[name_letter_no] > hi)
            name_letters[name_letter_no] = lo;
        name_letter_step[0] = 0;
    } else if (name_cube_xang[name_letter_no] == 0)
        name_cube_xstep = 0;
    name_cube_yang[name_letter_no] += name_cube_ystep;
    if (name_cube_yang[name_letter_no] == 0x4000 || name_cube_yang[name_letter_no] == -0x4000) {
        name_cube_yang[name_letter_no] += 0x8000;
        name_letters[name_letter_no] += name_letter_step[0];
        if (name_letters[name_letter_no] < lo)
            name_letters[name_letter_no] = hi;
        if (name_letters[name_letter_no] > hi)
            name_letters[name_letter_no] = lo;
        name_letter_step[0] = 0;
    } else if (name_cube_yang[name_letter_no] == 0)
        name_cube_ystep = 0;
    name_cube_draw();
    if (mode_timer <= 0x80)
        name_cube_done();
    if (player_pads[n].pressed & 0xE0) {
        switch (letter_models[name_letters[name_letter_no]].model) {
        case 0x125C:
            name_letter_no--;
            break;
        case 0x12C4:
            name_cube_done();
            break;
        default:
            name_cube_xang[name_letter_no] = name_cube_yang[name_letter_no] = 0;
            name_cube_xstep = name_cube_ystep = 0;
            name_letter_no++;
            name_cube_xang[name_letter_no] = name_cube_yang[name_letter_no] = 0;
            name_letters[name_letter_no] = name_letter_no == 3 ? 0x1E : name_letters[name_letter_no - 1];
            break;
        }
    } else if (player_pads[n].pressed & 0x10) {
        if (name_letter_no > 0)
            name_letter_no--;
    }
}

/* The older name entry: the finished name moves to the middle. */
void name_cube_show(void)
{
    unsigned char i;

    pmg_push_state();
    light_set_direction(0, 0, -1.0f);
    light_set_direct(1.0f);
    light_set_ambient(0, 1.0f);
    view_set_priority(3);
    pmg_new_node();
    mtx_push();
    i = 0;
    if (name_cube_slide <= 0.0)
        name_cube_slide += 0.01;
    while (i <= name_letter_no) {
        mtx_identity();
        switch (i) {
        case 0:
            mtx_translate(name_cube_slide - 1.0, 1.0f, 0);
            break;
        case 1:
            mtx_translate(name_cube_slide + 0.0, 1.0f, 0);
            break;
        case 2:
            mtx_translate(name_cube_slide + 1.0, 1.0f, 0);
            break;
        }
        mtx_turn_y(-0x8000);
        pmg_draw_model(letter_models[name_letters[i]].model);
        i++;
    }
    mtx_pop();
    pmg_pop_state();
}

/* The older name entry: draws the cubes and the time left. */
void name_cube_draw(void)
{
    char buf[0x100];
    unsigned char i;
    unsigned char hi, lo;

    pmg_push_state();
    light_set_direction(0, 0, -1.0f);
    light_set_direct(1.0f);
    light_set_ambient(0, 1.0f);
    view_set_priority(3);
    pmg_new_node();
    mtx_push();
    for (i = 0; i <= name_letter_no; i++) {
        mtx_identity();
        switch (i) {
        case 0:
            mtx_translate(-1.5f, 1.0f, 0);
            break;
        case 1:
            mtx_translate(-0.5f, 1.0f, 0);
            break;
        case 2:
            mtx_translate(0.5f, 1.0f, 0);
            break;
        case 3:
            mtx_translate(1.5f, 1.0f, 0);
            break;
        }
        mtx_turn_x(name_cube_xang[i]);
        mtx_turn_y(name_cube_yang[i] - 0x8000);
        pmg_draw_model(letter_models[name_letters[i]].model);
    }
    mtx_pop();
    pmg_pop_state();
    hi = (mode_timer - 0x80) / 64;
    lo = (mode_timer - 0x80) % 64;
    draw_digit_3x2(hi, 0x30, 0x2C, 0);
    draw_picture(0x44, 0x36, 0x2C, 0);
    draw_digit_3x2(lo, 0x37, 0x2C, 0);
}

/* The older name entry: ends it and saves the name. */
void name_cube_done(void)
{
    sub_mode_request = 2;
    name_letter_no = name_letter_no - 1;
    mode_timer = 0x80;
    name_cube_slide = -0.5f;
    clear_layers_0_2();
    name_cube_save();
    bookkeep_save_rankings();
}

/* The older name entry: puts the name into the rankings. */
void name_cube_save(void)
{
    char buf[0x100];
    unsigned char i;

    if (ranking_entries & 8) {
        survival_records[ranking_chara].value = ranking_wins;
        for (i = 0; i < 4; i++) {
            if (i <= name_letter_no)
                survival_records[ranking_chara].name[i] = letter_models[name_letters[i]].letter;
            else
                survival_records[ranking_chara].name[i] = ' ';
        }
    } else {
        if (ranking_entries & 2) {
            time_ranking[ranking_place].time = ranking_time;
            time_ranking[ranking_place].chara = ranking_chara;
            for (i = 0; i < 4; i++) {
                if (i <= name_letter_no)
                    time_ranking[ranking_place].name[i] = letter_models[name_letters[i]].letter;
                else
                    time_ranking[ranking_place].name[i] = ' ';
            }
        }
        if (!(ranking_entries & 4))
            return;
        best_times[ranking_chara].value = ranking_time;
        for (i = 0; i < 4; i++) {
            if (i <= name_letter_no)
                best_times[ranking_chara].name[i] = letter_models[name_letters[i]].letter;
            else
                best_times[ranking_chara].name[i] = ' ';
        }
    }
    ranking_place = 0;
}

/* Moves the worse times of the ranking down and notes the free place. */
void ranking_make_place(void)
{
    signed char i;

    i = 8;
    while (i >= 0) {
        if (time_ranking[i].time < ranking_time) {
            ranking_place = i + 1;
            i = -1;
        } else {
            time_ranking[i + 1].time = time_ranking[i].time;
            time_ranking[i + 1].b4 = time_ranking[i].b4;
            time_ranking[i + 1].chara = time_ranking[i].chara;
            time_ranking[i + 1].b6[0] = time_ranking[i].b6[0];
            time_ranking[i + 1].b6[1] = time_ranking[i].b6[1];
            time_ranking[i + 1].name[0] = time_ranking[i].name[0];
            time_ranking[i + 1].name[1] = time_ranking[i].name[1];
            time_ranking[i + 1].name[2] = time_ranking[i].name[2];
            time_ranking[i + 1].name[3] = time_ranking[i].name[3];
            i--;
            if (i < 0)
                ranking_place = 0;
        }
    }
}

/* Name entry, first state. */
void name_entry_init(void)
{
    camera_ptr->cam_mode = 0x22;
    name_letter_step[0] = 0;
    name_letter_no = 0;
    name_letters[name_letter_no] = 0;
    sub_mode_request = 1;
}

unsigned short *name_last_choice_tiles[] = {tiles_name_end, tiles_name_back};

/* Chooses the letters with the stick and draws them. name_letter_step is one number here, while the
   older name entry above reads it as a list (name_cube_input does not come out otherwise). */
void name_entry_input(void)
{
    int pad = who_plays != 1;
    int lo = 0, hi = 0, b;

    (*(signed char *)&name_letter_step) = 0;
    if (player_pads[pad].repeated & 0x400)
        (*(signed char *)&name_letter_step) = 1;
    else if (player_pads[pad].repeated & 0x800)
        (*(signed char *)&name_letter_step) = -1;
    if ((*(signed char *)&name_letter_step) != 0)
        name_letters[name_letter_no] += (*(signed char *)&name_letter_step);
    switch (name_letter_no) {
    case 0:
        lo = 0;
        hi = 0x28;
        break;
    case 1:
    case 2:
        lo = 0;
        hi = 0x29;
        break;
    case 3:
        lo = 0;
        hi = 1;
        break;
    }
    if (name_letters[name_letter_no] < lo)
        name_letters[name_letter_no] = hi;
    if (name_letters[name_letter_no] > hi)
        name_letters[name_letter_no] = lo;
    clear_layers_0_1();
    name_entry_draw();
    switch (name_letter_no) {
    case 0:
        draw_tiles(letter_pictures[name_letters[0]].large, 0xA, 5, 0x12, 0);
        break;
    case 1:
        draw_tiles(letter_pictures[name_letters[0]].small, 0x15, 5, 0x12, 0);
        draw_tiles(letter_pictures[name_letters[1]].large, 0xA, 0x15, 0x12, 0);
        break;
    case 2:
        draw_tiles(letter_pictures[name_letters[0]].small, 0x15, 5, 0x12, 0);
        draw_tiles(letter_pictures[name_letters[1]].small, 0x15, 0x15, 0x12, 0);
        draw_tiles(letter_pictures[name_letters[2]].large, 0xA, 0x25, 0x12, 0);
        break;
    case 3:
        draw_tiles(letter_pictures[name_letters[0]].small, 0x15, 5, 0x12, 0);
        draw_tiles(letter_pictures[name_letters[1]].small, 0x15, 0x15, 0x12, 0);
        draw_tiles(letter_pictures[name_letters[2]].small, 0x15, 0x25, 0x12, 0);
        draw_tiles(name_last_choice_tiles[name_letters[3]], 0xA, 0x35, 0x16, 0);
        break;
    }
    b = player_pads[pad].pressed;
    if (b & 0xE0) {
        if (name_letter_no == 3) {
            if (name_letters[name_letter_no] == 0) {
                name_entry_done();
                return;
            }
            name_letter_no = 2;
        } else {
            switch (letter_pictures[name_letters[name_letter_no]].letter) {
            case 0x40:
                name_entry_done();
                return;
            case 0x3C:
                name_letter_no--;
                break;
            default:
                name_letter_no++;
                name_letters[name_letter_no] = name_letters[name_letter_no - 1];
                if (name_letter_no == 3)
                    name_letters[3] = 0;
                break;
            }
        }
        if (!(ranking_entries & 8))
            lightning_flags = 3;
    } else if (b & 0x10) {
        if (name_letter_no > 0)
            name_letter_no--;
    }
    if (mode_timer == 0x80)
        name_entry_done();
}

/* Shows the finished name. */
void name_entry_show(void)
{
    if (name_rude != 0) {
        draw_tiles(tiles_letter_f, 0x15, 5, 0x12, 0);
        draw_tiles(tiles_letter_v, 0x15, 0x15, 0x12, 0);
        draw_tiles(tiles_letter_2, 0x15, 0x25, 0x12, 0);
    } else {
        switch (name_letter_no) {
        case 2:
            draw_tiles(letter_pictures[name_letters[2]].small, 0x15, 0x25, 0x12, 0);
        case 1:
            draw_tiles(letter_pictures[name_letters[1]].small, 0x15, 0x15, 0x12, 0);
        case 0:
            draw_tiles(letter_pictures[name_letters[0]].small, 0x15, 5, 0x12, 0);
        }
    }
}

/* Ends the input and saves the name. */
void name_entry_done(void)
{
    sub_mode_request = 2;
    mode_timer = 0x80;
    name_letter_no--;
    clear_layers_0_2();
    name_entry_save();
    bookkeep_save_rankings();
}

/* Puts the name into the rankings it belongs to. */
void name_entry_save(void)
{
    char buf[0x100];
    unsigned char i;

    for (i = 0; i < 3; i++) {
        if (i <= name_letter_no)
            entry_name[i] = letter_pictures[name_letters[i]].letter;
        else
            entry_name[i] = ' ';
    }
    entry_name[3] = ' ';
    name_rude = name_is_rude();
    if (name_rude != 0) {
        entry_name[0] = 'F';
        entry_name[1] = 'V';
        entry_name[2] = '2';
        entry_name[3] = ' ';
    }
    if (ranking_entries & 8) {
        survival_records[ranking_chara].value = ranking_wins;
        for (i = 0; i < 3; i++)
            survival_records[ranking_chara].name[i] = entry_name[i];
    } else {
        if (ranking_entries & 2) {
            time_ranking[ranking_place].time = ranking_time;
            time_ranking[ranking_place].chara = ranking_chara;
            for (i = 0; i < 3; i++)
                time_ranking[ranking_place].name[i] = entry_name[i];
        }
        if (ranking_entries & 4) {
            best_times[ranking_chara].value = ranking_time;
            for (i = 0; i < 3; i++)
                best_times[ranking_chara].name[i] = entry_name[i];
        }
    }
}

/* Whether the name is one of four that are replaced by FV2. */
int name_is_rude(void)
{
    char buf[4][4] = {"SEX ", "XXX ", "XX  ", "X X "};
    unsigned char i;

    for (i = 0; i < 4; i++)
        if (entry_name[0] == buf[i][0] && entry_name[1] == buf[i][1] && entry_name[2] == buf[i][2])
            return 1;
    return 0;
}

/* Two large digits. */
static inline void put2(unsigned char n, short x, short y)
{
    draw_digit_3x2(n / 10, x, y, 0);
    draw_digit_3x2(n % 10, x + 3, y, 0);
}

/* The same without a 0 in front. */
static inline void put2z(unsigned char n, short x, short y)
{
    if (n / 10)
        draw_digit_3x2(n / 10, x, y, 0);
    draw_digit_3x2(n % 10, x + 3, y, 0);
}

/* NAME ENTRY with the place, the time or the wins, and the seconds left. */
void name_entry_draw(void)
{
    unsigned char n = ranking_place + 1;

    draw_tiles(tiles_name_entry, 0x21, 0x12, 0xB, 0);
    switch (n) {
    case 1:
        draw_tiles(tiles_place_st, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(1, 0x1A, 0xF, 0);
        break;
    case 2:
        draw_tiles(tiles_place_nd, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(2, 0x1A, 0xF, 0);
        break;
    case 3:
        draw_tiles(tiles_place_rd, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(3, 0x1A, 0xF, 0);
        break;
    case 10:
        draw_tiles(tiles_place_th, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(1, 0x17, 0xF, 0);
        draw_digit_3x2(0, 0x1A, 0xF, 0);
        break;
    default:
        draw_tiles(tiles_place_th, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(n, 0x1A, 0xF, 0);
        break;
    }
    if (ranking_entries & 8) {
        if (ranking_wins / 10 != 0)
            draw_digit_3x2(ranking_wins / 10, 0x16, 0x23, 0);
        draw_digit_3x2(ranking_wins % 10, 0x19, 0x23, 0);
        draw_tiles(tiles_wins, 0x21, 0x1D, 0x23, 0);
    } else {
        draw_tiles(tiles_clear_time, 0x21, 0x13, 0x22, 0);
        put2z(ranking_time / 3840, 0x15, 0x25);
        draw_picture(0x43, 0x1B, 0x25, 0);
        put2(ranking_time / 64 % 60, 0x1C, 0x25);
        draw_picture(0x44, 0x22, 0x25, 0);
        put2((ranking_time & 0x3F) * 100 / 64, 0x23, 0x25);
    }
    put2((mode_timer - 0x80) / 64, 4, 4);
}
