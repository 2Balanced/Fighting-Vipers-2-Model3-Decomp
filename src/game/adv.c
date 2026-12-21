/* FUNC 0x60DB8 0x138C */
/* RODATA 0xB1758 */
/* DATA 0x27969C */

/* The pages of the attract mode */

#include "book.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned int entry_still_times[], ranking_page_frame;
extern unsigned char survival_kanou, ranking_kind, ranking_page, adv_page, country;
extern Settings bookkeep_assignment;
extern int tile_colors_requested, frame_count, adv_page_time, mode_timer;
extern unsigned short tiles_survival_title[], tiles_sko_title_jp[], tiles_sko_text_1_jp[];
extern unsigned short tiles_sko_text_2_jp[], tiles_sko_text_3_jp[], tiles_sko_text_4_jp[];
extern unsigned short tiles_sko_title_en[], tiles_sko_text_1_en[], tiles_sko_text_2_en[];
extern unsigned short tiles_sko_text_3_en[], tiles_sko_text_4_en[], tiles_survival_row[];
extern char tiles_survival_page_jp[], tiles_survival_page_en[], ranking_text[];
extern Rank time_ranking[];
extern NumberName chara_numbers[];
extern Bookkeeping bookkeep;
extern Best best_times[], survival_records[];
extern short streak_columns[];
extern float light_direct, light_ambient, fog_ambient, adv_light_direct, adv_light_ambient;
extern float adv_fog_ambient, adv_light_direct_step, adv_light_ambient_step;

extern void clear_text_layer(void);
extern void draw_picture(int, int, int, int);
extern void draw_super_ko_discs(void);
extern void draw_picture_clipped();
extern void draw_big_text_clipped();
extern int sprintf(char *, const char *, ...);
extern void draw_tiles_clipped();
extern void light_set_direct();
extern void light_set_ambient();
extern void draw_big_text(char *, int, int, int);
extern void draw_tiles();

void draw_rankings(void);
void draw_survival_page(void);
void draw_super_ko_page(void);
void draw_best_times(unsigned char mode);
void draw_survival_records(unsigned char mode);
void draw_time_ranking(unsigned char page);
void draw_victory_streaks(unsigned char mode);

/* "ST". */
char rank_st[][4] = {
    "\010",
};

/* "ND". */
char rank_nd[][4] = {
    "\011",
};

/* "RD". */
char rank_rd[][4] = {
    "\012",
};

/* "TH". */
char rank_th[][4] = {
    "\013",
};

char D_2796AC[][4] = {
    "\034",
};

/* Names of the fighters

   For the rankings, the list of wins and the name entry. time_ranking_columns holds the columns
   of the five lines of the ranking while they slide in and out. */

/* The names of the fighters as the rankings show them. */
char *ranking_chara_names[] = {
    "GRACE  ", "BAHN   ", "RAXEL  ", "TOKIO  ", "SANMAN ", "JANE   ", "HONEY  ", "PICKY  ",
    "MAHLER ", "BM     ", "CHARLIE", "EMI    ", "KUHN   ", "KUHN   ", "DELSOL ", "KUMA   ",
};

short time_ranking_columns[] = {64, 64, 64, 64, 64};

/* The pages of the rankings in the order they are shown, 320 frames each, when the option SURVIVAL
   MODE is off. */
const unsigned char ranking_pages[] = {0, 1, 2, 3, 4, 5, 9, 10, 11, 0, 0, 0};

/* The same with the pages of the survival mode, 6 to 8. */
const unsigned char ranking_pages_survival[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11};

/* The next page of the attract mode, and how long it stays: ranking, survival mode, super K.O. */
void adv_next_page(void)
{
    adv_page = (adv_page + 1) & 3;
    switch (adv_page) {
    case 0:
        if (bookkeep_assignment.survival)
            adv_page_time = 0x800;
        else if (bookkeep_assignment.super_ko)
            adv_page_time = 0x800;
        else
            adv_page_time = 0xA00;
        break;
    case 1:
        if (bookkeep_assignment.survival)
            adv_page_time = 0xDC0;
        else
            adv_page_time = 0xA00;
        break;
    case 2:
        if (bookkeep_assignment.super_ko)
            adv_page_time = 0x800;
        else if (bookkeep_assignment.survival)
            adv_page_time = 0x800;
        else
            adv_page_time = 0xA00;
        break;
    case 3:
        if (bookkeep_assignment.survival)
            adv_page_time = 0xDC0;
        else
            adv_page_time = 0xA00;
        break;
    }
}

