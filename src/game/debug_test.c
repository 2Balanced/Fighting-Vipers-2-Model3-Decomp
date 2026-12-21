/* FUNC 0x4F5C4 0x17F8 */
/* RODATA 0xA1EC0 */
/* DATA 0x274A08 */

/* Test mode viewers: polygons, models, textures, motions */

#include "pad.h"
#include "player.h"
#include "skeleton.h"
#include "picture.h"
#include "window.h"
#include "task.h"
#include "camera.h"

register Player *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

/* Test mode viewers (characters, pictures) and the saving and restoring of the lights. One source
   file in the original: stage_test2_step's constants follow scroll_test_draw's string in one
   .rodata pool that is 8-aligned from texture_test_open's first constant at 0xA22F8. */

typedef void (*Fn)(void);

typedef struct {
    void (*p1)(void);                   /* 0x0 */
    void (*p2)(void);                   /* 0x4 */
} Roles;                                /* 0x8 */

extern float reendir_gnd, facing_dist, test_model_x, test_model_y, test_model_z, light_direct, light_dir_x;
extern float light_dir_y, light_dir_z, light_ambient, fog_density, fog_atten, fog_offset, fog_ambient;
extern float saved_light_z, saved_fog_offset, saved_light_x, saved_light_ambient, saved_light_y;
extern float saved_fog_density, saved_light_direct, saved_fog_ambient, saved_fog_attenuation;
extern MotionData CROM_MOTIONS[];
extern int loc_or_pol_num, tex_num, buf_or_map_num, light_changed_flags, *CROM_PICTURE_COUNT, fog_r, fog_g;
extern int fog_b, pmg_flags, vol0, vol1, vol2, vol3, vol4, vol5, vol6, vol7, mirror_angle_pairs[][3];
extern int mirror_place_pairs[][3], task_count, CROM_MOTION_COUNT, point_shown_no;
extern Picture CROM_PICTURES[];
extern short tileset_places[], config_yang_1, config_yang_2;
extern unsigned short text_layer[], light_xang, light_yang, saved_light_xang, saved_light_yang;
extern unsigned char config_chara_1, config_chara_2, config_color_1, config_color_2, stage_no, saved_fog_r;
extern unsigned char saved_fog_g, saved_fog_b, camera_test_old_mode;
extern Vec3 config_pos_2, config_pos_1;
extern Fn stage_records[], cur_stage;
extern Node player_nodes_1[], weapon_nodes_1[];
extern char player_nodes_2[], weapon_nodes_2[], mirror_bones[];
extern MotionTest mot_test_1, mot_test_2;
extern Task *task_works[][6];
extern unsigned int debug_switches, camera_work;
extern HitPlace *point_shown;
extern Camera *camera_ptr;
extern Player *player0_ptr, *player1_ptr;
extern Pad player_pads[];

extern void player_run_motion(void);
extern void player_make_pose(void);
extern int sprintf(char *, const char *, ...);
extern void draw_text(char *, unsigned short *, int, int, int, int);
extern void load_tileset();
extern int texture_load(int, int, int, int);
extern int texture_send_vrom(int, int, int);
extern void player_place(signed char, float, float, float, short);
extern void player(void);
extern void player_load_textures(unsigned char);
extern void stage_restart(void);
extern void stage_start_round(void);
extern void load_stage_record(void);
extern void draw_light_arrow(void);
extern void mtx_push(void);
extern void mtx_identity(void);
extern void mtx_turn_y(short);
extern void mtx_turn_x(short);
extern void mtx_vec_to(float *, float, float, float);
extern void mtx_pop(void);
extern void foe_info_reset(void);
extern void start_move(unsigned short);
extern void motion_unpack(unsigned short);
extern void weapon_unpack_motion(void);

void mot_test_start(MotionTest *);
void mot_test_step_player(MotionTest *, MotionTest *, void (*)(void));
void mot_test_face_0();
void mot_test_face_1();
void mot_test_behind_0();
void mot_test_behind_1();
void mot_test_init_0(void);
void mot_test_init_1(void);
void mot_test_clear(MotionTest *);
void mot_test_place(float x, Player *o, short y);
void mot_test_place_0(void);
void mot_test_place_1(void);
void set_light_angles(short a, short b);
void stance_name(Player *p, char **out);

int mot_test_first = 0;

int mot_test_count = 0;

