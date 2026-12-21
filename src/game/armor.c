/* FUNC 0x67BE4 0x1990 */
/* RODATA 0xB2080 */

/* The fighters' armor */

#include "player.h"
#include "cloth.h"

register Player *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

typedef struct {
    int model, shadow, flag;            /* 0x0 */
    float height, radius, weight;       /* 0xC */
    unsigned short xang, yang, zang;    /* 0x18 */
    unsigned short rest_xang, rest_yang, rest_zang; /* 0x1E */
} PieceStart;

typedef struct {
    short *models1;                     /* 0x0 one for each frame */
    short *models2;                     /* 0x4 the same for the other side */
} Burst;

extern unsigned char match_no, round_end, survival_mode, player_reset_armor_written_only, sko_state;
extern Chara *chara_records[];
extern int rounds_to_win, game_timer, main_mode_mask, debug_switches;
extern float stage_gravity, coma_step, stage_x, cage_height;
extern RamObject mirror_objects[];
extern char mirror_memory[];
extern Player *player0_ptr, *player1_ptr;
extern Burst *armor_bursts[];
extern PieceStart **armor_starts[];

extern void sound_play_game(int);
extern float length2(float, float);
extern int atan2_angle(float, float);
extern float ground_height(float, float);
extern void mtx_push(void);
extern void mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_rot_y_back(int);
extern void mtx_rot_x_back(int);
extern void mtx_rot_z_back(int);
extern void mtx_store(void *);
extern int ramobj_add();
extern void mtx_pop(void);
extern int ramobj_load();
extern void mtx_move_y(float);
extern void mtx_mul(void *);
extern void model_set_texture_offset(int, int, int);
extern void pmg_draw_node_matrix();
extern void pmg_draw_model(int);
extern float cos_angle(short);
extern float sin_angle(short);

void player_set_armor_values(void);
void armor_settle_pieces(void);
void player_lose_all_armor(Player *p);
void armor_throw_pieces(void);
void armor_piece_meet_fighters(ArmorPiece *);
void armor_piece_move(ArmorPiece *);
void armor_piece_turn(ArmorPiece *);
void armor_piece_start(ArmorPiece *);
void armor_load_mirror_piece(void);
void armor_clear_pieces(signed char n, ArmorPiece *p, int *src);
void armor_piece_matrix(ArmorPiece *p, int n);
void armor_piece_push(ArmorPiece *p, Player *q);

/* How armour comes off

   Which blow loosens which half, and how the pieces fly. */

/* By the kind of attack: the half of the armour it can knock off (0 the upper, 1 the lower), and
   the half it wears down (0 the upper, 1 the lower, 2 the lower by a quarter less). */
const signed char attk_point_armor[][2] = {
    {0},
    {0, 2},
    {1, 1},
    {0, 2},
    {1, 1},
    {1, 1},
    {1, 1},
    {0},
    {0},
    {1, 1},
};

/* How a piece that flies off starts to turn, sixteen by turns. */
const unsigned short armor_piece_turns[] = {
    4608, 3584, 4096, 4096, 4096, 4352, 2048, 3840, 63488, 61440, 61440, 61440, 61696, 61952,
    61184, 60928,
};

/* How much the speed of each piece differs. */
const float armor_piece_speeds[] = {
    0.012, 0.008, -0.005, 0.03, 0.021, 0.009, -0.015, -0.003, 0.007, 0.01, -0.006, 0.027,
    -0.002, 0, 0.043, 0.017, 0.005, -0.02, 0.004, 0.025, 0.013, 0.009, 0.016, 0.002, -0.005,
    0.017, 0.011, 0.003, -0.001, 0.009, 0.048, 0.006,
};

/* How much the direction of each piece differs. */
const unsigned short armor_piece_yangs[] = {
    0, 16380, 54616, 41876, 21840, 9100, 61896, 49156, 36416, 38236, 18200, 5460, 43696, 45516,
    47336, 12740, 14560, 1820, 40056, 9100, 58256, 23660, 25480, 27300, 50976, 52796, 3640,
    45516, 7280, 60076, 10920, 63716, 257, 773, 1286, 1543, 2313, 2570, 2829, 3855, 3856, 4113,
    4628, 5140, 5397, 5655,
};

