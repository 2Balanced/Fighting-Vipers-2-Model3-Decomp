/* FUNC 0x683B0 0xAC */
typedef struct {
    char pad[0x54];
    int flag;                    /* 0x54 */
    char pad2[0x70 - 0x58];
} Rec;

typedef struct {
    char pad[0xF44];
    int field_F44;               /* 0xF44 */
    Rec array[24];               /* 0xF48 */
} Globals;

register Globals *g asm("r14");

extern void F_6845C(void);
extern void sound_play_game(int);
extern void F_68A54(Rec *);
extern void F_68BF8(Rec *);
extern void F_68F10(Rec *);
extern void F_6900C(Rec *, signed char);

void F_683B0(void)
{
    signed char count;
    signed char i;
    Rec *p;

    count = 0;
    if (g->field_F44 & 0x30) {
        F_6845C();
        sound_play_game(0xA02E01);
    }
    p = &g->array[0];
    i = 23;
    do {
        if (p->flag & 1) {
            F_68A54(p);
            F_68BF8(p);
            F_68F10(p);
            F_6900C(p, count);
            count++;
        }
        p++;
    } while (i-- != 0U);
}
