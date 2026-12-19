/* FUNC 0x39D84 0x58 */
typedef struct {
    char pad[0x29];
    unsigned char n;   /* 0x29 */
} Obj;

extern Obj *D_79F58[];
extern void F_3B498(int);

void F_39D84(int x)
{
    if (x != -1) {
        F_3B498(x);
        if (D_79F58[x]->n != 0)
            D_79F58[x]->n--;
    }
}
