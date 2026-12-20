/* FUNC 0x4F61C 0xC30 */
/* RODATA 0xA22F8 */
/* DATA 0x274A30 */
/* Test mode viewers (characters, pictures) and the saving and restoring of the lights. One source
   file in the original: F_5012C's constants follow F_4FAA0's string in one .rodata pool that is
   8-aligned from F_4F61C's first constant at 0xA22F8. */
typedef struct {
    float x, y, z;
} Vec;                             /* 0xC */

typedef struct {
    char pad0[0x10];
    Vec pos;                       /* 0x10 */
    char pad1C[0xB8 - 0x1C];
    unsigned char bB8, bB9;        /* 0xB8 */
    char padBA[0x1AE - 0xBA];
    short s1AE;                    /* 0x1AE */
} Player;

typedef struct {
    char pad0[0x28];
    unsigned char x, y, w, h;      /* 0x28 */
} Win;

typedef struct {
    int held, pressed;             /* 0x0 */
} Pad;

typedef struct {
    short w, h;                    /* 0x0: the character numbers follow */
} Img;

typedef struct {
    Img *img;                      /* 0x0 */
    int pal;                       /* 0x4 */
} Pic;                             /* 0x8 */

typedef void (*Fn)(void);

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned int D_71B200;
extern float D_581468, D_58146C, D_581470;
extern int D_115754, D_115758, D_11575C, D_115760;
extern Pad D_3179CC;
extern int *D_FFDE0000;                 /* number of pictures */
extern Pic D_FFDE0004[];
extern int D_FFDE0008[][2];              /* the same table from its first palette number on */
extern short D_3131CC[];
extern unsigned short D_30EDCC[];
extern Player *D_7511C, *D_75120;
extern unsigned char D_580CB8, D_580CBA, D_580CE0, D_580CE8;
extern short D_580CC2, D_580CD2;
extern Vec D_317A04, D_317A10;
extern unsigned char D_58FD9F;
extern Fn D_8D118[];
extern Fn D_58FD90;

/* the lights in use ... */
extern unsigned short D_5813F4, D_5813F6;
extern float D_5810FC, D_581100, D_581104, D_581108, D_581134, D_58114C, D_581150, D_581154, D_581158;
extern int D_581140, D_581144, D_581148;
extern int D_5810C0;
/* ... their copy ... */
extern unsigned short D_580CD0, D_580CC8;
extern float D_580CB4, D_580CBC, D_580CC4, D_580CCC, D_580CD8, D_580CDC, D_580CE4, D_580CEC, D_580CF0;
extern unsigned char D_580CD4, D_580CC0, D_580CBB;
/* ... and the values set in the test menu */
extern int D_580EC0, D_580EC4, D_580EC8, D_580ECC, D_580ED0, D_580ED4, D_580ED8, D_580EDC;

extern int F_3DD5C(char *, const char *, ...);
extern void draw_text(char *, unsigned short *, int, int, int, int);
extern void load_tileset();
extern int F_55A3C(int, int, int, int);
extern int F_5633C(int, int, int);
extern void F_440A0(signed char, float, float, float, short);
extern void F_3F874(void);
extern void F_44138(unsigned char);
extern void stage_restart(void), stage_start_round(void), load_stage_record(void), draw_model_1288(void);
extern void F_5024C(unsigned short, unsigned short, int);

int D_274A30 = 0;
int D_274A34 = 0;
int D_274A38 = 0;
int D_274A3C = 0;

void F_4F61C(void)
{
    D_71B200 |= 0x8000;
    D_581468 = 0.0f;
    D_58146C = -4.0f;
    D_581470 = -12.0f;
}

void F_4F66C(void)
{
    F_55A3C(D_115758, 0, 0, D_11575C);
}

int F_4F6A4(void)
{
    return F_5633C(D_115758, D_11575C, D_115754);
}

void F_4F6DC(void)
{
    D_274A30 = 0;
}

void F_4F6EC(void)
{
    int v = D_3179CC.held;

    if (v & 0xF0)
        return;
    if (v & 0x200)
        D_274A30++;
    if (v & 0x100)
        D_274A30--;
}

/* Character viewer: 16 characters a line, each line headed by its first number. */
void F_4F730(Win *p)
{
    char buf[16];
    int n = D_274A30 << 4;
    unsigned short *dst, *q;
    int i, j, pos;

    pos = (p->y + 2) * 64 + 1;
    pos += p->x;
    dst = &D_30EDCC[pos];
    for (i = 0; i < p->h; i++, dst += 64) {
        F_3DD5C(buf, "%04x", n & 0xFFFF);
        draw_text(buf, D_30EDCC, p->x + 1, p->y + i + 2, 0, 0);
        q = dst + 5;
        for (j = 0; j < 16; j++)
            *q++ = n++;
    }
}

void F_4F838(void)
{
    D_274A34 = 0;
    D_274A38 = 0;
    D_274A3C = 0;
    load_tileset(1, 0x200);
}