unsigned int mot_test_mode = 0;

/* Settings of the motion viewer

   Window 87 of the debug menu plays any motion on both players: mot_test_sync says whether they
   play it together, mot_test_slow_step the step of slow motion, mot_test_dist how far apart
   the two stand. */

int mot_test_sync = 0;

float mot_test_slow_step = 0.1;

float mot_test_dist = 0.8;

int D_274A20 = 1867;

char *pmg_error_text = "NON ERROR";

const int D_A1ECC[] = {0};

/* Where the debug window reads the stance of player 0 as text. */
char *stance_name_0 = D_A1ECC;

/* The same for player 1. */
char *stance_name_1 = D_A1ECC;

/* the lights in use ... */

/* ... their copy ... */

/* ... and the values set in the test menu */

int cell_test_line = 0;

int scroll_test_no = 0;

int scroll_test_x = 0;

int scroll_test_y = 0;

void *recalc_info_0_node = player_nodes_1;

int recalc_info_0_unit = 0;

void *recalc_info_1_node = player_nodes_2;

int recalc_info_1_unit = 0;

Node *recalc_info_b0_node = weapon_nodes_1;

int recalc_info_b0_unit = 0;

char *recalc_info_b1_node = weapon_nodes_2;

int recalc_info_b1_unit = 0;

int mirror_info_unit = 0;

void *mirror_info_line = mirror_bones;

unsigned int mirror_info2_unit = 0;

int (*mirror_info2_line)[3] = mirror_angle_pairs;

int mirror_info3_unit = 0;

int (*mirror_info3_line)[3] = mirror_place_pairs;

/* What the two players do, by mot_test_sync: a routine for each. */
Roles mot_test_roles[] = {
    {mot_test_place_0, mot_test_place_1},
    {mot_test_face_0, mot_test_face_1},
    {mot_test_behind_0, mot_test_behind_1},
};

/* Names for the debug windows: fighters, bones, settings

   The list of fighters is older than the game: EMI is still called TECHNO, and the place of the
   first KUHN is held by DURAL. "hara" is the belly, "mune" the chest, "kubi" the neck, "kao"
   the face, "kata" the shoulder, "ude" the arm, "te" the hand, "kosi" the hips, "momo" the
   thigh, "sune" the shin, "asi" the foot, "buki" a weapon; l and r are left and right. */

char *chara_names[] = {
    "GRACE ", "BAHN  ", "RAXEL ", "TOKIO ", "SANMAN", "JANE  ", "HONEY ", "PICKY ", "MAHLER",
    "BM    ", "CHARLI", "TECHNO", "DURAL ", "KUHN  ", "DELSOL", "***   ",
};

char *bone_names[] = {
    "n_hara", "c_hara", "c_mune", "mune", "l_mune", "k_mune", "k_kubi", "c_kubi", "kubi",
    "l_kubi", "k_kao", "k_waki_l", "c_kata_l", "kata_l", "ude_l", "l_te_l", "n_te_l", "k_te_l",
    "k_buki_l", "n_buki_l", "STUDE_L", "n_kata_l", "c_arm_l", "arm_l", "l_arm_l", "STN_KATA_L",
    "k_waki_r", "c_kata_r", "kata_r", "ude_r", "l_te_r", "n_te_r", "k_te_r", "k_buki_r",
    "n_buki_r", "STN_UDE_R", "n_kata_r", "c_arm_r", "arm_r", "l_arm_r", "STN_KATA_R", "STDOU",
    "c_kosi", "kosi", "l_kosi", "k_hip_l", "c_momo_l", "momo_l", "sune_l", "l_asi_l",
    "k_asi_l", "k_toe_l", "STN_SUNE_L", "STN_MOMO_L", "k_hip_r", "c_momo_r", "momo_r",
    "sune_r", "l_asi_r", "k_asi_r", "k_toe_r", "STN_SUNE_R", "STN_MOMO_R", "STN_KOSI",
};

char *weapon_bone_names[] = {"N_k_buki_r", "N_n_buki_r"};

char *unit_names[] = {
    "hara", "mune", "kubi", "kao", "waki_r", "kata_r", "ude_r", "te_r", "waki_l", "kata_l",
    "ude_l", "te_l", "dou", "kosi", "hip_r", "momo_r", "sune_r", "asi_r", "toe_r", "hip_l",
    "momo_l", "sune_l", "asi_l", "toe_l", "buki_r", "buki_l", "buki2_r", "buki2_l",
};

