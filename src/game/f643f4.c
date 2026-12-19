/* FUNC 0x643F4 0x80 */
typedef struct {
    char pad[0x1A75];
    unsigned char mode;      /* 0x1A75 */
} G15;

typedef struct {
    char pad[0xB8];
    unsigned char idx;       /* 0xB8 */
} G14;

register G15 *g15 asm("r15");
register G14 *g14 asm("r14");

extern unsigned short D_84CF8[];
extern unsigned short D_84D18[][4];
extern int F_6475C(void);
extern void F_64504(int, int);
extern void F_62FB8(void);

/* Calls F_64504 with a value for the object's idx: in modes 2, 5 and 6 from
   the one-per-idx table, otherwise from the four-per-idx table by F_6475C's
   low two bits; then F_62FB8. The mode test is a switch: its compare tree
   (2, then the range 5..6) is not what an if chain gives. */
void F_643F4(void)
{
    int v;

    switch (g15->mode) {
    case 2:
    case 5:
    case 6:
        v = D_84CF8[g14->idx];
        break;
    default:
        v = D_84D18[g14->idx][F_6475C() & 3];
        break;
    }
    F_64504(v, 0);
    F_62FB8();
}