/* Draws the page the attract mode has come to: ranking, survival mode or super K.O. */
void adv_draw_page(void)
{
    tile_colors_requested = 0;
    switch (adv_page) {
    case 0:
        if (bookkeep_assignment.survival)
            draw_survival_page();
        else if (bookkeep_assignment.super_ko)
            draw_super_ko_page();
        else
            draw_rankings();
        break;
    case 1:
    case 3:
        draw_rankings();
        break;
    case 2:
        if (bookkeep_assignment.super_ko)
            draw_super_ko_page();
        else if (bookkeep_assignment.survival)
            draw_survival_page();
        else
            draw_rankings();
        break;
    }
}

/* The next page of the rankings every 320 frames. */
void ranking_next_page(void)
{
    if (survival_kanou != 0) {
        if (mode_timer > 0xDC0) {
            ranking_page = 0;
            ranking_page_frame = 0x140;
        } else {
            if (ranking_page_frame == 0x140) {
                clear_text_layer();
                ranking_page_frame = 0;
                ranking_page++;
            }
            ranking_page_frame++;
        }
        ranking_kind = ranking_pages_survival[ranking_page];
    } else {
        if (mode_timer > 0xA00) {
            ranking_page = 0;
            ranking_page_frame = 0x140;
        } else {
            if (ranking_page_frame == 0x140) {
                clear_text_layer();
                ranking_page_frame = 0;
                ranking_page++;
            }
            ranking_page_frame++;
        }
        ranking_kind = ranking_pages[ranking_page];
    }
}

/* Draws the page of the rankings. */
void draw_rankings(void)
{
    clear_text_layer();
    ranking_next_page();
    switch (ranking_kind) {
    case 0:
        break;
    case 1:
        draw_picture(0xA3, 0xC, 0, 0);
        draw_time_ranking(0);
        break;
    case 2:
        draw_picture(0xA3, 0xC, 0, 0);
        draw_time_ranking(1);
        break;
    case 3:
        draw_picture(0xA2, 0xC, 0, 0);
        draw_best_times(0);
        break;
    case 4:
        draw_picture(0xA2, 0xC, 0, 0);
        draw_best_times(1);
        break;
    case 5:
        draw_picture(0xA2, 0xC, 0, 0);
        draw_best_times(2);
        break;
    case 9:
        draw_picture(0xA4, 0xC, 0, 0);
        draw_victory_streaks(0);
        break;
    case 10:
        draw_picture(0xA4, 0xC, 0, 0);
        draw_victory_streaks(1);
        break;
    case 11:
        draw_picture(0xA4, 0xC, 0, 0);
        draw_victory_streaks(2);
        break;
    case 6:
        draw_tiles(tiles_survival_title, 0x13, 0xC, 0);
        draw_survival_records(0);
        break;
    case 7:
        draw_tiles(tiles_survival_title, 0x13, 0xC, 0);
        draw_survival_records(1);
        break;
    case 8:
        draw_tiles(tiles_survival_title, 0x13, 0xC, 0);
        draw_survival_records(2);
        break;
    }
}

/* Draws the page that explains the survival mode, in Japanese or in English. Written as two calls:
   the jump optimizer merges their identical tails into one, leaving each address built straight
   into r3 (a ?: or a local builds the high half in r9). */
void draw_survival_page(void)
{
    if (mode_timer == 0x800) {
        clear_text_layer();
        if (country == 0)
            draw_tiles(tiles_survival_page_jp, 0x1d, 8, 0xa, 0);
        else
            draw_tiles(tiles_survival_page_en, 0x1d, 8, 0xa, 0);
    }
}

/* The page that explains the super K.O. */
void draw_super_ko_page(void)
{
    tile_colors_requested = 1;
    switch (mode_timer) {
    case 0x800:
        clear_text_layer();
        if (country == 0) {
            draw_tiles(tiles_sko_title_jp, 0x20, 9, 8, 0);
            draw_tiles(tiles_sko_text_1_jp, 0x20, 0xB, 0x18, 0);
        } else {
            draw_tiles(tiles_sko_title_en, 0x20, 8, 8, 0);
            draw_tiles(tiles_sko_text_1_en, 0x20, 0xB, 0x18, 0);
        }
        break;
    case 0x600:
        if (country == 0)
            draw_tiles(tiles_sko_text_2_jp, 0x20, 0xB, 0x18, 0);
        else
            draw_tiles(tiles_sko_text_2_en, 0x20, 0xB, 0x18, 0);
        break;
    case 0x400:
        if (country == 0)
            draw_tiles(tiles_sko_text_3_jp, 0x20, 0xB, 0x18, 0);
        else
            draw_tiles(tiles_sko_text_3_en, 0x20, 0xB, 0x18, 0);
        break;
    case 0x200:
        if (country == 0)
            draw_tiles(tiles_sko_text_4_jp, 0x20, 0xB, 0x18, 0);
        else
            draw_tiles(tiles_sko_text_4_en, 0x20, 0xB, 0x18, 0);
        break;
    }
    if (mode_timer > 0x400 && mode_timer < 0x600)
        draw_super_ko_discs();
}

