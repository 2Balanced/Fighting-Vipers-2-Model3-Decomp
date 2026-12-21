/* FUNC 0x6E8B8 0x13DC */
/* RODATA 0xB33B8 */
/* DATA 0x2927E0 */

/* Test mode: BOOKKEEPING */

#include "book.h"
#include "text.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char text_layer[], sub_mode_request, completed_timer;
extern signed char test_page_no, clear_cursor;
extern int irq_buttons_pressed;
extern Bookkeeping bookkeep;
extern Clock time_parts;
extern Settings bookkeep_assignment;

extern void clear_text_layer(void);
extern int sprintf(char *, const char *, ...);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern void init_bookkeep_assignment(void);
extern void save_bookkeep_assignment(void);
extern void init_bookkeep(void);

void draw_bookkeeping_coins(void);
void draw_bookkeeping_1p_times(void);
void draw_bookkeeping_stages(void);
void draw_bookkeeping_vs_times(void);
void draw_bookkeeping_choices(void);
void split_time(unsigned int t);
void split_match_time(unsigned int t);

/* Lines of the book-keeping pages

   Five pages: everything together, the games against the computer by their length and then by
   stage, the games against each other by their length, and the fighters. Places are in
   characters, column first. chara_numbers, the names of the fighters, also serves the diagram
   of wins (draw_vs_diagram_of). In stage_numbers the stages of 3-B and 4-B have changed
   places: in course (random.c) they are 11 and 10. */

char cursor_text_3[4] = "\034";

/* The fighters in the order of the page. */
NumberName chara_numbers[] = {
    {0, "  GRACE"},
    {1, "   BAHN"},
    {2, "  RAXEL"},
    {3, "  TOKIO"},
    {4, " SANMAN"},
    {5, "   JANE"},
    {6, "  HONEY"},
    {7, "  PICKY"},
    {8, " MAHLER"},
    {10, "CHARLIE"},
    {11, "    EMI"},
    {13, "   KUHN"},
    {14, " DELSOL"},
};

/* The titles of the five pages. */
const TextLine bookkeep_titles[] = {
    {23, 4, "GLOBAL DATA   "},
    {23, 4, "1P PLAY DATA 1"},
    {23, 4, "1P PLAY DATA 2"},
    {23, 4, "VS GAME DATA  "},
    {23, 4, "CHARACTER DATA"},
};

/* GLOBAL DATA: place and text of its lines. */
const TextLine bookkeep_global_lines[] = {
    {15, 8, " COIN CHUTE #1"},
    {15, 9, " COIN CHUTE #2"},
    {15, 10, "TOTAL COINS"},
    {15, 12, "   COIN CREDITS"},
    {15, 13, "SERVICE CREDITS"},
    {15, 14, "  TOTAL CREDITS"},
    {15, 16, "  1P PLAY TIME"},
    {15, 17, "  VS PLAY TIME"},
    {15, 18, "PLAY WAIT TIME"},
    {15, 19, "     PLAY TIME"},
    {15, 20, "    OTHER TIME"},
    {15, 21, "    TOTAL TIME"},
    {15, 23, "PLAY TIME RATIO"},
    {15, 25, "      1P GAME COUNT"},
    {15, 26, "CONTINUE GAME COUNT"},
    {15, 27, "      VS GAME COUNT"},
    {15, 28, "   TOTAL GAME COUNT"},
    {15, 30, "   1P TIME AVERAGE"},
    {15, 31, "   VS TIME AVERAGE"},
    {15, 32, "TOTAL TIME AVERAGE"},
};