/* Picture viewer, input: the stick scrolls, with the button held it picks the picture. */
void F_4F880(Win *v)
{
    int n, w, h;

    if (!(D_3179CC.held & 0xF0)) {
        if (D_3179CC.held & 0x200)
            D_274A3C++;
        if (D_3179CC.held & 0x100)
            D_274A3C--;
        if (D_3179CC.held & 0x800)
            D_274A38++;
        if (D_3179CC.held & 0x400)
            D_274A38--;
    }
    n = *D_FFDE0000;
    if (D_3179CC.held & 0x20) {
        if (D_3179CC.pressed & 0xF00) {
            if (D_3179CC.pressed & 0x200)
                D_274A34 += 10;
            if (D_3179CC.pressed & 0x100)
                D_274A34 -= 10;
            if (D_3179CC.pressed & 0x800)
                D_274A34--;
            if (D_3179CC.pressed & 0x400)
                D_274A34++;
            if (D_274A34 >= n)
                D_274A34 = 0;
            if (D_274A34 < 0)
                D_274A34 = n - 1;
            load_tileset(D_FFDE0008[D_274A34][0], 0x200);
        }
    }
    w = D_FFDE0004[D_274A34].img->w;
    h = D_FFDE0004[D_274A34].img->h;
    if (D_274A38 < 0)
        D_274A38 = 0;
    if (D_274A3C < 0)
        D_274A3C = 0;
    if (D_274A38 > w - v->w)
        D_274A38 = w - v->w;
    if (D_274A3C > h - v->h)
        D_274A3C = h - v->h;
    if (w < v->w)
        D_274A38 = 0;
    if (h < v->h)
        D_274A3C = 0;
}

/* Picture viewer, output: the part of the picture that fits the window, the rest blank. */
void F_4FAA0(Win *p)
{
    char buf[16];
    int pos;
    unsigned short *dst;
    int pal;
    unsigned short *src, *s, *d;
    int x, y, w, h, n, ih;

    pos = (p->y + 2) * 64 + 1;
    pos += p->x;
    dst = D_30EDCC + pos;
    pal = D_3131CC[D_FFDE0004[D_274A34].pal] << 4;
    F_3DD5C(buf, "%02d", D_274A34);
    draw_text(buf, D_30EDCC, p->x + 0x19, p->y + 1, 0, 0);
    src = (unsigned short *)D_FFDE0004[D_274A34].img;
    n = *src++;
    ih = *src++;
    h = ih < p->h ? ih : p->h;
    w = n < p->w ? n : p->w;
    src += D_274A3C * n + D_274A38;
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
void F_4FCE8(void)
{
    D_580CB8 = D_7511C->bB8;
    D_580CE0 = D_7511C->bB9;
    D_580CC2 = D_7511C->s1AE;
    D_317A10.x = D_7511C->pos.x;
    D_317A10.y = D_7511C->pos.y;
    D_317A10.z = D_7511C->pos.z;

    D_580CBA = D_75120->bB8;
    D_580CE8 = D_75120->bB9;
    D_580CD2 = D_75120->s1AE;
    D_317A04.x = D_75120->pos.x;
    D_317A04.y = D_75120->pos.y;
    D_317A04.z = D_75120->pos.z;
}

/* Sets a player up again whose character or colour is no longer the remembered one. */
void F_4FD84(void)
{
    if (D_580CB8 != D_7511C->bB8 || D_580CE0 != D_7511C->bB9) {
        F_440A0(0, D_317A10.x, D_317A10.y, D_317A10.z, D_580CC2);
        g = D_7511C;
        g2 = D_75120;
        cur = D_7511C;
        F_3F874();
        F_44138(0);
    }
    if (D_580CBA != D_75120->bB8 || D_580CE8 != D_75120->bB9) {
        F_440A0(1, D_317A04.x, D_317A04.y, D_317A04.z, D_580CD2);
        g = D_75120;
        g2 = D_7511C;
        cur = D_75120;
        F_3F874();
        F_44138(1);
    }
    F_4FCE8();
}

void F_4FE8C(void)
{
    D_274A30++;
}

void F_4FEA0(void)
{
    D_274A30 = 0;
}

void F_4FEB0(void)
{
    D_58FD90 = D_8D118[D_58FD9F];
    stage_restart();
    stage_start_round();
    load_stage_record();
}

/* Copies the lights in use. */
void F_4FEF8(void)
{
    D_580CD0 = D_5813F4;
    D_580CC8 = D_5813F6;
    D_580CC4 = D_581100;
    D_580CD8 = D_581104;
    D_580CB4 = D_581108;
    D_580CE4 = D_5810FC;
    D_580CCC = D_581134;
    D_580CD4 = D_581140;
    D_580CC0 = D_581144;
    D_580CBB = D_581148;
    D_580CEC = D_581158;
    D_580CDC = D_58114C;
    D_580CF0 = D_581150;
    D_580CBC = D_581154;
}

/* Puts the copy back. D_5810FC and D_581134 come back swapped: that is how the original has it. */
void F_4FFDC(void)
{
    D_5813F4 = D_580CD0;
    D_5813F6 = D_580CC8;
    D_581100 = D_580CC4;
    D_581104 = D_580CD8;
    D_581108 = D_580CB4;
    D_5810FC = D_580CCC;
    D_581134 = D_580CE4;
    D_581140 = D_580CD4;
    D_581144 = D_580CC0;
    D_581148 = D_580CBB;
    D_581158 = D_580CEC;
    D_58114C = D_580CDC;
    D_581150 = D_580CF0;
    D_581154 = D_580CBC;
    D_5810C0 |= D_115760;
}

void F_500D8(void)
{
    F_5024C(D_5813F4, D_5813F6, 0);
    D_5810C0 |= D_115760;
    F_4FEB0();
    draw_model_1288();
}

/* Takes the lights from the values set in the test menu. */
void F_5012C(void)
{
    D_5810FC = (float)D_580EC8 / 255.0f;
    D_581134 = (float)D_580ECC / 255.0f;
    D_581158 = (float)D_580ED0 / 255.0f;
    D_5813F4 = D_580EC0 * 257;
    D_5813F6 = D_580EC4 * 257;
    D_581140 = D_580ED4;
    D_581144 = D_580ED8;
    D_581148 = D_580EDC;
    F_500D8();
}
