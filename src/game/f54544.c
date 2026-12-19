/* FUNC 0x54544 0x108 */
typedef struct {
    char pad0[0x60];
    float m60[3];                  /* 0x60 */
    short h6C[3];                  /* 0x6C */
    char pad72[0xA4 - 0x72];
} Node;                            /* 0xA4 */

extern int D_274E18[], D_274ED8[], D_274F80[];
extern void F_54394(float *, float *, unsigned char);
extern void F_544DC(short *, int *);
extern void F_5441C(short *, short *, unsigned char);

void F_54544(Node *n)
{
    int *p;
    int i;

    p = D_274F80;
    for (i = 0; i < 7; i++) {
        F_54394(n[*p++].m60, n[*p++].m60, *p++);
    }
    p = D_274E18;
    for (i = 0; i < 9; i++) {
        F_544DC(n[*p++].h6C, p);
        p += 3;
    }
    p = D_274ED8;
    for (i = 0; i < 14; i++) {
        F_5441C(n[*p++].h6C, n[*p++].h6C, *p++);
    }
}