char *mirror_bone_names[] = {
    "n_hara", "c_hara", "c_mune", "mune", "k_mune", "k_kubi", "kubi", "k_kao", "c_kosi",
    "k_buki", "n_buki",
};

/* The names of the parts on the right side. */
char *mirror_angle_pair_names[] = {
    "k_waki_r", "c_kata_r", "kata_r", "ude_r", "k_te_r", "k_buki_r", "n_buki_r", "c_momo_r",
    "momo_r", "k_hip_r", "sune_r", "k_asi_r", "k_toe_r",
};

char *mirror_place_pair_names[] = {"n_hara", "c_hara", "l_mune", "l_kubi", "l_te_r", "k_buki_r", "l_asi_r"};

char *x_rot_words[] = {"Nothng", "Negative", "Neg&0x8000", "const ZERO"};

char *mirror_sign_names[] = {"Nothng", "Neg X", "Neg Y", "Neg XY", "Neg Z", "Neg XZ", "Neg YZ", "Neg XYZ"};

char *mot_test_mode_names[] = {"ONCE", "REPEAT", "SETP", "SLOW", "BEFORE"};

char *mot_test_sync_names[] = {"NO SYNC", "SYNC", "REV SYNC"};

/* Opens the window POLYGON_TEST: the model stands 5 in front of the camera. */
void polygon_test_open(void)
{
    camera_work |= 0x8000;
    test_model_x = 0.0f;
    test_model_y = 0.0f;
    test_model_z = -5.0f;
}

/* Closes the windows with a model: the game's picture comes back. */
void model_test_close(void)
{
    camera_work &= ~0x8000;
}

/* Opens the windows TEXTURE_TEST and VROM_TEXTURE_TEST: a model shows the texture. */
void texture_test_open(void)
{
    camera_work |= 0x8000;
    test_model_x = 0.0f;
    test_model_y = -4.0f;
    test_model_z = -12.0f;
}

/* The entry send_texture of the window TEXTURE_TEST. */
void send_texture(void)
{
    texture_load(tex_num, 0, 0, buf_or_map_num);
}

/* The entry send_vrom_texture of the window VROM_TEXTURE_TEST. */
int send_vrom_texture(void)
{
    return texture_send_vrom(tex_num, buf_or_map_num, loc_or_pol_num);
}

/* Sets the window cell_info back to the first characters. */
void cell_info_reset(void)
{
    cell_test_line = 0;
}

/* Scrolls through the characters with the stick. */
void cell_test_step(void)
{
    int v = (*(Pad *)&player_pads).held;

    if (v & 0xF0)
        return;
    if (v & 0x200)
        cell_test_line++;
    if (v & 0x100)
        cell_test_line--;
}

/* Character viewer: 16 characters a line, each line headed by its first number. */
void cell_test_draw(Window *p)
{
    char buf[16];
    int n = cell_test_line << 4;
    unsigned short *dst, *q;
    int i, j, pos;

    pos = (p->y + 2) * 64 + 1;
    pos += p->x;
    dst = &text_layer[pos];
    for (i = 0; i < p->h; i++, dst += 64) {
        sprintf(buf, "%04x", n & 0xFFFF);
        draw_text(buf, text_layer, p->x + 1, p->y + i + 2, 0, 0);
        q = dst + 5;
        for (j = 0; j < 16; j++)
            *q++ = n++;
    }
}

/* Opens the window SCROLL_TEST with the first picture. */
void scroll_test_open(void)
{
    scroll_test_no = 0;
    scroll_test_x = 0;
    scroll_test_y = 0;
    load_tileset(1, 0x200);
}

/* Picture viewer, input: the stick scrolls, with the button held it picks the picture. The number
   of pictures is taken for a pointer, a slip of the original: the word at that address is so large
   that the list has no end. */
