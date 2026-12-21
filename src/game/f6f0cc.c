/* FUNC 0x6F0CC 0x294 */
/* RODATA 0xB3E50 */
#include "book.h"
#include "text.h"

extern const TextLine bookkeep_stage_lines[];
extern const char D_B3E38[];       /* "%6d" */
extern const char d_h_m_s_text[];       /* "%4dD %2dH %2dM %2dS" */
extern NameNumber stage_numbers[];
extern Bookkeeping bookkeep;
extern Clock time_parts;
extern unsigned char text_layer[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);
extern void split_time(unsigned int t);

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
    sprintf(buf, D_B3E38, bookkeep.games_1p);
    draw_text(buf, text_layer, bookkeep_stage_lines[0].x + 0x12, bookkeep_stage_lines[0].y, 0, 0);
    split_time(bookkeep.time_1p);
    sprintf(buf, d_h_m_s_text, time_parts.days, time_parts.hours, time_parts.minutes,
            time_parts.seconds);
    draw_text(buf, text_layer, bookkeep_stage_lines[2].x + 0x14, bookkeep_stage_lines[2].y, 0, 0);
    split_time(bookkeep.time_1p / bookkeep.games_1p);
    sprintf(buf, d_h_m_s_text, time_parts.days, time_parts.hours, time_parts.minutes,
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
    sprintf(buf, D_B3E38, sum);
    draw_text(buf, text_layer, bookkeep_stage_lines[1].x + 0x12, bookkeep_stage_lines[1].y, 0, 0);
}