/* The armour is whole again; in the survival mode it stays as it was. */
void player_reset_armor(void)
{
    if (match_no == 1 || round_end == 3)
        goto reset;
    if (survival_mode == (1 << g->no))
        return;
reset:
    g->armor_flag = 0;
    g->damage_u = 0;
    g->damage_d = 0;
    g->match_won = 0;
    g->burst_frame = 0;
    g->burst = 0;
    g->flag = g->flag & ~2;
    player_set_armor_values();
    player_reset_armor_written_only = 0;
    armor_clear_pieces(0x18, g->pieces, armor_starts[g->chara]);
}

/* The strength and the weight of the armour, by fighter and number of rounds. */
void player_set_armor_values(void)
{
    Chara *p = chara_records[g->chara];
    int n;

    if (rounds_to_win == 0)
        rounds_to_win = 1;
    if (survival_mode == 1 << g->no)
        n = 4;
    else
        n = rounds_to_win;
    g->limit_u = p->limit_u * n;
    g->limit_d = p->limit_d * n;
    g->weight_h = g->weight_all = p->weight_h;
    g->weight_u = p->weight_u;
    g->weight_d = p->weight_d;
    g->weight_all = g->weight_h + g->weight_u + g->weight_d;
    if (!(g->armor_flag & 4))
        g->weight_all += g->weight_u;
    if (!(g->armor_flag & 8))
        g->weight_all += g->weight_d;
    if (g->armor_flag & 4) {
        if (g->armor_flag & 8)
            g->flag |= 2;
    }
    g->armor_flag &= ~0x30;
    armor_settle_pieces();
}

/* A move that throws off one's own armour. */
void player_shed_armor(void)
{
    if (g->mot_kind2 & 0x2000000) {
        g->piece_angle = 0x6000;
        g->piece_speed = 0.1f;
        player_lose_all_armor(g);
    }
}

/* All armour comes off. */
void player_lose_all_armor(Player *p)
{
    int f = p->armor_flag;
    float x;

    if (p->flag & 2)
        return;
    x = p->weight_h;
    p->weight_all = x;
    if (!(f & 4)) {
        p->weight_all = x - p->weight_u;
        f |= 0x14;
    }
    if (!(f & 8)) {
        p->weight_all = p->weight_all - p->weight_d;
        f |= 0x28;
    }
    p->armor_flag = f;
    p->flag |= 0x802;
    p->damage_u = p->limit_u;
    p->damage_d = p->limit_d;
}

/* Notes which half of the opponent's armour is damaged beyond its strength. */
void armor_note_loose(void)
{
    int f = g2->armor_flag;

    if (!(f & 5) && g2->damage_u > g2->limit_u)
        f |= 1;
    if (!(f & 0xA) && g2->damage_d > g2->limit_d)
        f |= 2;
    g2->armor_flag = f;
}

/* A blow of a move marked for it (mot_kind2: replay) takes off the half it strikes, if that is
   loose already. One that wins the match by such a move or a super K.O. takes off everything. */
void armor_break_loose(void)
{
    signed char k;
    int a, f;

    if (g->atk_res & 1)
        return;
    if ((g->match_won & 1) && (g->finish_kind & 0x20000008)) {
        player_lose_all_armor(g2);
        return;
    }
    k = attk_point_armor[g->attk_point][0];
    a = g2->mot_kind;
    if (!(g->mot_kind2 & 0x20000000))
        return;
    if (g2->old_flag & 0x4000000)
        return;
    if (a & 0x40000) {
        if (a & 0x10000000) {
            if (k != 0)
                return;
        } else if (k == 0)
            return;
    }
    if (g2->chara == 12 || g2->chara == 13)
        k = 2;
    f = g2->armor_flag;
    switch (k) {
    case 0:
        if (f & 4)
            return;
        if (!(f & 1))
            return;
        g2->weight_all -= g2->weight_u;
        f |= 0x14;
        break;
    case 1:
        if (f & 8)
            return;
        if (!(f & 2))
            return;
        g2->weight_all -= g2->weight_d;
        f |= 0x28;
        break;
    case 2:
        if (f & 4)
            return;
        if (!(f & 1))
            return;
        g2->weight_all -= g2->weight_u;
        g2->weight_all -= g2->weight_d;
        f |= 0x3C;
        break;
    }
    if (f & 4) {
        if (f & 8) {
            g2->flag |= 2;
            g2->flag |= 0x800;
        }
    }
    g2->armor_flag = f;
}

