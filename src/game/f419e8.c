/* FUNC 0x419E8 0x6C */
typedef struct {
    char pad[3];
    unsigned char c;
} Rec;

typedef struct {
    char pad[0x604A];
    unsigned short score;              /* 0x604A */
    char pad2[0x6056 - 0x604C];
    unsigned char counter;             /* 0x6056 */
} Globals;

register Globals *g asm("r14");

extern void F_43E84(unsigned char);

void F_419E8(int a, int b, Rec **pp)
{
    Rec *p = *pp;
    unsigned char c;

    g->counter++;
    c = p->c;
    g->score += c;
    p++;
    F_43E84(c);
    *pp = p;
}
