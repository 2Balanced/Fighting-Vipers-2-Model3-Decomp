/* FUNC 0x569A0 0xF8 */
#include "ppc.h"

typedef struct {
    char pad[0x1C];
    unsigned int val;   /* 0x1C */
    char pad2[0x8];
} Rec;                  /* 0x28 bytes */

extern void copy_word_block(void *, void *, int);
extern unsigned int D_580A18, D_580A1C;

void F_569A0(Rec *a3, Rec *a4, int a5, int n)
{
    int i;
    unsigned int acc, x, res;

    acc = 0;
    for (i = 0; i < n; i++, a4++, a3++) {
        copy_word_block(a4, a3, 10);
        x = LOAD_LE32(&a4->val);
        D_580A18 = x;
        if (x & 0x1000000) {
            if (acc == 0)
                acc = x & 0xFFFFFF;
            res = x - acc + a5;
            D_580A1C = res;
            STORE_LE32(&a4->val, res);
        }
    }
}
