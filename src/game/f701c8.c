/* FUNC 0x701C8 0x198 */
typedef struct {
    int w0, w4, w8, wC;            /* 0x0 */
    int w10;                       /* 0x10 */
    int a14[16];                   /* 0x14 */
    int a54[16];                   /* 0x54 */
    int a94[16];                   /* 0x94 */
} Stat;                            /* 0xD4 */

typedef struct {
    char pad0[0xB8];
    unsigned char bB8;             /* 0xB8 */
} Player;

extern Player *D_7511C, *D_75120;
extern Stat D_11F7E0[];
extern unsigned char D_581452, D_581453, D_120554;
extern void bookkeep_save_vs_diagram(void);

void F_701C8(void)
{
    unsigned char a = D_7511C->bB8;
    unsigned char b = D_75120->bB8;
    int w, l;

    D_11F7E0[a].a14[b]++;
    D_11F7E0[b].a14[a]++;
    if (D_581453 == 2) {
        D_11F7E0[a].w10++;
        D_11F7E0[b].w10++;
    } else {
        if (D_581453 == 0) {
            w = a;
            l = b;
        } else {
            w = b;
            l = a;
        }
        D_11F7E0[w].a54[l]++;
        D_11F7E0[l].a94[w]++;
        switch (D_581452) {
        case 0:
            (D_11F7E0 + w)->w0 = D_11F7E0[w].w0 + 1;
            break;
        case 2:
            D_11F7E0[w].wC++;
            break;
        case 3:
            if (D_120554 != 0)
                D_11F7E0[w].w8++;
            else
                D_11F7E0[w].w4++;
            break;
        default:
            (D_11F7E0 + w)->w0 = D_11F7E0[w].w0 + 1;
            break;
        }
    }
    bookkeep_save_vs_diagram();
}