/* 1P PLAY DATA 1: place and text of its lines. */
const TextLine bookkeep_1p_lines[] = {
    {15, 8, "1P GAME     COUNT"},
    {15, 9, "1P CLEAR    COUNT"},
    {15, 11, "1P PLAY TIME"},
    {15, 12, "1P PLAY TIME AVERAGE"},
    {5, 15, "    TIME    COUNT   CLEAR"},
    {34, 15, "    TIME    COUNT   CLEAR"},
    {5, 17, "0 ~ 0'30\""},
    {34, 17, "  ~ 1'00\""},
    {5, 18, "  ~ 1'30\""},
    {34, 18, "  ~ 2'00\""},
    {5, 19, "  ~ 2'30\""},
    {34, 19, "  ~ 3'00\""},
    {5, 20, "  ~ 3'30\""},
    {34, 20, "  ~ 4'00\""},
    {5, 21, "  ~ 4'30\""},
    {34, 21, "  ~ 5'00\""},
    {5, 22, "  ~ 5'30\""},
    {34, 22, "  ~ 6'00\""},
    {5, 23, "  ~ 6'30\""},
    {34, 23, "  ~ 7'00\""},
    {5, 24, "  ~ 7'30\""},
    {34, 24, "  ~ 8'00\""},
    {5, 25, "  ~ 8'30\""},
    {34, 25, "  ~ 9'00\""},
    {5, 26, "  ~ 9'30\""},
    {34, 26, "  ~10'00\""},
    {5, 27, "  ~10'30\""},
    {34, 27, "  ~11'00\""},
    {5, 28, "  ~11'30\""},
    {34, 28, "  ~12'00\""},
    {5, 29, "  ~12'30\""},
    {34, 29, "  ~13'00\""},
    {5, 30, "  ~13'30\""},
    {34, 30, "  ~14'00\""},
    {5, 31, "  ~14'30\""},
    {34, 31, "  ~15'00\""},
    {5, 32, "  ~15'30\""},
    {34, 32, "  ~ MAX"},
};

/* 1P PLAY DATA 2: place and text of its lines. The last one is the heading of the list of stages. */
const TextLine bookkeep_stage_lines[] = {
    {15, 8, "1P GAME     COUNT"},
    {15, 9, "1P CONTINUE COUNT"},
    {15, 11, "1P PLAY TIME"},
    {15, 12, "1P PLAY TIME AVERAGE"},
    {15, 15, "STAGE |  COUNT  CONTINUE"},
};

/* VS GAME DATA: place and text of its lines. */
const TextLine bookkeep_vs_lines[] = {
    {15, 8, "VS SET COUNT"},
    {15, 10, "VS SET TIME TOTAL"},
    {15, 11, "VS SET TIME AVERAGE"},
    {11, 15, "    TIME    COUNT"},
    {34, 15, "    TIME    COUNT"},
    {11, 17, "0 ~ 0'02\""},
    {34, 17, "  ~ 0'04\""},
    {11, 18, "  ~ 0'06\""},
    {34, 18, "  ~ 0'08\""},
    {11, 19, "  ~ 0'10\""},
    {34, 19, "  ~ 0'12\""},
    {11, 20, "  ~ 0'14\""},
    {34, 20, "  ~ 0'16\""},
    {11, 21, "  ~ 0'18\""},
    {34, 21, "  ~ 0'20\""},
    {11, 22, "  ~ 0'22\""},
    {34, 22, "  ~ 0'24\""},
    {11, 23, "  ~ 0'26\""},
    {34, 23, "  ~ 0'28\""},
    {11, 24, "  ~ 0'30\""},
    {34, 24, "  ~ 0'32\""},
    {11, 25, "  ~ 0'34\""},
    {34, 25, "  ~ 0'36\""},
    {11, 26, "  ~ 0'38\""},
    {34, 26, "  ~ 0'40\""},
    {11, 27, "  ~ 0'42\""},
    {34, 27, "  ~ 0'44\""},
    {11, 28, "  ~ 0'46\""},
    {34, 28, "  ~ 0'48\""},
    {11, 29, "  ~ 0'50\""},
    {34, 29, "  ~ 0'52\""},
    {11, 30, "  ~ 0'54\""},
    {34, 30, "  ~ 0'56\""},
    {11, 31, "  ~ 0'58\""},
    {34, 31, "  ~ 0'60\""},
    {11, 32, "  ~ 0'62\""},
    {34, 32, "  ~ MAX"},
};

/* CHARACTER DATA: place and text of its lines. */
const TextLine bookkeep_chara_lines[] = {
    {19, 8, ""},
    {10, 11, "               1P PLAY        VS PLAY"},
};

