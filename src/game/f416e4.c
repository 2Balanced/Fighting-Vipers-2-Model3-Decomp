/* FUNC 0x416E4 0x88 */
/* DATA 0x2747C4 */
typedef struct Node {
    short key;
    unsigned char type;
    struct Node *next;
} Node;

typedef struct {
    char pad[0x128];
    Node *next;
} Globals;

register Globals *g asm("r14");

extern void F_4176C();
extern void F_41778();
extern void F_41794();
extern void F_417B8();
extern void F_418B0();
extern void F_41964();
extern void F_41990();
extern void F_419BC();
extern void F_419E8();
extern void F_41A54();
extern void F_41B60();
extern void F_41B70();
extern void F_41D40();
extern void F_41D50();
extern void F_41D7C();
extern void F_41DB0();
extern void F_41DE0();
extern void F_41E28();
extern void F_41ECC();
extern void F_41F04();
extern void F_41F14();
extern void F_41F24();
extern void F_41F60();
extern void F_41F70();
extern void F_42060();
extern void F_42084();
extern void F_420B0();
extern void F_420DC();
extern void F_420EC();
extern void F_420FC();
extern void F_4210C();
extern void F_4211C();
extern void F_421FC();
extern void F_42214();
extern void F_42224();
extern void F_42228();
extern void F_4225C();
extern void F_4226C();
extern void F_42290();
extern void F_422A0();
extern void F_423D0();
extern void F_4241C();
extern void F_42450();
extern void F_42460();
extern void F_4248C();
extern void F_424B8();
extern void F_424E0();
extern void F_425B8();
extern void F_425E4();
extern void F_42610();
extern void F_42670();
extern void F_4269C();
extern void F_426C8();
extern void F_426FC();

/* The commands in a motion's list, such as sounds and trails, by their number. F_416E4 carries out
   those whose frame has come. */
void (*D_2747C4[])(int, int, Node **) = {
    F_4176C, F_41778, F_41794, F_417B8, F_418B0, F_41964, F_41990, F_419BC, F_419E8, F_41A54,
    F_41B60, F_41B70, F_41D40, F_41D50, F_41D7C, F_41DB0, F_41DE0, F_41E28, F_41ECC, F_41F04,
    F_41F14, F_41F24, F_41F60, F_41F70, F_42060, F_42084, F_420B0, F_420DC, F_420EC, F_420FC,
    F_4210C, F_4211C, F_421FC, F_42214, F_42224, F_42228, F_4225C, F_4226C, F_42290, F_422A0,
    F_423D0, F_4241C, F_42450, F_42460, F_4248C, F_424B8, F_424E0, F_425B8, F_425E4, F_42610,
    F_42670, F_4269C, F_426C8, F_426FC,
};

void F_416E4(short k)
{
    Node *p = g->next;

    while (p != 0 && k >= p->key)
        D_2747C4[p->type](k, p->key, &p);
    g->next = p;
}
