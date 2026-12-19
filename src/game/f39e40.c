/* FUNC 0x39E40 0x58 */
typedef struct {
    char pad[0x28];
    unsigned char n;      /* 0x28 */
} Obj;

extern Obj *D_79F58[];
extern void F_3B498(int);

void F_39E40(int i)
{
    Obj *o;

    if (i != -1) {
        F_3B498(i);
        o = D_79F58[i];
        if (o->n != 0)
            o->n--;
    }
}