void scroll_test_step(Window *v)
{
    int n, w, h;

    if (!((*(Pad *)&player_pads).held & 0xF0)) {
        if ((*(Pad *)&player_pads).held & 0x200)
            scroll_test_y++;
        if ((*(Pad *)&player_pads).held & 0x100)
            scroll_test_y--;
        if ((*(Pad *)&player_pads).held & 0x800)
            scroll_test_x++;
        if ((*(Pad *)&player_pads).held & 0x400)
            scroll_test_x--;
    }
    n = *CROM_PICTURE_COUNT;
    if ((*(Pad *)&player_pads).held & 0x20) {
        if ((*(Pad *)&player_pads).repeated & 0xF00) {
            if ((*(Pad *)&player_pads).repeated & 0x200)
                scroll_test_no += 10;
            if ((*(Pad *)&player_pads).repeated & 0x100)
                scroll_test_no -= 10;
            if ((*(Pad *)&player_pads).repeated & 0x800)
                scroll_test_no--;
            if ((*(Pad *)&player_pads).repeated & 0x400)
                scroll_test_no++;
            if (scroll_test_no >= n)
                scroll_test_no = 0;
            if (scroll_test_no < 0)
                scroll_test_no = n - 1;
            load_tileset(*&CROM_PICTURES[scroll_test_no].set, 0x200);
        }
    }
    w = ((short *)CROM_PICTURES[scroll_test_no].map)[0];
    h = ((short *)CROM_PICTURES[scroll_test_no].map)[1];
    if (scroll_test_x < 0)
        scroll_test_x = 0;
    if (scroll_test_y < 0)
        scroll_test_y = 0;
    if (scroll_test_x > w - v->w)
        scroll_test_x = w - v->w;
    if (scroll_test_y > h - v->h)
        scroll_test_y = h - v->h;
    if (w < v->w)
        scroll_test_x = 0;
    if (h < v->h)
        scroll_test_y = 0;
}

/* Picture viewer, output: the part of the picture that fits the window, the rest blank. */
void scroll_test_draw(Window *p)
{
    char buf[16];
    int pos;
    unsigned short *dst;
    int pal;
    unsigned short *src, *s, *d;
    int x, y, w, h, n, ih;

    pos = (p->y + 2) * 64 + 1;
    pos += p->x;
    dst = text_layer + pos;
    pal = tileset_places[CROM_PICTURES[scroll_test_no].set] << 4;
    sprintf(buf, "%02d", scroll_test_no);
    draw_text(buf, text_layer, p->x + 0x19, p->y + 1, 0, 0);
    src = (unsigned short *)CROM_PICTURES[scroll_test_no].map;
    n = *src++;
    ih = *src++;
    h = ih < p->h ? ih : p->h;
    w = n < p->w ? n : p->w;
    src += scroll_test_y * n + scroll_test_x;
    for (y = 0; y < h; y++) {
        d = dst;
        s = src;
        for (x = 0; x < w; x++)
            *d++ = *s++ + pal;
        for (x = 0; x < p->w - w; x++)
            *d++ = 7;
        dst += 64;
        src += n;
    }
    for (y = 0; y < p->h - h; y++) {
        d = dst;
        for (x = 0; x < p->w; x++)
            *d++ = 7;
        dst += 64;
    }
}

/* Remembers both players' character, colour, place and angle. */
void config_note_players(void)
{
    config_chara_1 = player0_ptr->chara;
    config_color_1 = player0_ptr->color;
    config_yang_1 = player0_ptr->gyang;
    config_pos_1.x = player0_ptr->pos.x;
    config_pos_1.y = player0_ptr->pos.y;
    config_pos_1.z = player0_ptr->pos.z;

    config_chara_2 = player1_ptr->chara;
    config_color_2 = player1_ptr->color;
    config_yang_2 = player1_ptr->gyang;
    config_pos_2.x = player1_ptr->pos.x;
    config_pos_2.y = player1_ptr->pos.y;
    config_pos_2.z = player1_ptr->pos.z;
}

/* Sets a player up again whose character or colour is no longer the remembered one. */
void config_step(void)
{
    if (config_chara_1 != player0_ptr->chara || config_color_1 != player0_ptr->color) {
        player_place(0, config_pos_1.x, config_pos_1.y, config_pos_1.z, config_yang_1);
        g = player0_ptr;
        g2 = player1_ptr;
        cur = player0_ptr;
        player();
        player_load_textures(0);
    }
    if (config_chara_2 != player1_ptr->chara || config_color_2 != player1_ptr->color) {
        player_place(1, config_pos_2.x, config_pos_2.y, config_pos_2.z, config_yang_2);
        g = player1_ptr;
        g2 = player0_ptr;
        cur = player1_ptr;
        player();
        player_load_textures(1);
    }
    config_note_players();
}