/* What a blow does to the opponent's armour. */
void armor_take_damage(void)
{
    unsigned char n;
    signed char k;
    int f;

    if (game_timer <= 0)
        return;
    if (g2->flag & 2)
        return;
    if (!(g->atk_res & 3))
        return;
    if (!(g2->flag & 0x4000000)) {
        if (g2->yara_mask == 0)
            return;
        n = g->motd_damage;
        k = attk_point_armor[g->attk_point][1];
        f = g2->armor_flag;
        if (g2->mot_kind & 0x40000)
            n += n >> 1;
        if (k == 2)
            n -= n >> 2;
        if (g2->chara == 12 || g2->chara == 13) {
            if (!(f & 5)) {
                g2->damage_u += n;
                g2->damage_d += n;
            }
        } else {
            if (k != 0) {
                if (!(f & 0xA))
                    g2->damage_d += n;
                if (k == 2 && !(f & 5))
                    g2->damage_u += n;
            } else if (!(f & 5))
                g2->damage_u += n;
        }
    }
    armor_break_loose();
    armor_note_loose();
}

/* Half as much damage again where the armour is gone. Nothing calls it. */
signed char armor_raise_damage(signed char a)
{
    unsigned char k = attk_point_armor[g->attk_point][1];

    switch (k) {
    case 0:
        if (g2->armor_flag & 4)
            a += a >> 1;
        break;
    case 1:
        if (g2->armor_flag & 8)
            a += a >> 1;
        break;
    case 2:
        if ((g2->armor_flag & 0xC) == 0xC)
            a += a >> 1;
        break;
    }
    return a;
}

/* Clears n pieces of the armour. */
void armor_clear_pieces(signed char n, ArmorPiece *p, int *src)
{
    int zero = 0;

    while ((unsigned int)n-- > 0) {
        p->pos.x = p->pos.y = p->pos.z = zero;
        p->spd.x = p->spd.y = p->spd.z = zero;
        p->xang = p->yang = p->zang = zero;
        p->flag = p->height = p->model = zero;
        p->bounces = p->turn = p->radius = zero;
        p->rest_xang = p->rest_yang = p->rest_zang = zero;
        p->weight = p->shadow = zero;
        if (*src != 0)
            p->flag = 0x10;
        p++;
        src++;
    }
}

/* One frame of the pieces that fly or lie around. */
void armor_pieces_step(void)
{
    signed char count;
    signed char i;
    ArmorPiece *p;

    count = 0;
    if (g->armor_flag & 0x30) {
        armor_throw_pieces();
        sound_play_game(0xA02E01);
    }
    p = &g->pieces[0];
    i = 23;
    do {
        if (p->flag & 1) {
            armor_piece_meet_fighters(p);
            armor_piece_move(p);
            armor_piece_turn(p);
            armor_piece_matrix(p, count);
            count++;
        }
        p++;
    } while (i-- != 0U);
}

/* The pieces of a half that has just come off start to fly. */
void armor_throw_pieces(void)
{
    ArmorPiece *p = g->pieces;
    PieceStart **tab = armor_starts[g->chara];
    signed char n;
    float x, y, z;
    int zero;

    if (g->armor_flag & 0x10) {
        n = g->armor_flag & 0x20 ? 0x18 : 0xE;
    } else if (g->armor_flag & 0x20) {
        n = 0xA;
        tab += 14;
        p += 10;
    } else
        return;
    x = g->gpos.x;
    y = g->gpos.y;
    z = g->gpos.z;
    g->burst_frame = 0;
    g->burst = 1;
    g->armor_flag &= ~0x30;
    g->burst_pos.x = x;
    g->burst_pos.y = y;
    g->burst_pos.z = z;
    g->f19D8 = 0;
    g->piece_no = (int)(x + y - z * 23671.0f) & 0x1F;
    while ((unsigned int)n-- > 0) {
        PieceStart *s = *tab;

        if (s != 0) {
            p->pos.x = x;
            p->pos.y = y;
            p->pos.z = z;
            p->flag = s->flag | 1;
            p->height = s->height;
            p->model = s->model;
            p->shadow = s->shadow;
            p->bounces = 0;
            p->turn = armor_piece_turns[n & 0xF];
            p->radius = s->radius;
            p->weight = s->weight;
            p->xang = s->xang;
            p->yang = s->yang;
            p->zang = s->zang;
            p->rest_xang = s->rest_xang;
            p->rest_yang = s->rest_yang;
            p->rest_zang = s->rest_zang;
            armor_piece_start(p);
        } else {
            zero = 0;
            p->pos.x = p->pos.y = p->pos.z = zero;
            p->spd.x = p->spd.y = p->spd.z = zero;
            p->xang = p->yang = p->zang = zero;
            p->flag = p->height = p->model = zero;
            p->bounces = p->turn = p->radius = zero;
            p->rest_xang = p->rest_yang = p->rest_zang = zero;
            p->weight = p->shadow = zero;
        }
        p++;
        tab++;
    }
    if (g->chara == 4)
        armor_load_mirror_piece();
}