/* The stages in the order of the page, and the place of each in the book-keeping record. */
NameNumber stage_numbers[] = {
    {"1    ", 9},
    {"2    ", 1},
    {"3-A  ", 7},
    {"3-B  ", 10},
    {"4-A  ", 2},
    {"4-B  ", 11},
    {"5    ", 6},
    {"6-A  ", 12},
    {"6-B  ", 5},
    {"7-A  ", 8},
    {"7-B  ", 3},
    {"BONUS", 31},
    {"FINAL", 4},
};

char clear_cursor_text[4] = "\034";

/* The page BOOKKEEPING with its five parts. */
void draw_bookkeeping(void)
{
    char buf[0x100];
    signed char i = test_page_no;

    clear_text_layer();
    sprintf(buf, "BOOKKEEPING  %d/%d", i + 1, 5);
    draw_text(buf, text_layer, 0x17, 3, 0, 0);
    draw_text(bookkeep_titles[i].text, text_layer, bookkeep_titles[i].x, bookkeep_titles[i].y, 0, 0);
    switch (i) {
    case 0:
        draw_bookkeeping_coins();
        break;
    case 1:
        draw_bookkeeping_1p_times();
        break;
    case 2:
        draw_bookkeeping_stages();
        break;
    case 3:
        draw_bookkeeping_vs_times();
        break;
    case 4:
        draw_bookkeeping_choices();
        break;
    }
    draw_text("PRESS SERVICE BUTTON TO CONTINUE", text_layer, 0xF, 0x2D, 0, 0);
    draw_text("PRESS TEST    BUTTON TO EXIT    ", text_layer, 0xF, 0x2E, 0, 0);
    if (irq_buttons_pressed & 0x40525208)
        i++;
    else if (irq_buttons_pressed & 0xA4A400)
        i--;
    else if (irq_buttons_pressed & 0x80010104)
        sub_mode_request = 0;
    if (i < 0)
        i = 4;
    else if (i == 5)
        i = 0;
    test_page_no = i;
}

/* BOOKKEEPING, part 1: coins, credits, times and games. */
void draw_bookkeeping_coins(void)
{
    char buf[0x100];
    NameNumber *e = stage_numbers;
    signed char i, j;
    int n;
    float f;

    for (j = 0, n = 0; j < 13; j++, e++)
        n += bookkeep.continues[e->no];
    for (i = 0; i < 20; i++) {
        draw_text(bookkeep_global_lines[i].text, text_layer, bookkeep_global_lines[i].x,
                  bookkeep_global_lines[i].y, 0, 0);
        switch (i) {
        case 2:
            sprintf(buf, "%d", bookkeep.coins[0] + bookkeep.coins[1]);
            break;
        case 0:
            sprintf(buf, "%d", bookkeep.coins[0]);
            break;
        case 1:
            sprintf(buf, "%d", bookkeep.coins[1]);
            break;
        case 5:
            sprintf(buf, "%d", bookkeep.credits[0] + bookkeep.credits[1]);
            break;
        case 3:
            sprintf(buf, "%d", bookkeep.credits[0]);
            break;
        case 4:
            sprintf(buf, "%d", bookkeep.credits[1]);
            break;
        case 11:
            split_time(bookkeep.total_time);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 9:
            split_time(bookkeep.time_1p + bookkeep.time_vs + bookkeep.time_idle);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 6:
            split_time(bookkeep.time_1p);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 7:
            split_time(bookkeep.time_vs);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 8:
            split_time(bookkeep.time_idle);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 10:
            split_time(bookkeep.total_time - (bookkeep.time_1p + bookkeep.time_vs + bookkeep.time_idle));
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 12:
            if (bookkeep.total_time != 0)
                f = (float)((bookkeep.time_1p + bookkeep.time_vs + bookkeep.time_idle) * 100)
                    / (float)bookkeep.total_time;
            else
                f = 0;
            sprintf(buf, "%5.2f%%", f);
            break;
        case 16:
            sprintf(buf, "%d", bookkeep.games_1p + bookkeep.games_vs + n);
            break;
        case 13:
            sprintf(buf, "%d", bookkeep.games_1p);
            break;
        case 14:
            sprintf(buf, "%d", n);
            break;
        case 15:
            sprintf(buf, "%d", bookkeep.games_vs);
            break;
        case 19:
            split_time((bookkeep.time_1p + bookkeep.time_vs) / (bookkeep.games_1p + bookkeep.games_vs));
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 17:
            split_time(bookkeep.time_1p / bookkeep.games_1p);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        case 18:
            split_time(bookkeep.time_vs / bookkeep.games_vs);
            sprintf(buf, "%dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
                    time_parts.seconds);
            break;
        default:
            sprintf(buf, "");
            break;
        }
        draw_text(buf, text_layer, 0x28, bookkeep_global_lines[i].y, 0, 0);
    }
}

