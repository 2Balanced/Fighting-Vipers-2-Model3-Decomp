/* FUNC 0x57D00 0x35C */
typedef struct {
    char pad0[0x28];
    short s28;                     /* 0x28 */
    char pad2A[0x9A - 0x2A];
    short s9A, s9C;                /* 0x9A */
    char pad9E[2];
} Chain;                           /* 0xA0 */

typedef struct {
    char pad0[8];
    signed char b8;                /* 0x8 */
    char pad9[0xB8 - 9];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0xF44 - 0xB9];
    int wF44;                      /* 0xF44 */
} Player;

extern Chain D_471C48[2][16];
extern char D_2766D0[], D_276720[], D_276738[], D_276750[], D_276954[], D_27696C[], D_2768CC[], D_2767F4[], D_276844[], D_2769BC[], D_276A60[], D_276AE8[];
extern short D_276B10[];
extern void F_5805C(Player *, Chain *, void *);
extern void F_592B8(Player *);
extern void F_224C0();

void F_57D00(Player *p)
{
    signed char no = p->b8;
    Chain *c;
    short t;

    switch (p->bB8) {
    case 1:
        F_5805C(p, &D_471C48[no][0], D_2766D0);
        F_224C0(&D_471C48[no][1]);
        break;
    case 2:
        F_5805C(p, &D_471C48[no][0], D_276720);
        F_5805C(p, &D_471C48[no][1], D_276738);
        F_5805C(p, &D_471C48[no][2], D_276750);
        break;
    case 11:
        F_5805C(p, &D_471C48[no][1], D_276954);
        F_5805C(p, &D_471C48[no][2], D_27696C);
        if (!(p->wF44 & 4)) {
            F_5805C(p, &D_471C48[no][0], D_2768CC);
            F_224C0(&D_471C48[no][3]);
            F_224C0(&D_471C48[no][4]);
            F_224C0(&D_471C48[no][5]);
            F_224C0(&D_471C48[no][6]);
        }
        if (!(p->wF44 & 8)) {
            F_224C0(&D_471C48[no][7]);
            F_224C0(&D_471C48[no][8]);
        }
        c = D_471C48[no];
        c[3].s9C += 8;
        c[4].s9C -= 8;
        t = c[4].s9A++;
        c[5].s9C = D_276B10[(t >> 3) & 7];
        c[6].s9C = D_276B10[(t >> 1) & 7];
        c[7].s9C = D_276B10[(t >> 2) & 7];
        c[8].s9C = D_276B10[t & 7];
        break;
    case 3:
        F_5805C(p, &D_471C48[no][0], D_2767F4);
        F_5805C(p, &D_471C48[no][1], D_276844);
        break;
    case 0:
        if (p->wF44 & 4)
            F_5805C(p, &D_471C48[no][0], D_2769BC);
        break;
    case 6:
        if (D_471C48[no][0].s28 != 0) {
            F_5805C(p, &D_471C48[no][0], D_276A60);
            F_5805C(p, &D_471C48[no][1], D_276AE8);
        }
        break;
    case 4:
        if (!(p->wF44 & 4))
            F_592B8(p);
        break;
    }
}
