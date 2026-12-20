/* FUNC 0x569A0 0xF8 */
#include "model.h"
#include "ppc.h"

extern void copy_word_block(void *, void *, int);
extern unsigned int D_580A18, D_580A1C;

/* Copies the nodes of a model and sets the addresses of its polygons to where they go. */
void relocate_nodes(ModelNode *a3, ModelNode *a4, int a5, int n)
{
    int i;
    unsigned int acc, x, res;

    acc = 0;
    for (i = 0; i < n; i++, a4++, a3++) {
        copy_word_block(a4, a3, 10);
        x = LOAD_LE32(&a4->polygons);
        D_580A18 = x;
        if (x & 0x1000000) {
            if (acc == 0)
                acc = x & 0xFFFFFF;
            res = x - acc + a5;
            D_580A1C = res;
            STORE_LE32(&a4->polygons, res);
        }
    }
}