/* BOOKKEEPING, part 2: the games against the computer and how many of them were won, by how long
   they took. */
void draw_bookkeeping_1p_times(void)
{
    char buf[0x100];
    unsigned char i;
    int n;
    Bookkeeping *b = &bookkeep;

    for (i = 0; i < 16; i++) {
        int row = i * 2;

        n = b->won_by_time[row] + b->won_by_time[row + 1];
        sprintf(buf, "%6d  %6d               %6d  %6d", b->games_by_time[row], b->won_by_time[row],
                b->games_by_time[row + 1], b->won_by_time[row + 1]);
        draw_text(buf, text_layer, bookkeep_1p_lines[6].x + 0xB, bookkeep_1p_lines[row + 6].y, 0, 0);
    }
    for (i = 0; i < 0x26; i++)
        draw_text(bookkeep_1p_lines[i].text, text_layer, bookkeep_1p_lines[i].x, bookkeep_1p_lines[i].y, 0,
                  0);
    sprintf(buf, "%6d", bookkeep.games_1p);
    draw_text(buf, text_layer, bookkeep_1p_lines[0].x + 0x12, bookkeep_1p_lines[0].y, 0, 0);
    sprintf(buf, "%6d", n);
    draw_text(buf, text_layer, bookkeep_1p_lines[1].x + 0x12, bookkeep_1p_lines[1].y, 0, 0);
    split_time(bookkeep.time_1p);
    sprintf(buf, "%4dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
            time_parts.seconds);
    draw_text(buf, text_layer, bookkeep_1p_lines[2].x + 0x14, bookkeep_1p_lines[2].y, 0, 0);
    split_time(bookkeep.time_1p / bookkeep.games_1p);
    sprintf(buf, "%4dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
            time_parts.seconds);
    draw_text(buf, text_layer, bookkeep_1p_lines[3].x + 0x14, bookkeep_1p_lines[3].y, 0, 0);
}

/* BOOKKEEPING, part 3: how often each stage was played, and how often the player went on there. */
void draw_bookkeeping_stages(void)
{
    char buf[0x100];
    signed char i;
    int sum, y, row;
    NameNumber *e;

    for (i = 0; i <= 4; i++)
        draw_text(bookkeep_stage_lines[i].text, text_layer, bookkeep_stage_lines[i].x,
                  bookkeep_stage_lines[i].y, 0, 0);
    sprintf(buf, "%6d", bookkeep.games_1p);
    draw_text(buf, text_layer, bookkeep_stage_lines[0].x + 0x12, bookkeep_stage_lines[0].y, 0, 0);
    split_time(bookkeep.time_1p);
    sprintf(buf, "%4dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
            time_parts.seconds);
    draw_text(buf, text_layer, bookkeep_stage_lines[2].x + 0x14, bookkeep_stage_lines[2].y, 0, 0);
    split_time(bookkeep.time_1p / bookkeep.games_1p);
    sprintf(buf, "%4dD %2dH %2dM %2dS", time_parts.days, time_parts.hours, time_parts.minutes,
            time_parts.seconds);
    draw_text(buf, text_layer, bookkeep_stage_lines[3].x + 0x14, bookkeep_stage_lines[3].y, 0, 0);
    sum = 0;
    for (i = 0, e = stage_numbers; i <= 0xC; i++, e++) {
        sum += bookkeep.continues[e->no];
        sprintf(buf, " %s  %6d    %6d", e->name, bookkeep.stages[e->no], bookkeep.continues[e->no]);
        y = bookkeep_stage_lines[4].y;
        row = i + 2;
        draw_text(buf, text_layer, bookkeep_stage_lines[4].x, y + row, 0, 0);
    }
    sprintf(buf, "%6d", sum);
    draw_text(buf, text_layer, bookkeep_stage_lines[1].x + 0x12, bookkeep_stage_lines[1].y, 0, 0);
}