/* Two words that nothing uses

   No code and no table points here. */

const int unused_zero_pair[] = {0, 0};

/* Pieces still in the air are put on the ground; in the survival mode they are gone at once. Three
   details are what the bytes require. The flags are read once into a local: CSE forgets every value
   read through a pointer after any store through a pointer, and the original reuses the loaded
   flags for both stores. The two tests are separate ifs: as one && they fold into (f & 3) == 1. The
   count is compared with 0U: against a signed 0 the comparison is narrowed to signed char and fold
   turns i-- != 0 into --i != -1. */
void armor_settle_pieces(void)
{
    ArmorPiece *p = g->pieces;
    signed char i = 23;

    do {
        int f = p->flag;

        if (f & 1) {
            if (!(f & 2)) {
                p->pos.y = p->height;
                p->flag = f | 2;
                if (survival_mode)
                    p->flag = f | 6;
            }
        }
        p++;
    } while (i-- != 0U);
}

/* No piece is shown. */
void armor_hide_pieces(void)
{
    signed char i;
    ArmorPiece *p;

    armor_clear_pieces(0x18, g->pieces, armor_starts[g->chara]);
    i = 0;
    p = g->pieces;
    do {
        p->flag |= 7;
        p++;
    } while (++i < 24);
}

/* Clears the pieces of the halves that are still worn: the replay begins. */
void armor_reset_pieces(void)
{
    int m;
    char *p;
    void *q;

    if (main_mode_mask & 0x40000) {
        armor_hide_pieces();
        return;
    }
    p = ((char *)g->pieces);
    q = armor_starts[g->chara];
    if (g->armor_flag & 4) {
        if (g->armor_flag & 8)
            return;
        m = 0xa;
        q += 0x38;
        p += 0x460;
    } else {
        m = 0x18;
        if (g->armor_flag & 8)
            m = 0xe;
    }
    armor_clear_pieces(m, p, q);
}

/* Nothing. replay_play_frame calls it twice a frame if bit 1 of the replay's flags is set: after the
   first fighter's armor pieces and points, and after the collisions. */
void replay_play_frame_empty(void)
{
}

/* The speed with which a piece starts. */
void armor_piece_start(ArmorPiece *p)
{
    int i = g->piece_no;
    short a = g->piece_angle;
    short b;
    float r, x, y, z, d;

    r = g->piece_speed;
    b = g->yang + (armor_piece_yangs[i] + g->attk_angle);
    d = armor_piece_speeds[i];
    g->piece_no = (i + 1) & 0x1F;
    x = r * cos_angle(a) + d;
    y = r * sin_angle(a) + d;
    z = x * cos_angle(b);
    x = -x * sin_angle(b);
    y += 2.0 / p->weight * 0.2 * y;
    p->spd.z = z;
    p->spd.y = y;
    p->spd.x = x;
    if (g->chara == 12 || g->chara == 13) {
        p->xang = atan2_angle(length2(x, z), -y);
        p->yang = atan2_angle(x, -z) + 0x4000;
    }
}

/* Both fighters push a piece aside. */
void armor_piece_meet_fighters(ArmorPiece *obj)
{
    if (obj->flag & 1) {
        armor_piece_push(obj, ((void *)g));
        armor_piece_push(obj, ((void *)g2));
    }
}

