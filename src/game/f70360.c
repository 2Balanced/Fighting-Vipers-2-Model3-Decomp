/* FUNC 0x70360 0xB48 */
/* RODATA 0xB3F80 */
/* DATA 0x2928B8 */
#include "book.h"
#include "text.h"

static const TextLine vsTotal[2] = {
    { 0x1A, 3, "VS DIAGRAM" },
    { 2, 8, "CHARACTER  FIGHT   WIN  LOSE  DRAW    KO SKO_1 SKO_2 JUDGE" },
};
static const TextLine vsOne[2] = {
    { 0x12, 3, "VS DIAGRAM" },
    { 2, 8, "CHARACTER  FIGHT   WIN  LOSE  DRAW  RATIO" },
};
extern NumberName D_2927E4[];
extern Fights D_11F7E0[];
extern Bookkeeping D_11F024;
extern unsigned char text_layer[];
extern int irq_buttons_pressed;
extern signed char vs_diagram_cursor, vs_diagram_chara, test_page_no, test_page_cursor;
extern unsigned char sub_mode_request;
extern int mode_timer, D_2750B8;
extern void clear_text_layer(void);
void draw_vs_diagram_of(NumberName *);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);

char D_2928B8[4] = "\034";

/* A text in line n of a table that begins at y. */
static inline void put(char *s, int x, int y, int n)
{
    draw_text(s, text_layer, x, y + n, 0, 0);
}

/* The page VS DIAGRAM: all fighters. */
void draw_vs_diagram(void)
{
    char buf[0x100];
    signed char i, j;
    unsigned char no, y;
    int tn, ta, tb, t10, t0, t4, t8, tc;
    int n, a, b, w10, w0, w4, w8, wc;

    vs_diagram_chara = test_page_no;
    vs_diagram_cursor = test_page_cursor;
    if (vs_diagram_chara != 0) {
        clear_text_layer();
        draw_vs_diagram_of(&D_2927E4[vs_diagram_chara - 1]);
    } else {
        clear_text_layer();
        draw_text("SELECT WITH SERVICE BUTTON", text_layer, 0x12, 0x2D, 0, 0);
        draw_text("AND PRESS TEST BUTTON", text_layer, 0x14, 0x2E, 0, 0);
        for (i = 0; i < 2; i++)
            draw_text(vsTotal[i].text, text_layer, vsTotal[i].x, vsTotal[i].y, 0, 0);
        tn = ta = tb = t10 = t0 = t4 = t8 = tc = 0;
        for (i = 0; i < 13; i++) {
            no = D_2927E4[i].no;
            n = a = b = 0;
            for (j = 0; j < 13; j++) {
                n += D_11F7E0[no].fights[D_2927E4[j].no];
                a += D_11F7E0[no].won[D_2927E4[j].no];
                b += D_11F7E0[no].lost[D_2927E4[j].no];
            }
            w10 = D_11F7E0[no].draws;
            w0 = D_11F7E0[no].wins_ko;
            w4 = D_11F7E0[no].wins_sko1;
            w8 = D_11F7E0[no].wins_sko2;
            wc = D_11F7E0[no].wins_time;
            tn += n;
            ta += a;
            tb += b;
            t10 += w10;
            t0 += w0;
            t4 += w4;
            t8 += w8;
            tc += wc;
            switch (no) {
            case 0xD:
                if (D_11F024.kuhn_found != 0)
                    sprintf(buf, "%s  %5d %5d %5d %5d %5d %5d %5d %5d", D_2927E4[i].name, n, a, b, w10, w0,
                            w4, w8, wc);
                else
                    sprintf(buf, "");
                break;
            case 0xE:
                if (D_11F024.delsol_found != 0)
                    sprintf(buf, "%s  %5d %5d %5d %5d %5d %5d %5d %5d", D_2927E4[i].name, n, a, b, w10, w0,
                            w4, w8, wc);
                else
                    sprintf(buf, "");
                break;
            default:
                sprintf(buf, "%s  %5d %5d %5d %5d %5d %5d %5d %5d", D_2927E4[i].name, n, a, b, w10, w0, w4,
                        w8, wc);
                break;
            }
            put(buf, vsTotal[1].x + 2, vsTotal[1].y, i * 2 + 3);
        }
        sprintf(buf, "TOTAL    %5d %5d %5d %5d %5d %5d %5d %5d", tn, ta, tb, t10, t0, t4, t8, tc);
        put(buf, vsTotal[1].x + 2, vsTotal[1].y, 0x1E);
        put("EXIT", vsTotal[1].x + 2, vsTotal[1].y, 0x20);
        if (irq_buttons_pressed & 0x40525208) {
            vs_diagram_cursor++;
            if ((D_2927E4[vs_diagram_cursor].no == 0xD) & (D_11F024.kuhn_found == 0))
                vs_diagram_cursor++;
            if ((D_2927E4[vs_diagram_cursor].no == 0xE) & (D_11F024.delsol_found == 0))
                vs_diagram_cursor++;
            if (vs_diagram_cursor > 0xD)
                vs_diagram_cursor = 0;
        } else if (irq_buttons_pressed & 0xA4A400) {
            vs_diagram_cursor--;
            if ((D_2927E4[vs_diagram_cursor].no == 0xE) & (D_11F024.delsol_found == 0))
                vs_diagram_cursor--;
            if ((D_2927E4[vs_diagram_cursor].no == 0xD) & (D_11F024.kuhn_found == 0))
                vs_diagram_cursor--;
            if (vs_diagram_cursor < 0)
                vs_diagram_cursor = 0xD;
        } else if (irq_buttons_pressed & 0x80010104) {
            vs_diagram_chara = vs_diagram_cursor + 1;
            if (vs_diagram_cursor == 0xD) {
                vs_diagram_chara = 0;
                sub_mode_request = 0;
            }
        }
        if (vs_diagram_cursor == 0xD)
            y = vsTotal[1].y + 0x20;
        else
            y = vsTotal[1].y + (vs_diagram_cursor * 2 + 3);
        draw_text(D_2928B8, text_layer, vsTotal[1].x, y, 0, 0);
    }
    test_page_no = vs_diagram_chara;
    test_page_cursor = vs_diagram_cursor;
}

