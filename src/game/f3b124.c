/* FUNC 0x3B124 0x170 */
/* RODATA 0xA11A4 */
typedef struct {
    char pad0[0x28];
    unsigned char x;               /* 0x28 */
    unsigned char y;               /* 0x29 */
    unsigned char w;               /* 0x2A */
} Win;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x28 - 4];
    int w28;                       /* 0x28 */
    int w2C;                       /* 0x2C */
} Obj;

typedef struct {
    char pad0[0xC];
    int wC;                        /* 0xC */
    int w10;                       /* 0x10 */
    char *name;                    /* 0x14 */
} Ent;                             /* 0x18 */

extern int D_75164;
extern Obj *D_8CEFC[][6];
extern Ent D_8CEF0[];
extern char *D_27436C[2];
extern unsigned char D_30EDCC[];
extern char D_A1190[];
extern int F_3DD5C(char *, const char *, ...);
extern void F_3ACC8(char *, unsigned int);
extern void str_ncopy(char *, char *, int);
extern void draw_text(char *, unsigned char *, int, int, int, int);

void F_3B124(Win *p, int a, char *s)
{
    char buf[0x80];
    int i;
    Obj *o;
    char *t;

    for (i = 0; i < D_75164; i++) {
        o = D_8CEFC[i][0];
        if (o->w0 & 1)
            t = D_27436C[1];
        else
            t = D_27436C[0];
        F_3DD5C(s + 2, D_A1190, D_8CEF0[i].name);
        F_3DD5C(buf, " %s %6X %4X %6X %6X", t, D_8CEF0[i].wC, D_8CEF0[i].w10, o->w28, o->w2C);
        F_3ACC8(s, p->w);
        str_ncopy(s + 0xA, buf, p->w);
        F_3ACC8(s, p->w);
        draw_text(s + 1, D_30EDCC, p->x + 1, p->y + 4 + i, 0, 0);
    }
}
