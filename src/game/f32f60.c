/* FUNC 0x32F60 0x128 */
#include "ppc.h"

extern int models_block_addr, lods_block_addr;
extern void database_read_header(char *);
extern void database_read_models(unsigned int *, unsigned int);
extern void database_read_lods(int *, unsigned int);
extern void database_copy(int *, int *, unsigned int);

/* Loads a file of blocks (address, length, words): kind 0 takes the tables, below address 0x80000,
   kind 1 the nodes of the models, from 0x100000 on. Both go to the culling memory. */
void database_load(int *p, int kind)
{
    unsigned int a;
    unsigned int n;

    while (*p != -1) {
        LOAD_LE32_TO(a, p++);
        LOAD_LE32_TO(n, p++);
        if (kind == 0 && (unsigned int)a < 0x80000) {
            a -= 0x10;
            if (a == 0)
                database_read_header((char *)p);
            if (a == models_block_addr)
                database_read_models((unsigned int *)p, n);
            if (a == lods_block_addr)
                database_read_lods(p, n);
            database_copy((int *)(a | 0x8E000000), p, n);
        } else if (kind == 1 && (unsigned int)a >= 0x100000) {
            a |= 0x8C000000;
            database_copy((int *)a, p, n);
        }
        p += n;
    }
}
