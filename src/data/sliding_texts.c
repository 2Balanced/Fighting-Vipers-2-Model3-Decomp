/* DATA 0x279640 */
/* Texts that slide in from both sides

   D_279641 is 0 while they come in, 1 while they stand, 2 while they leave. D_279642 has the
   columns of both; they start outside the screen. */

typedef struct {
    short l, r;                    /* 0x0 */
} Pos;

unsigned char D_279640 = 0;

unsigned char D_279641 = 0;

Pos D_279642 = {-24, 66};
