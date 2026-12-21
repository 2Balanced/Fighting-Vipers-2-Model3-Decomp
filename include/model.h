/* The models in the CROM, as they are sent to the graphics board. CROM_MODEL_DATA lists their
   polygons, CROM_MODEL_NODES says where the nodes of each begin. */
#ifndef MODEL_H
#define MODEL_H

/* A node of the tree of a model. All its words are little-endian. */
typedef struct {
    char pad0[0x1C - 0x0];
    unsigned int polygons;              /* 0x1C bit 24: an address of polygons, else another node comes below this
                                           one */
    unsigned int next;                  /* 0x20 bit 24: the last one on its level */
    char pad24[0x28 - 0x24];
} ModelNode;                            /* 0x28 */

typedef struct {
    int size;                           /* 0x0 in words, 0: there is no such model */
    int *polygons;                      /* 0x4 */
} ModelData;                            /* 0x8 */

#endif