/* Moves a piece out of the way of all bones of a fighter that are low enough. */
void armor_piece_push(ArmorPiece *p, Player *q)
{
    float x = p->pos.x;
    float y;
    float z = p->pos.z;
    float r = p->radius;
    float rr = r * r;
    float (*e)[12] = q->mtx[0];
    signed char n = 24;
    float dx, dz;
    short a;

    y = p->height + r;
    while ((unsigned int)n-- > 0) {
        if ((*e)[10] < y) {
            dx = x - (*e)[9];
            dz = z - (*e)[11];
            if (dx * dx + dz * dz < rr) {
                a = atan2_angle(dx, dz);
                dx = r * cos_angle(a);
                dz = r * sin_angle(a);
                dx *= 0.1;
                dz *= 0.1;
                x += dx;
                z += dz;
            }
        }
        e++;
    }
    p->pos.x = x;
    p->pos.z = z;
}

/* A piece falls and bounces off the ground, and off the walls where it isn't higher than they are. */
void armor_piece_move(ArmorPiece *p)
{
    int f = p->flag;
    float x = p->pos.x;
    float y = p->pos.y;
    float z = p->pos.z;
    float vx = p->spd.x;
    float vy = p->spd.y;
    float vz = p->spd.z;
    float h = p->height + ground_height(x, z);
    float lim, k;
    short n;

    if (!(f & 1))
        return;
    if ((f & 6) == 6)
        return;
    if (f & 2) {
        y = h;
    } else {
        vy -= stage_gravity * coma_step;
        x += vx;
        y += vy;
        z += vz;
        if (y < h && vy < 0.0) {
            vy *= -(2.0 / p->weight * 0.2 + 0.3);
            y = h;
            n = p->bounces;
            n++;
            p->bounces = n;
            if ((float)__builtin_fabs(vy) < 0.001 || n > 6 || round_end == 3) {
                vx = vy = vz = 0;
                p->flag = f | 2;
            } else {
                vx *= 0.8;
                vz *= 0.8;
            }
            if (n == 1)
                sound_play_game(0xA02E03);
        }
    }
    lim = stage_x - p->radius;
    k = -0.4f;
    if (!(f & 8)) {
        if ((float)__builtin_fabs(x) > lim) {
            if (y < cage_height) {
                if (x < 0) {
                    if (!(g->touch & 8)) {
                        vx *= k;
                        x = -lim;
                    }
                } else {
                    if (!(g->touch & 2)) {
                        vx *= k;
                        x = lim;
                    }
                }
            } else {
                f |= 8;
                p->flag = f;
            }
        }
        if (!(f & 8)) {
            if ((float)__builtin_fabs(z) > lim) {
                if (y < cage_height) {
                    if (z < 0) {
                        if (!(g->touch & 1)) {
                            vz *= k;
                            z = -lim;
                        }
                    } else {
                        if (!(g->touch & 4)) {
                            vz *= k;
                            z = lim;
                        }
                    }
                } else {
                    f |= 8;
                    p->flag = f;
                }
            }
        }
    }
    p->pos.x = x;
    p->pos.y = y;
    p->pos.z = z;
    p->spd.x = vx;
    p->spd.y = vy;
    p->spd.z = vz;
}

/* A piece turns while it flies, about the axes its flags name; on the ground it takes its angles of
   rest. */
void armor_piece_turn(ArmorPiece *p)
{
    short x, y, z, d;
    int flags;

    flags = p->flag;
    if (flags & 2) {
        if (flags & 0x100)
            x = p->rest_xang;
        else
            x = p->xang;
        if (flags & 0x200)
            y = p->rest_yang;
        else
            y = p->yang;
        if (flags & 0x400)
            z = p->rest_zang;
        else
            z = p->xang;
    } else {
        x = p->xang;
        y = p->yang;
        z = p->zang;
        d = p->turn;
        if (flags & 0x20)
            x += d;
        if (flags & 0x40)
            y += d;
        if (flags & 0x80)
            z += d;
        if (g->chara == 12 || g->chara == 13)
            x = atan2_angle(length2(p->spd.x, p->spd.z), -p->spd.y);
    }
    p->xang = x;
    p->yang = y;
    p->zang = z;
}

