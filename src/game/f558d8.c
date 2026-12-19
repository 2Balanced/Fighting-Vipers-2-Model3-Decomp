/* FUNC 0x558D8 0x60 */
/* RODATA 0xA2618 */
typedef struct {
    float a, b, c, d;
} Q;

extern float F_55938(Q *, float);

/* Picks a value by mode: modes 0 and 1 read q->d, mode 3 reads the previous
   record's, mode 2 interpolates at x from the record (F_55938); anything else gives 0. Case 3 falls
   through into cases 0 and 1, which is why its body comes first. */
float F_558D8(Q *q, int mode, float x)
{
    float r = 0.0f;

    switch (mode) {
    case 3:
        q--;
    case 0:
    case 1:
        r = q->d;
        break;
    case 2:
        r = F_55938(q, x);
        break;
    }
    return r;
}
