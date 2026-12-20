/* FUNC 0x562BC 0x80 */
#include "ppc.h"

extern void wait_frame_part(void);
extern void F_333F4(int, unsigned int *, int);
extern void F_33518(int);
extern unsigned int D_798000[];

/* After wait_frame_part, takes a count word and then a list of words ended by -1
   from p, writes the list little-endian to D_798000 and hands it on to
   F_333F4 with the count and its length; then F_33518(2). */
void F_562BC(int *p)
{
    int n, i, v;
    unsigned int *q;

    wait_frame_part();
    n = *p++;
    q = D_798000;
    for (i = 0; (v = *p++) != -1; i++)
        STORE_LE32(q++, v);
    F_333F4(n, D_798000, i);
    F_33518(2);
}