/* The page VS DIAGRAM for one fighter: the matches against each other one. */
void draw_vs_diagram_of(NumberName *c)
{
    char buf[0x100];
    signed char i;
    NumberName *p;
    unsigned int tn, tw, tl, tr, n, a, b, d;
    float x;

    draw_text("SELECT WITH SERVICE BUTTON", text_layer, 0x12, 0x2D, 0, 0);
    draw_text("AND PRESS TEST BUTTON", text_layer, 0x14, 0x2E, 0, 0);
    for (i = 0; i < 2; i++)
        draw_text(vsOne[i].text, text_layer, vsOne[i].x, vsOne[i].y, 0, 0);
    draw_text(c->name, text_layer, vsOne[0].x + 0xB, vsOne[0].y, 0, 0);
    tn = tw = tl = tr = 0;
    for (i = 0, p = D_2927E4; i < 13; i++, p++) {
        n = D_11F7E0[c->no].fights[p->no];
        a = D_11F7E0[c->no].won[p->no];
        b = D_11F7E0[c->no].lost[p->no];
        d = n - a - b;
        tn += n;
        tw += a;
        tl += b;
        tr += d;
        if (n != 0)
            x = (float)a * 100.0 / (float)n;
        else
            x = 0;
        switch (p->no) {
        case 0xD:
            if (D_11F024.kuhn_found != 0) {
                sprintf(buf, "%s  %5d %5d %5d %5d   %6.2f%%", p->name, n, a, b, d, x);
                put(buf, vsOne[1].x + 2, vsOne[1].y, i * 2 + 3);
            }
            break;
        case 0xE:
            if (D_11F024.delsol_found != 0) {
                sprintf(buf, "%s  %5d %5d %5d %5d   %6.2f%%", p->name, n, a, b, d, x);
                put(buf, vsOne[1].x + 2, vsOne[1].y, i * 2 + 3);
            }
            break;
        default:
            sprintf(buf, "%s  %5d %5d %5d %5d   %6.2f%%", p->name, n, a, b, d, x);
            put(buf, vsOne[1].x + 2, vsOne[1].y, i * 2 + 3);
            break;
        }
    }
    if (tn != 0)
        x = (float)tw * 100.0 / (float)tn;
    else
        x = 0;
    sprintf(buf, "TOTAL    %5d %5d %5d %5d   %6.2f%%", tn, tw, tl, tr, x);
    draw_text(buf, text_layer, vsOne[1].x + 2, vsOne[1].y + 0x1E, 0, 0);
    if (irq_buttons_pressed & 0x40525208) {
        vs_diagram_chara++;
        if ((D_2927E4[vs_diagram_chara - 1].no == 0xD) & (D_11F024.kuhn_found == 0))
            vs_diagram_chara++;
        if ((D_2927E4[vs_diagram_chara - 1].no == 0xE) & (D_11F024.delsol_found == 0))
            vs_diagram_chara++;
        if (vs_diagram_chara > 0xD)
            vs_diagram_chara = 1;
    } else if (irq_buttons_pressed & 0xA4A400) {
        vs_diagram_chara--;
        if (vs_diagram_chara <= 0)
            vs_diagram_chara = 0xD;
        if ((D_2927E4[vs_diagram_chara - 1].no == 0xE) & (D_11F024.delsol_found == 0))
            vs_diagram_chara--;
        if ((D_2927E4[vs_diagram_chara - 1].no == 0xD) & (D_11F024.kuhn_found == 0))
            vs_diagram_chara--;
    } else if (irq_buttons_pressed & 0x80010104) {
        vs_diagram_cursor = vs_diagram_chara - 1;
        vs_diagram_chara = 0;
    }
}

/* Sets the time to 64 frames, or 0 if no texture is waiting. Nothing calls it. */
void wait_for_textures_64(void)
{
    mode_timer = 0x40;
    if (D_2750B8 == 0)
        mode_timer = 0;
}
