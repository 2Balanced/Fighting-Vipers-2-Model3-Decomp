/* FUNC 0x6D7E0 0x84 */
typedef struct {
    signed char a;
    signed char b;
    char pad[2];
    char *c;
} Rec;

extern void F_3B498(void);
extern void draw_text(char *, short *, int, int, int, int);
extern short D_30EDCC[];
extern Rec D_B2ADC[];

void F_6D7E0(void)
{
    unsigned char i;

    F_3B498();
    for (i = 0; i < 15; i++)
        draw_text(D_B2ADC[i].c, D_30EDCC, D_B2ADC[i].a, D_B2ADC[i].b, 0, 0);
}
