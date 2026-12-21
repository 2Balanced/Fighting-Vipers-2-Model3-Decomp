/* FUNC 0x32DC0 0x2C */
#include "ppc.h"

extern unsigned int models_block_addr, lods_block_addr;

/* Notes where in the culling memory two tables of the models stand, from the first block of the
   file. */
void database_read_header(char *p)
{
    models_block_addr = (LOAD_LE32(p + 8) & 0x7FFFFF) << 2;
    lods_block_addr = (LOAD_LE32(p + 0x5C) & 0x7FFFFF) << 2;
}