/* The window SAMPLE counts the frames. */
void sample_step(void)
{
    cell_test_line++;
}

/* Opens the windows CELL_TEST and SAMPLE: the first characters. */
void cell_test_open(void)
{
    cell_test_line = 0;
}

/* Starts the stage that the window STAGE_TEST shows. */
void stage_test_change(void)
{
    cur_stage = stage_records[stage_no];
    stage_restart();
    stage_start_round();
    load_stage_record();
}

/* Copies the lights in use. */
void stage_test_save_light(void)
{
    saved_light_xang = light_xang;
    saved_light_yang = light_yang;
    saved_light_x = light_dir_x;
    saved_light_y = light_dir_y;
    saved_light_z = light_dir_z;
    saved_light_direct = light_direct;
    saved_light_ambient = light_ambient;
    saved_fog_r = fog_r;
    saved_fog_g = fog_g;
    saved_fog_b = fog_b;
    saved_fog_ambient = fog_ambient;
    saved_fog_density = fog_density;
    saved_fog_attenuation = fog_atten;
    saved_fog_offset = fog_offset;
}

/* Puts the copy back. light_direct and light_ambient come back swapped: that is how the
   original has it. */
void stage_test_restore_light(void)
{
    light_xang = saved_light_xang;
    light_yang = saved_light_yang;
    light_dir_x = saved_light_x;
    light_dir_y = saved_light_y;
    light_dir_z = saved_light_z;
    light_direct = saved_light_ambient;
    light_ambient = saved_light_direct;
    fog_r = saved_fog_r;
    fog_g = saved_fog_g;
    fog_b = saved_fog_b;
    fog_ambient = saved_fog_ambient;
    fog_density = saved_fog_density;
    fog_atten = saved_fog_attenuation;
    fog_offset = saved_fog_offset;
    pmg_flags |= light_changed_flags;
}

/* One frame of the window STAGE_TEST: takes over another stage or another light. */
void stage_test_step(void)
{
    ((void (*)(unsigned short, unsigned short, int))set_light_angles)(light_xang, light_yang, 0);
    pmg_flags |= light_changed_flags;
    stage_test_change();
    draw_light_arrow();
}

/* One frame of the window STAGE_TEST2, which sets the lights itself. */
void stage_test2_step(void)
{
    light_direct = (float)vol2 / 255.0f;
    light_ambient = (float)vol3 / 255.0f;
    fog_ambient = (float)vol4 / 255.0f;
    light_xang = vol0 * 257;
    light_yang = vol1 * 257;
    fog_r = vol5;
    fog_g = vol6;
    fog_b = vol7;
    stage_test_step();
}

/* Sets the direction of the light by two angles. */
void set_light_angles(short a, short b)
{
    float out[3];

    mtx_push();
    mtx_identity();
    mtx_turn_y(b);
    mtx_turn_x(a);
    mtx_vec_to(out, 0.0f, 0.0f, 1.0f);
    light_dir_x = out[0];
    light_dir_y = out[1];
    light_dir_z = out[2];
    mtx_pop();
}

/* The window RECALC_INFO_0 shows bone recalc_info_0_unit of player 0's
   skeleton. */
void recalc_info_0_step(void)
{
    recalc_info_0_node = player_nodes_1 + recalc_info_0_unit;
}

/* The window RECALC_INFO_1 shows bone recalc_info_1_unit of player 1's
   skeleton. */
void recalc_info_1_step(void)
{
    recalc_info_1_node = recalc_info_1_unit * 164 + player_nodes_2;
}

/* The window RECALC_INFO_B0 shows a bone of player 0's weapon. */
void recalc_info_b0_step(void)
{
    recalc_info_b0_node = weapon_nodes_1 + recalc_info_b0_unit;
}

/* The window RECALC_INFO_B1 shows a bone of player 1's weapon. */
void recalc_info_b1_step(void)
{
    recalc_info_b1_node = weapon_nodes_2 + recalc_info_b1_unit * 0xA4;
}

/* The window MIRROR_INFO shows an entry of the bones in the middle. */
void mirror_info_step(void)
{
    mirror_info_line = mirror_bones + mirror_info_unit * 16;
}

/* The window MIRROR_INFO2 shows a pair of bones that exchange their angles. */
void mirror_info2_step(void)
{
    mirror_info2_line = mirror_angle_pairs + mirror_info2_unit;
}