/* BOOKKEEPING, part 4: the fights between two players, by how long they took. */
void draw_bookkeeping_vs_times(void)
{
    char buf[0x100];
    signed char i;
    unsigned int sum;

    for (i = 0; i <= 0x24; i++)
        draw_text(bookkeep_vs_lines[i].text, text_layer, bookkeep_vs_lines[i].x, bookkeep_vs_lines[i].y, 0,
                  0);
    sum = 0;
    split_match_time(bookkeep.total);
    sprintf(buf, "%8d' %2d\" %2d", time_parts.days, time_parts.hours, time_parts.minutes);
    draw_text(buf, text_layer, bookkeep_vs_lines[1].x + 0x14, bookkeep_vs_lines[1].y, 0, 0);
    for (i = 0; i <= 0x1F; i++) {
        sum += bookkeep.round_times[i];
        sprintf(buf, "%6d", bookkeep.round_times[i]);
        draw_text(buf, text_layer, bookkeep_vs_lines[i + 5].x + 0xB, bookkeep_vs_lines[i + 5].y, 0, 0);
    }
    sprintf(buf, "%6d", sum);
    draw_text(buf, text_layer, bookkeep_vs_lines[0].x + 0x16, bookkeep_vs_lines[0].y, 0, 0);
    split_match_time(bookkeep.total / sum);
    sprintf(buf, "%8d' %2d\" %2d", time_parts.days, time_parts.hours, time_parts.minutes);
    draw_text(buf, text_layer, bookkeep_vs_lines[2].x + 0x14, bookkeep_vs_lines[2].y, 0, 0);
}

/* Writes a text n lines below (x, y). */
static inline void put(char *s, int x, int y, int n)
{
    draw_text(s, text_layer, x, y + n, 0, 0);
}

/* BOOKKEEPING, part 5: the share of each fighter, against the computer and between two. */
void draw_bookkeeping_choices(void)
{
    char buf[0x100];
    unsigned char i;
    NumberName *p;
    unsigned int total, total2, n, n2;
    float x, y, ft, ft2;

    total2 = 0;
    total = 0;
    for (i = 0; i < 2; i++)
        draw_text(bookkeep_chara_lines[i].text, text_layer, bookkeep_chara_lines[i].x,
                  bookkeep_chara_lines[i].y, 0, 0);
    for (p = chara_numbers, i = 0; i < 13; i++, p++) {
        total += bookkeep.chosen_1p[p->no];
        total2 += bookkeep.chosen_vs[p->no];
    }
    ft = total;
    ft2 = total2;
    for (p = chara_numbers, i = 0; i < 13; i++, p++) {
        n = bookkeep.chosen_1p[p->no];
        n2 = bookkeep.chosen_vs[p->no];
        if (total != 0)
            x = n * 100.0f / ft;
        else
            x = 0;
        if (total2 != 0)
            y = n2 * 100.0f / ft2;
        else
            y = 0;
        switch (p->no) {
        case 0xD:
            if (bookkeep.kuhn_found != 0) {
                sprintf(buf, "%s    %5d %6.2f%%  %5d %6.2f%%", p->name, n, x, n2, y);
                put(buf, bookkeep_chara_lines[1].x, bookkeep_chara_lines[1].y, i * 2 + 2);
            }
            break;
        case 0xE:
            if (bookkeep.delsol_found != 0) {
                sprintf(buf, "%s    %5d %6.2f%%  %5d %6.2f%%", p->name, n, x, n2, y);
                put(buf, bookkeep_chara_lines[1].x, bookkeep_chara_lines[1].y, i * 2 + 2);
            }
            break;
        default:
            sprintf(buf, "%s    %5d %6.2f%%  %5d %6.2f%%", p->name, n, x, n2, y);
            put(buf, bookkeep_chara_lines[1].x, bookkeep_chara_lines[1].y, i * 2 + 2);
            break;
        }
    }
}

