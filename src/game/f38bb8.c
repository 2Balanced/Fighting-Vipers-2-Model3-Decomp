/* FUNC 0x38BB8 0x3EC */
/* RODATA 0xA111C */
typedef struct {
    char pad0[0x68];
    short s68;                     /* 0x68 */
    char pad6A[0xB8 - 0x6A];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0xF44 - 0xB9];
    int wF44;                      /* 0xF44 */
} Player;

typedef struct {
    char pad0[0x20];
    short s20, s22;                /* 0x20 */
    char pad24[0x28 - 0x24];
    short s28, s2A;                /* 0x28 */
    unsigned char b2C, b2D, b2E, b2F, b30;    /* 0x2C */
    char pad31[0x35 - 0x31];
    unsigned char b35, b36;        /* 0x35 */
} Settings;

typedef struct {
    char pad0[0x30];
    int w30, w34;                  /* 0x30 */
} Book;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern Settings D_120520;
extern Book D_11F024;
extern Player *D_7511C, *D_75120, *D_581508, *D_58150C;
extern unsigned char D_580E30, D_580F00, D_581460, D_5814AB, D_581694, D_581695, D_581696, D_581697, D_5816BC, D_58FD98, D_58FD9A, D_58FD9F, D_58FDA0, D_58FDAA;
extern short D_5814D6;
extern int D_580C78, D_580C80, D_580E28, D_5813F0, D_581418, D_58141C, D_581420, D_581424, D_581428, D_58142C, D_58143C, D_5814B4, D_58FD4C, D_591D14;
extern float D_581138, D_58113C, D_5813E8, D_5813F8, D_5813FC, D_581400, D_5817F4;
extern int D_5900C8[], D_591D10[], D_8D11C[], D_FFDC5004[], D_FFF10000[];
extern char D_FFDF9800[];
extern int D_30E00C[], D_30E04C[], D_30E08C[];
extern int *D_58FD90, *D_58FDC4, *D_5900CC, *D_580E90;
extern void F_39090(void), irq_on(void), read_switches(void), bookkeep_load_all(void), bookkeep_empty(void), clock_init(void), security_start_check(void), sound_reset(void), F_390B0(void), F_504D4(void), F_559A8(void),
    F_3B294(void), F_39224(void), F_326AC(void), measure_frame(void), pmg_init(void), F_32B68(void), rand_seed(void), F_39218(void), F_3F858(void), F_67CB0(void), F_52D40(void), F_52DA0(void),
    F_52A10(void), coin_init(void), ramobj_reset(void), camera_load_defaults(void), end_frame(void), F_72DA0(void), F_71098(void), F_44980(void), F_38FA4(void), F_74994(void);
extern void F_55A3C(int, int, int, int), F_3277C(char *), F_330D0(char *, int), crom_bank(int), F_70EBC(unsigned char), fill_word_block(int *, int, int);
extern int F_74730(void);

void F_38BB8(void)
{
    int *p;

    D_580E30 = 0x6E;
    D_5813F0 = 0;
    D_58FDC4 = D_5900C8;
    D_5900CC = D_591D10;
    F_39090();
    irq_on();
    read_switches();
    bookkeep_load_all();
    bookkeep_empty();
    clock_init();
    security_start_check();
    sound_reset();
    F_390B0();
    F_504D4();
    F_559A8();
    F_55A3C(0x2E, 0, 0, -1);
    F_55A3C(0x35, 0, 0, -1);
    F_3B294();
    F_39224();
    F_326AC();
    D_580C80 = 0;
    F_3277C(D_FFDF9800);
    p = D_FFF10000;
    while (*++p != -1)
        F_330D0((char *)D_FFF10000 + *p, D_580C78);
    D_580E90 = D_FFDC5004;
    measure_frame();
    pmg_init();
    F_32B68();
    rand_seed();
    D_581138 = 0;
    D_58113C = 0;
    F_39218();
    D_591D14 = 0;
    D_5813E8 = 0.0040833335f;
    F_3F858();
    D_581508 = g;
    D_58150C = g2;
    g->bB8 = 1;
    g2->bB8 = 3;
    g->s68 = D_120520.s22;
    g2->s68 = D_120520.s22;
    D_58142C = D_120520.b2C;
    D_581428 = D_120520.b2E;
    D_58143C = D_11F024.w30;
    D_580E28 = D_11F024.w34;
    D_581418 = D_120520.b35 << 6;
    D_58141C = D_120520.b36 << 6;
    D_581420 = D_120520.s28 << 6;
    D_581424 = D_120520.s2A << 6;
    g->wF44 = 0;
    g2->wF44 = 0;
    F_67CB0();
    g = g2;
    F_67CB0();
    g = D_7511C;
    g2 = D_75120;
    F_52D40();
    F_52DA0();
    F_52A10();
    D_581694 = 0;
    D_581695 = 0;
    D_581696 = 0;
    D_581697 = 0;
    D_5814D6 = 0;
    D_5816BC = 0;
    D_58FDAA = 0;
    D_5814AB = 0;
    D_58FD9A = 0;
    D_58FD98 = 0;
    D_58FD4C = 0x80000000;
    D_5817F4 = 1.0f;
    coin_init();
    D_58FDA0 = 0xFF;
    D_58FD9F = 1;
    D_58FD90 = D_8D11C;
    D_5813FC = 0;
    D_5814B4 = 0;
    D_581460 = 6;
    D_5813F8 = 5.0f;
    D_581400 = 2.7f;
    if (D_120520.b30 != 0)
        D_5813F0 |= 4;
    ramobj_reset();
    crom_bank(3);
    camera_load_defaults();
    end_frame();
    F_72DA0();
    F_70EBC(0);
    F_71098();
    F_74730();
    fill_word_block(D_30E00C, 0x10, 0);
    fill_word_block(D_30E04C, 0x10, 0);
    fill_word_block(D_30E08C, 0x10, 0);
    g = D_7511C;
    g2 = D_75120;
    if (D_580F00 & 4)
        F_44980();
    for (;;) {
        F_38FA4();
        F_74994();
        end_frame();
    }
}
