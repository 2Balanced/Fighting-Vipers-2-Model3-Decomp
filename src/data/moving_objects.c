/* DATA 0x274DB4 */
#include "skeleton.h"

/* Objects that move by a motion, like the fighters

   Eight of them, each with the first bone of its skeleton. They belong to the attract mode and
   to the stages GREAT_BM and AC_CARRIER; demo.c says what they are and how they move. */

extern Object moving_object_0[];
extern Object moving_object_1[];
extern Object moving_object_2[];
extern Object moving_object_3[];
extern Object moving_object_4[];
extern Object moving_object_5[];
extern Object moving_object_6[];
extern Object moving_object_7[];
extern struct Node moving_nodes_0[];
extern struct Node moving_nodes_1[];
extern struct Node moving_nodes_2[];
extern struct Node moving_nodes_3[];
extern struct Node moving_nodes_4[];
extern struct Node moving_nodes_5[];
extern struct Node moving_nodes_6[];
extern struct Node moving_nodes_7[];

/* The eight objects. */
Object *moving_objects[] = {moving_object_0, moving_object_1, moving_object_2, moving_object_3,
    moving_object_4,
    moving_object_5, moving_object_6, moving_object_7};

/* The first bone of each. */
Node *moving_object_nodes[] = {moving_nodes_0, moving_nodes_1, moving_nodes_2, moving_nodes_3, moving_nodes_4,
    moving_nodes_5, moving_nodes_6, moving_nodes_7};