/* Lines of the screen that clears the battery memory */

/* Place and text of the lines. The cursor stands at the second or the third. */
const TextLine backup_clear_lines[] = {
    {23, 3, "BACKUP DATA CLEAR"},
    {25, 22, "YES(CLEAR)"},
    {25, 24, "NO (CANCEL)"},
    {16, 45, "PRESS SERVICE BUTTON TO SELECT"},
    {20, 46, "AND PRESS TEST BUTTON"},
};

/* Place and text of the lines. The cursor stands at the second or the third. */
const TextLine all_initialize_lines[] = {
    {23, 3, "ALL INITIALIZE"},
    {25, 22, "YES(INITIAL)"},
    {25, 24, "NO (CANCEL)"},
    {16, 45, "PRESS SERVICE BUTTON TO SELECT"},
    {20, 46, "AND PRESS TEST BUTTON"},
};

/* Splits a time in frames into days, hours, minutes and seconds. */
void split_time(unsigned int t)
{
    time_parts.days = t / 4924800;
    time_parts.hours = (t / 205200) % 24;
    time_parts.minutes = (t / 3420) % 60;
    time_parts.seconds = (t / 57) % 60;
}

/* Splits a count of 1/64 s ticks into minutes, seconds and ticks. */
void split_match_time(unsigned int t)
{
    time_parts.days = t / 3840 % 60;
    time_parts.hours = (t >> 6) % 60;
    time_parts.minutes = t & 0x3F;
}

/* Opens the page that clears the bookkeeping; the cursor is on NO. */
void open_bookkeeping_clear(void)
{
    clear_cursor = 1;
    completed_timer = 0;
    sub_mode_request = 0x1B;
}

/* Opens the page ALL INITIALIZE; the cursor is on NO. */
void open_all_initialize(void)
{
    clear_cursor = 1;
    completed_timer = 0;
    sub_mode_request = 0x1D;
}

/* The page BACKUP DATA CLEAR: clears the bookkeeping on YES. */
void draw_bookkeeping_clear(void)
{
    unsigned char i;

    clear_text_layer();
    if (completed_timer != 0) {
        draw_text("COMPLETED", text_layer, 0x19, 0x16, 0, 0);
        if (completed_timer == 1)
            sub_mode_request = 0;
        completed_timer--;
        return;
    }
    for (i = 0; i < 5; i++)
        draw_text(backup_clear_lines[i].text, text_layer, backup_clear_lines[i].x, backup_clear_lines[i].y, 0,
                  0);
    if (irq_buttons_pressed & 0x40F6F608)
        clear_cursor ^= 1;
    draw_text(clear_cursor_text, text_layer, 0x14, backup_clear_lines[clear_cursor + 1].y, 0, 0);
    if (irq_buttons_pressed & 0x80010104) {
        if (clear_cursor != 0)
            sub_mode_request = 0;
        else {
            init_bookkeep();
            completed_timer = 0x40;
        }
    }
}

/* The page ALL INITIALIZE: on YES all options become the ones from the factory, except the
   country. */
void draw_all_initialize(void)
{
    unsigned char i;

    clear_text_layer();
    if (completed_timer != 0) {
        draw_text("COMPLETED", text_layer, 0x19, 0x16, 0, 0);
        if (completed_timer == 1)
            sub_mode_request = 0;
        completed_timer--;
        return;
    }
    for (i = 0; i < 5; i++)
        draw_text(all_initialize_lines[i].text, text_layer, all_initialize_lines[i].x,
                  all_initialize_lines[i].y, 0, 0);
    if (irq_buttons_pressed & 0x40F6F608)
        clear_cursor ^= 1;
    draw_text(clear_cursor_text, text_layer, 0x14, all_initialize_lines[clear_cursor + 1].y, 0, 0);
    if (irq_buttons_pressed & 0x80010104) {
        if (clear_cursor != 0)
            sub_mode_request = 0;
        else {
            unsigned char r = bookkeep_assignment.country;

            init_bookkeep_assignment();
            completed_timer = 0x40;
            bookkeep_assignment.country = r;
            save_bookkeep_assignment();
        }
    }
}