/* RANKING: five of the ten best times. */
void draw_time_ranking(unsigned char page)
{
    int n = page ? 5 : 0;
    Rank *r = &time_ranking[n];
    unsigned char rank = n + 1;
    unsigned char i, chr, min, sec, frac;
    unsigned short y;
    unsigned int t;
    char *s, *name;

    for (i = 0; i < 5; i++) {
        switch (rank) {
        case 1:
            s = rank_st;
            break;
        case 2:
            s = rank_nd;
            break;
        case 3:
            s = rank_rd;
            break;
        default:
            s = rank_th;
            break;
        }
        t = r->time;
        chr = r->chara;
        name = ((char *)r->name);
        if (t >= 6000 * 64) {
            min = 99;
            sec = 59;
            frac = 99;
        } else {
            min = t / 64 / 60;
            sec = t / 64 % 60;
            frac = (t & 0x3F) * 100 / 64;
        }
        y = i * 5 + 10;
        if (ranking_page_frame < 150) {
            time_ranking_columns[i] = 0x41 - (ranking_page_frame * 2 - i * 30);
            if (time_ranking_columns[i] < 5)
                time_ranking_columns[i] = 5;
        } else if (ranking_page_frame < 290) {
            time_ranking_columns[i] = 5;
        } else if (ranking_page_frame < 320) {
            time_ranking_columns[i] -= 2;
        }
        draw_picture_clipped(0xA6, time_ranking_columns[i], y, 0);
        sprintf(ranking_text, "%2d%s %02d'%02d\"%02d %s%s", rank, s, min, sec, frac, name,
                ranking_chara_names[chr]);
        draw_big_text_clipped(ranking_text, time_ranking_columns[i] + 3, y + 1, 3);
        r++;
        rank++;
    }
}

short best_times_columns[] = {64, -64, 64, -64, 64, -64};

/* BEST TIME for each fighter, on three pages of four or five (mode 0 to 2). */
void draw_best_times(unsigned char mode)
{
    unsigned int n = 4;
    NumberName *e = chara_numbers;
    Best *b;
    unsigned char i, no, m, s, c;
    unsigned short y;
    unsigned int t;
    char *name;

    switch (mode) {
    case 0:
        break;
    case 1:
        e = chara_numbers + 4;
        break;
    case 2:
        e = chara_numbers + 8;
        n = 5;
        break;
    }
    for (i = 0; i < n; i++, e++) {
        no = e->no;
        if ((no == 0xD) & (bookkeep.kuhn_found == 0))
            continue;
        if ((no == 0xE) & (bookkeep.delsol_found == 0))
            continue;
        b = &best_times[no];
        t = b->value;
        name = ((char *)b->name);
        if (t > 0x5DBFF) {
            m = 99;
            s = 59;
            c = 99;
        } else {
            m = t / 3840;
            s = t / 64 % 60;
            c = t % 64 * 100 / 64;
        }
        y = i * 5 + 10;
        if (ranking_page_frame < 0x1E) {
            best_times_columns[i] = i & 1
                ? 4 - (0x1E - ranking_page_frame) * 2 - (i - 1) / 2
                : 0xE + (0x1E - ranking_page_frame) * 2 - i / 2;
        } else if (ranking_page_frame < 0x122) {
            best_times_columns[i] = i & 1 ? 4 - (i - 1) / 2 : 0xE - i / 2;
        } else if (ranking_page_frame < 0x140) {
            best_times_columns[i] = i & 1
                ? 4 - (ranking_page_frame - 0x122) * 2 - (i - 1) / 2
                : 0xE + (ranking_page_frame - 0x122) * 2 - i / 2;
        }
        draw_picture_clipped(0xA5, best_times_columns[i], y, 0);
        sprintf(ranking_text, "%s%02d'%02d\"%02d %s", name, m, s, c, ranking_chara_names[no]);
        draw_big_text_clipped(ranking_text, best_times_columns[i] + 4, y + 1, 3);
    }
}

