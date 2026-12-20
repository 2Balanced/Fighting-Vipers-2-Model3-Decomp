/* FUNC 0x32DC0 0x2C */
#include "ppc.h"

extern unsigned int D_580C7C, D_580C84;

/* Notes where in the culling memory two tables of the models stand, from the first block of the
   file. */
void database_read_header(char *p)
{
    D_580C7C = (LOAD_LE32(p + 8) & 0x7FFFFF) << 2;
    D_580C84 = (LOAD_LE32(p + 0x5C) & 0x7FFFFF) << 2;
}