/* The window MIRROR_INFO3 shows a pair of bones that exchange their places. */
void mirror_info3_step(void)
{
    mirror_info3_line = mirror_place_pairs + mirror_info3_unit;
}

/* Puts the names of both fighters' stances where the debug windows read them. */
void players_stance_names(void)
{
    stance_name(player0_ptr, &stance_name_0);
    stance_name(player1_ptr, &stance_name_1);
}

/* The name of the stance that the fighter's move leads to. */
void stance_name(Player *p, char **out)
{
    switch ((short)p->stance_to) {
    case 0:    *out = "TA_KAMAE"; return;
    case 0x80: *out = "SY_KAMAE"; return;
    case 3:    *out = "TA_GUARD"; return;
    case 0x83: *out = "SY_GUARD"; return;
    case 4:    *out = "DOWN"; return;
    default:   *out = "OTHER"; return;
    }
}

/* The entry event_max_init of the debug windows: clears the times of all tasks. */
void event_max_init(void)
{
    int i;
    int zero = 0;
    Task *s;

    for (i = 0; i < task_count; i++) {
        s = task_works[i][0];
        s->longest = zero;
        s->average = zero;
        s->total = zero;
        s->runs = zero;
    }
}

/* Works out the longest and the average time of every task that runs. */
void tasks_update_times(void)
{
    int i;
    Task *s;

    if (debug_switches & 0x4000000)
        return;
    for (i = 0; i < task_count; i++) {
        s = task_works[i][0];
        if (s->flag & 1) {
            s->runs++;
            if (s->time > s->longest)
                s->longest = s->time;
            s->total += s->time;
            if (s->runs == 0)
                s->average = s->runs;
            else
                s->average = s->total / s->runs;
        }
    }
}

/* Opens the window MOT_TEST: places both fighters and gives them the last motion of the list. */
void mot_test_open(void)
{
    foe_info_reset();
    mot_test_init_0();
    mot_test_init_1();
}

/* Sets player 0 up for the window MOT_TEST. */
void mot_test_init_0(void)
{
    mot_test_count = CROM_MOTION_COUNT;
    mot_test_clear(&mot_test_1);
    mot_test_place_0();
}

/* Sets player 1 up for the window MOT_TEST. */
void mot_test_init_1(void)
{
    mot_test_count = CROM_MOTION_COUNT;
    mot_test_clear(&mot_test_2);
    mot_test_place_1();
}

/* Sets the window MOT_TEST back for one fighter: the last motion of the list, from its first frame. */
void mot_test_clear(MotionTest *p)
{
    p->frame = 1.0f;
    p->motion = CROM_MOTION_COUNT;
    p->last = 0;
    p->length = 0;
}

/* Window MOT_TEST, kind 0 (each alone): the place of player 0. */
void mot_test_place_0(void)
{
    ((void (*)(int, int, float))mot_test_place)(player0_ptr, 0x4000, -1.0f);
}

/* Window MOT_TEST, kind 0 (each alone): the place of player 1. */
void mot_test_place_1(void)
{
    ((void (*)(int, int, float))mot_test_place)(player1_ptr, -16384, 1.0f);
}

/* Window MOT_TEST, kind 1 (face to face): the place of player 0. */
void mot_test_face_0(void)
{
    mot_test_place(-mot_test_dist, player0_ptr, 0x4000);
}

/* Window MOT_TEST, kind 1 (face to face): the place of player 1. */
void mot_test_face_1(void)
{
    ((void (*)(void *, float, int))mot_test_place)(player1_ptr, mot_test_dist, -0x4000);
}

/* Window MOT_TEST, kind 2 (one behind the other): the place of player 0. */
void mot_test_behind_0(void)
{
    mot_test_place(-mot_test_dist, player0_ptr, 0x4000);
}

/* Window MOT_TEST, kind 2 (one behind the other): the place of player 1. */
void mot_test_behind_1(void)
{
    ((void (*)(int, float, int))mot_test_place)(player1_ptr, mot_test_dist, 0x4000);
}

/* Puts a fighter at x with the angle y. */
void mot_test_place(float x, Player *o, short y)
{
    g = o;
    g->pos.x = x;
    g->yang = y;
    cur = g;
    g->pos.z = 0.0f;
}

