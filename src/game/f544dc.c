/* FUNC 0x544DC 0x68 */
/* Mirrors three angles of a bone in the middle of the body, each by its mode: 1 changes the sign, 2
   turns it to the other side (-v - 0x8000), 3 clears it. The empty case 0 is real: it makes the
   compare tree start at 1 (its own test jumps to the end and is deleted); with only cases 1-3 the
   tree is rooted at 2. */
void mirror_middle(unsigned short *q, int *p)
{
    int i;

    for (i = 0; i <= 2; i++, q++, p++) {
        switch (*p) {
        case 0:
            break;
        case 1:
            *q = -*q;
            break;
        case 2:
            *q = -*q - 0x8000;
            break;
        case 3:
            *q = 0;
            break;
        }
    }
}
