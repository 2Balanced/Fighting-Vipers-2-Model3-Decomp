/* FUNC 0x3AFB8 0x16C */
/* RODATA 0xA1190 */
typedef struct {
    char pad0[0x28];
    unsigned char x;               /* 0x28 */
    unsigned char y;               /* 0x29 */
    unsigned char w;               /* 0x2A */
} Win;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x30 - 4];
    int w30;                       /* 0x30 */
    int w34;                       /* 0x34 */
    int w38;                       /* 0x38 */
} Obj;

typedef struct {
    char pad0[0xC];
    Obj *obj;                      /* 0xC */
    int w10;
    char *name;                    /* 0x14 */
} Ent;                             /* 0x18 */

extern int D_75164;
extern Obj *D_8CEFC[][6];
extern Ent D_8CEF0[];
extern char *D_27436C[2];
extern unsigned char D_30EDCC[];
extern int F_3DD5C(char *, const char *, ...);
extern void F_3ACC8(char *, unsigned int);
extern void str_ncopy(char *, char *, int);
extern void draw_text(char *, unsigned char *, int, int, int, int);

void F_3AFB8(Win *p, int a, char *s)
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
        F_3DD5C(s + 2, "%s", D_8CEF0[i].name);
        F_3DD5C(buf, " %s %5d%5d%5d", t, o->w30, o->w38, o->w34);
        F_3ACC8(s, p->w);
        str_ncopy(s + 0xA, buf, p->w);
        F_3ACC8(s, p->w);
        draw_text(s + 1, D_30EDCC, p->x + 1, p->y + 4 + i, 0, 0);
    }
}
