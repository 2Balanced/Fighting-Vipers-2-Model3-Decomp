/* FUNC 0x593E4 0xD4 */
typedef struct {
    short type;            /* 0x00: 0-3, 4 ends the list */
    short index;           /* 0x02 */
    char body[0x18];       /* 0x04 */
} Rec;                     /* 0x1C */

extern Rec D_2765D4[];
extern void F_1FC0(void);
extern void F_2078(void *);
extern void F_201C(void);
extern void F_594B8(void *);
extern void F_59524(void *);
extern void F_595A8(void *);
extern void F_59624(void *);

void F_593E4(char *arg)
{
    char *base = arg + 0x6338;
    Rec *r;

    F_1FC0();
    for (r = D_2765D4; r->type != 4; r++) {
        F_2078(base + r->index * 0x30);
        switch (r->type) {
        case 0: F_594B8(r->body); break;
        case 1: F_59624(r->body); break;
        case 2: F_59524(r->body); break;
        case 3: F_595A8(r->body); break;
        }
    }
    F_201C();
}