/* Starts the motion that the window MOT_TEST asks for. */
void mot_test_start(MotionTest *arg)
{
    arg->last = arg->length;
    g->mot_num = arg->motion;
    g->motd_leng = arg->last;
    arg->frame = 1.0f;
    g->mot_comaf = 1.0f;
    g->mot_coma = 1;
    start_move(g->mot_num);
    motion_unpack(g->mot_num);
    if (g->weapon_flag & 0x20)
        weapon_unpack_motion();
    player_run_motion();
    player_make_pose();
}

/* One frame of the window MOT_TEST. */
void mot_test_step(void)
{
    int idx;
    void (*val0)(void), (*val1)(void);

    cur = player0_ptr;
    g = player0_ptr;
    g2 = player1_ptr;

    idx = mot_test_sync;
    val0 = mot_test_roles[idx].p1;
    val1 = mot_test_roles[idx].p2;

    mot_test_step_player(&mot_test_1, &mot_test_2, val0);

    cur = player1_ptr;
    g = player1_ptr;
    g2 = player0_ptr;

    mot_test_step_player(&mot_test_2, &mot_test_1, val1);

    g = player0_ptr;
    g2 = player1_ptr;
}

/* The window MOT_TEST for one fighter: the motion runs once, over and over, by hand or slowly, or
   all motions follow each other (mot_test_mode). */
void mot_test_step_player(MotionTest *a, MotionTest *b, void (*fn)(void))
{
    MotionData *m = &CROM_MOTIONS[a->motion];

    a->length = *m[-1].length;
    switch (mot_test_mode) {
    case 0:
        if (player_pads[0].pressed & 0x40) {
            fn();
            mot_test_start(a);
        } else if (a->frame < a->last) {
            a->frame += 1.0;
            g->mot_comaf = a->frame;
            g->mot_coma = a->frame;
            player_run_motion();
            player_make_pose();
        }
        break;
    case 1:
        if (player_pads[0].pressed & 0x40) {
            fn();
            mot_test_start(a);
        } else if (a->frame <= a->last) {
            a->frame += 1.0;
            g->mot_comaf = a->frame;
            g->mot_coma = a->frame;
            player_run_motion();
            player_make_pose();
        } else if (mot_test_sync == 0 || b->frame >= b->last || b->frame == 1.0) {
            fn();
            mot_test_start(a);
        }
        break;
    case 2:
        if (player_pads[0].repeated & 0x40) {
            a->frame += 1.0;
            g->mot_comaf = a->frame;
            g->mot_coma = a->frame;
        }
        if (a->frame <= a->last) {
            player_run_motion();
            player_make_pose();
        } else if (mot_test_sync == 0 || b->frame > b->last || b->frame == 1.0) {
            fn();
            mot_test_start(a);
        }
        break;
    case 3:
        if (player_pads[0].pressed & 0x40) {
            fn();
            mot_test_start(a);
        } else if (a->frame <= a->last) {
            a->frame += mot_test_slow_step;
            g->mot_comaf = a->frame;
            g->mot_coma = a->frame;
            player_run_motion();
            player_make_pose();
        } else if (mot_test_sync == 0 || b->frame > b->last || b->frame == 1.0) {
            fn();
            mot_test_start(a);
        }
        break;
    case 4:
        if (player_pads[0].pressed & 0x40) {
            fn();
            mot_test_start(a);
        } else if (a->frame <= a->length) {
            a->frame += 1.0;
            g->mot_comaf = a->frame;
            g->mot_coma = a->frame;
            player_run_motion();
            player_make_pose();
        } else if (mot_test_sync == 0 || b->frame > b->length || b->frame == 1.0) {
            fn();
            if (a->motion > 1)
                a->motion--;
            mot_test_start(a);
        }
        break;
    }
}

/* Closes the window MOT_TEST: everything back to the start. */
void mot_test_close(void)
{
    mot_test_open();
}

/* Sets which of the 32 places of player 0's body a debug window shows. Nothing calls it. */
void set_point_shown(void)
{
    g = player0_ptr;
    point_shown = &g->places[point_shown_no];
}

/* Opens the window CAMERA_TEST: keeps the camera's mode and stops it. */
void camera_test_open(void)
{
    camera_test_old_mode = camera_ptr->cam_mode;
    camera_ptr->cam_mode = 0;
}

/* Closes the window CAMERA_TEST: the camera goes on in the mode it had. */
void camera_test_close(void)
{
    camera_ptr->cam_mode = camera_test_old_mode;
}
