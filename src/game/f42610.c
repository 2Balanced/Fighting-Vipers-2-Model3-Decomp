/* FUNC 0x42610 0x60 */
typedef struct {
    char pad0[3];
    unsigned char kind;      /* 0x3 */
    char pad1[2];
    short val;               /* 0x6 */
    char buf[12];            /* 0x8 */
    char buf2[12];           /* 0x14 */
} Rec;
extern void F_56D78(int, int, char *, char *);

void F_42610(int a, int b, Rec **pp)
{
    Rec *r = *pp;

    F_56D78(r->kind, r->val, r->buf, r->buf2);
    r++;
    *pp = r;
}
