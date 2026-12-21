/* FUNC 0x32DEC 0x44 */
#include "ppc.h"

extern int model_addresses[];
extern int model_count;

/* Notes the table of the models' addresses (model_addresses). */
void database_read_models(unsigned int *p, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        model_addresses[i] = LOAD_LE32(p + i) & 0xFFFFFF;
    model_count = n;
}
