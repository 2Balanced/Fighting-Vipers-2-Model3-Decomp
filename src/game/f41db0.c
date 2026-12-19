/* FUNC 0x41DB0 0x30 */
typedef struct { short tag; float val; } Rec;
extern float *D_7515C;

void F_41DB0(short a, short b, Rec **pp)
{
    Rec *p = *pp;

    if (a == b) {
        float v = p->val;
        D_7515C[0x29] = v;
    }
    p++;
    *pp = p;
}
