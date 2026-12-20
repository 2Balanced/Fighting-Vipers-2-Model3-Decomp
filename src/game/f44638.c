/* FUNC 0x44638 0x9C */
/* RODATA 0xA14DC */
typedef struct {
    int state;       /* 0x0 */
    char pad[6];
    short idxA;      /* 0xA */
    short idxC;      /* 0xC */
} Cfg;

extern unsigned int D_591D14;

const short D_A14DC[] = {5094, 5095, 5096, 5089, 5090, 5091, 5092, 5097};

void F_44638(int unused, Cfg *cfg, short *tbl, int *out)
{
    int v = cfg->state;

    if (v < 0) {
        if (!(v & 0x8000000)) {
            *out = tbl[cfg->idxC];
            v &= 0x7FFFFFFF;
        } else {
            *out = D_A14DC[cfg->idxA >> 1];
            if (D_591D14 & 0x4000000)
                return;
            cfg->idxA++;
            if ((short)cfg->idxA > 15) {
                cfg->idxC = 1;
                cfg->idxA = 0;
                v &= 0x7FFFFFFF;
                v &= 0xF7FFFFFF;
            }
        }
    } else {
        *out = tbl[cfg->idxC];
    }
    cfg->state = v;
}
