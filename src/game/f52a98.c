/* FUNC 0x52A98 0x70 */
typedef struct Node {
    char pad0[0x14];
    int count;                      /* 0x14 */
    char pad18[0x78 - 0x18];
    struct Node *children[10];      /* 0x78 */
    struct Node *parent;            /* 0xA0 */
} Node;

void F_52A98(Node *node, Node *parent)
{
    int i;

    node->parent = parent;
    for (i = 0; i < node->count; i++)
        F_52A98(node->children[i], node);
}