/* Works out the matrix of a piece. Its number n is passed and not used. */
void armor_piece_matrix(ArmorPiece *p, int n)
{
    mtx_push();
    mtx_identity();
    mtx_translate(p->pos.x, p->pos.y, p->pos.z);
    if (g->chara >= 12 && g->chara <= 13) {
        mtx_rot_y_back((unsigned short)p->yang);
        mtx_rot_x_back((unsigned short)p->xang);
        mtx_rot_z_back((unsigned short)p->zang);
    } else {
        mtx_rot_z_back((unsigned short)p->zang);
        mtx_rot_y_back((unsigned short)p->yang);
        mtx_rot_x_back((unsigned short)p->xang);
    }
    mtx_store(p);
    if (g->chara == 4 && (p->flag & 0x800)) {
        mtx_store(mirror_objects[g->no].mtx);
        ramobj_add(&mirror_objects[g->no]);
    }
    mtx_pop();
}

/* Loads the piece of SANMAN's armour that mirrors its surroundings as a model in memory (kind 2).
   */
void armor_load_mirror_piece(void)
{
    ramobj_load(&mirror_objects[g->no], 0x43A, &mirror_memory[g->no << 15]);
    mirror_objects[g->no].kind = 2;
}

/* Draws the pieces, or with n = 1 their shadows. */
void armor_draw_pieces(signed char n)
{
    ArmorPiece *p;
    signed char cnt;
    short id;

    if (round_end == 3 && n != 0)
        return;
    p = g->pieces;
    if (g->armor_flag & 4) {
        cnt = 14;
    } else if (g->armor_flag & 8) {
        cnt = 10;
        p += 14;
    } else
        return;
    mtx_push();
    while ((unsigned int)cnt-- > 0) {
        if (!((int)p->flag & 1)) {
            p++;
            continue;
        }
        if ((int)p->flag & 2) {
            if (n == 1 || ((int)p->flag & 4) || round_end == 3) {
                p++;
                continue;
            }
        }
        mtx_identity();
        if (n == 0) {
            id = p->model;
        } else {
            mtx_move_y(ground_height(p->pos.x, p->pos.z));
            mtx_mul(g->shadow_mtx);
            id = p->shadow;
        }
        if (g->chara == 4 && (((int)p->flag >> 11) & 1) && n == 0) {
            mtx_mul(mirror_objects[g->no].mtx);
            model_set_texture_offset(0, g->no * 8, 0);
            pmg_draw_node_matrix(&mirror_objects[g->no]);
        } else {
            mtx_mul(p);
            model_set_texture_offset(0, g->no * 8, 0);
            pmg_draw_model(id);
        }
        p++;
    }
    mtx_pop();
}

/* The first fighter loses all armour. Nothing calls it. */
void player_0_lose_armor(void)
{
    register Player *a asm("r28");
    register Player *b asm("r29");

    a = g;
    b = g2;
    g = player0_ptr;
    g2 = player1_ptr;
    player_reset_armor();
    player_lose_all_armor(g);
    g = a;
    g2 = b;
}

/* The flash where the armour comes off. */
void armor_draw_burst(void)
{
    float x, y, z;
    short a, b, id;
    short n;
    signed char i;

    if (round_end == 3 && sko_state > 3)
        return;
    if (g->burst == 0)
        return;
    i = g->burst_frame;
    a = armor_bursts[g->no]->models1[i];
    b = armor_bursts[g->no]->models2[i];
    x = g->burst_pos.x;
    y = g->burst_pos.y;
    z = g->burst_pos.z;
    mtx_push();
    mtx_translate(x, y, z);
    n = 2;
    while ((unsigned int)n-- > 0) {
        if (n & 1)
            id = a;
        else
            id = b;
        mtx_push();
        mtx_rot_y_back(n * 0x7FF8);
        pmg_draw_model(id);
        mtx_pop();
    }
    mtx_pop();
    if (!(debug_switches & 0x4000000) && (g->flag & 0x10000)) {
        i++;
        if (i > 0x3F) {
            g->burst_frame = 0;
            g->burst = 0;
        } else {
            if (g->chara != 9) {
                if (i <= 0x1F)
                    i++;
            }
            g->burst_frame = i;
        }
    }
}