/* VICTORY STREAK: the most wins in a row of each fighter. */
void draw_victory_streaks(unsigned char mode)
{
    NumberName *e;
    unsigned char i, no, n;
    unsigned short y;
    unsigned int wins;

    switch (mode) {
    case 0:
        e = chara_numbers;
        n = 4;
        break;
    case 1:
        e = chara_numbers + 4;
        n = 4;
        break;
    case 2:
        e = chara_numbers + 8;
        n = 5;
        break;
    }
    for (i = 0; i < n; i++, e++) {
        no = e->no;
        if ((no == 0xD) & (bookkeep.kuhn_found == 0))
            continue;
        if ((no == 0xE) & (bookkeep.delsol_found == 0))
            continue;
        wins = bookkeep.best_streak[no];
        y = i * 5 + 10;
        if (ranking_page_frame < 0x1E) {
            streak_columns[i] = i & 1
                ? 4 - (0x1E - ranking_page_frame) * 2 - (i - 1) / 2
                : 0x16 + (0x1E - ranking_page_frame) * 2 - i / 2;
        } else if (ranking_page_frame < 0x122) {
            streak_columns[i] = i & 1 ? 4 - (i - 1) / 2 : 0x16 - i / 2;
        } else if (ranking_page_frame < 0x140) {
            streak_columns[i] = i & 1
                ? 4 - (ranking_page_frame - 0x122) * 2 - (i - 1) / 2
                : 0x16 + (ranking_page_frame - 0x122) * 2 - i / 2;
        }
        draw_picture_clipped(0xA7, streak_columns[i], y, 0);
        if (wins <= 1)
            sprintf(ranking_text, "%s %3d WIN", ranking_chara_names[no], wins);
        else
            sprintf(ranking_text, "%s %3d WINS", ranking_chara_names[no], wins);
        draw_big_text_clipped(ranking_text, streak_columns[i] + 4, y + 1, 3);
    }
}

short survival_columns[] = {64, -64, 64, -64, 64, -64};

short streak_columns[] = {64, -64, 64, -64, 64, -64, 0, 0, 1920};

/* SURVIVAL MODE: the record of each fighter. */
void draw_survival_records(unsigned char mode)
{
    NumberName *e;
    unsigned char i, no, n;
    unsigned short y;
    unsigned int wins;
    char *name;

    switch (mode) {
    case 0:
        e = chara_numbers;
        n = 4;
        break;
    case 1:
        e = chara_numbers + 4;
        n = 4;
        break;
    case 2:
        e = chara_numbers + 8;
        n = 5;
        break;
    }
    for (i = 0; i < n; i++, e++) {
        no = e->no;
        if ((no == 0xD) & (bookkeep.kuhn_found == 0))
            continue;
        if ((no == 0xE) & (bookkeep.delsol_found == 0))
            continue;
        wins = survival_records[no].value;
        name = ((char *)survival_records[no].name);
        y = i * 5 + 10;
        if (ranking_page_frame < 0x1E) {
            survival_columns[i] = i & 1
                ? 4 - (0x1E - ranking_page_frame) * 2 - (i - 1) / 2
                : 0xE + (0x1E - ranking_page_frame) * 2 - i / 2;
        } else if (ranking_page_frame < 0x122) {
            survival_columns[i] = i & 1 ? 4 - (i - 1) / 2 : 0xE - i / 2;
        } else if (ranking_page_frame < 0x140) {
            survival_columns[i] = i & 1
                ? 4 - (ranking_page_frame - 0x122) * 2 - (i - 1) / 2
                : 0xE + (ranking_page_frame - 0x122) * 2 - i / 2;
        }
        draw_tiles_clipped(tiles_survival_row, 0x14, survival_columns[i], y);
        if (wins <= 1)
            sprintf(ranking_text, "%s %s%2d WIN", ranking_chara_names[no], name, wins);
        else
            sprintf(ranking_text, "%s %s%2d WINS", ranking_chara_names[no], name, wins);
        draw_big_text_clipped(ranking_text, survival_columns[i] + 4, y + 1, 3);
    }
}

/* Takes the light in 64 frames to what it is behind the pages of the attract mode: 1.0 direct and
   0.3 all around. The step for the fog's light lies at the beginning of the line of text of the
   rankings, which are only drawn once the light is done. */
void adv_dim_light(void)
{
    if (adv_page_time == 0)
        return;
    if (((unsigned int)mode_timer) == adv_page_time + 0x40) {
        adv_light_direct = light_direct;
        adv_light_ambient = light_ambient;
        adv_fog_ambient = fog_ambient;
        adv_light_direct_step = (1.0 - light_direct) / 64.0;
        adv_light_ambient_step = (0.3 - light_ambient) / 64.0;
        *(float *)ranking_text = (0.3 - fog_ambient) / 64.0;
    } else if (adv_page_time <= ((unsigned int)mode_timer) &&
        ((unsigned int)mode_timer) < adv_page_time + 0x40) {
        adv_light_direct += adv_light_direct_step;
        adv_light_ambient += adv_light_ambient_step;
        adv_fog_ambient += *(float *)ranking_text;
        light_set_direct(adv_light_direct);
        light_set_ambient(adv_light_ambient, adv_fog_ambient);
    } else if (((unsigned int)mode_timer) < adv_page_time) {
        light_set_direct(1.0);
        light_set_ambient(0.3, 0.3);
    }
}

/* The blinking PRESS START BUTTON. Nothing calls it. */
void draw_press_start(void)
{
    if ((frame_count & 0x1F) <= 0x18)
        draw_big_text("PRESS START BUTTON", 13, 42, 3);
    else
        draw_big_text("                  ", 13, 42, 3);
}
