/* FUNC 0x448FC 0x80 */
/* DATA 0x2748A0 */
typedef struct { int dummy; } Globals;
register Globals *g asm("r14");
register Globals *g2 asm("r15");

extern void F_56D78(unsigned char, int, char *, char *);
extern unsigned char D_580CAD;
extern short D_580CA8;
extern char D_2748AC[];
extern int D_7511C;
extern int D_75120;

int D_2748A0[] = {0};

void F_448FC(void)
{
    Globals *save_g;
    Globals *save_g2;

    save_g = g;
    g = (Globals *)D_7511C;
    save_g2 = g2;
    g2 = (Globals *)D_75120;

    F_56D78(D_580CAD, D_580CA8, D_2748A0, D_2748AC);

    g = save_g;
    g2 = save_g2;
}
