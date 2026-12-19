/* FUNC 0x3F858 0x1C */
typedef struct {
    char pad[0x44];
    void *link;
} Node;

extern Node *D_7511C;
extern Node *D_75120;

register Node *p14 asm("r14");
register Node *p15 asm("r15");

void F_3F858(void)
{
    p14 = D_7511C;
    p15 = D_75120;
    p14->link = p15;
    p15->link = p14;
}
