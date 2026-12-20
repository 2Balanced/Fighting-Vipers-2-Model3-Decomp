/* FUNC 0x3F774 0xE4 */
/* DATA 0x274728 */
typedef struct {
    signed char delay;             /* 0x0 */
    signed char rate;              /* 0x1 */
    signed char wait[10];          /* 0x2 */
    signed char rep[10];           /* 0xC */
} Repeat;

/* The ten buttons that repeat while they are held. */
unsigned int D_274728[] = {1, 2, 16, 32, 64, 128, 256, 512, 1024, 2048};

void F_3F774(Repeat *p, unsigned int *out, unsigned int press, unsigned int hold)
{
    int i;

    for (i = 0; i < 10; i++) {
        if (p->wait[i] < p->delay) {
            if (press & D_274728[i]) {
                *out |= D_274728[i];
                p->wait[i] = 0;
            } else if (hold & D_274728[i])
                p->wait[i]++;
            else
                p->wait[i] = 0;
        } else {
            if (press & D_274728[i]) {
                *out |= D_274728[i];
                p->wait[i] = 0;
            } else if (hold & D_274728[i])
                p->rep[i]++;
            else
                p->wait[i] = 0;
            if (p->rep[i] > p->rate) {
                *out |= D_274728[i];
                p->rep[i] = 0;
            }
        }
    }
}
