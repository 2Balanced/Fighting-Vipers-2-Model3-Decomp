/* FUNC 0x4601C 0xC8 */
typedef struct {
    char pad0[0x1A2C];
    unsigned short s1A2C;          /* 0x1A2C */
    char pad1A2E[0x1A70 - 0x1A2E];
    unsigned char b1A70;           /* 0x1A70 */
    char pad1A71[0x1A75 - 0x1A71];
    unsigned char b1A75;           /* 0x1A75 */
} Player;

register Player *p1 asm("r14");
register Player *p2 asm("r15");

extern void F_460E4(void);
extern void F_46124(void);

void F_4601C(int a, int b)
{
    if (a && b) {
        unsigned char x = p1->b1A70;
        unsigned char y = p2->b1A70;
        if (x > y)
            F_460E4();
        else if (x < y)
            F_46124();
        else {
            unsigned char u = p1->b1A75;
            unsigned char v = p2->b1A75;
            if (u == 3 && v != 3)
                F_460E4();
            else if (u != 3 && v == 3)
                F_46124();
            else {
                unsigned short s = p1->s1A2C;
                unsigned short t = p2->s1A2C;
                if (s < t)
                    F_460E4();
                else if (s > t)
                    F_46124();
                else {
                    F_460E4();
                    F_46124();
                }
            }
        }
    } else if (a) {
        F_460E4();
    } else if (b) {
        F_46124();
    }
}
