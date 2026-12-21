/* DATA 0x27667C */
#include "cloth.h"

/* Cloth and ribbons that swing

   For each piece the model, the bone it hangs on, whether it closes to a ring, how stiff it is,
   how much of its speed it keeps, its extra weight, and the farthest two points next to each
   other can be apart. Then the parts of the body it cannot go through: 0 a ball (bone, middle,
   radius), 1 to 3 a cylinder along z, x or y (bone, middle, radius, from, to); 4 ends the list. */

extern Solid cloth_test_shapes[];

/* What BAHN's cloth cannot go through. */
Solid D_27667C[] = {
    {0, 13, 0.35, 0.2, 0, 0.33},
    {2, 1, 0, 0, 0, 0.25, 0, 0.4},
    {4},
};

/* BAHN. */
Swing bahn_cloth[] = {
    {1275, 13, 0, 0.023, 0.8, 0.008, 0.24, D_27667C},
};

/* What RAXEL's first piece cannot go through. */
Solid D_2766E8[] = {
    {0, 3, 0, 0, -0.04, 0.11},
    {4},
};

/* RAXEL, three pieces. */
Swing raxel_cloth_0[] = {
    {1282, 3, 0, 0.015, 0.7, 0, 0.24, D_2766E8},
};

Swing raxel_cloth_1[] = {
    {1283, 3, 0, 0.015, 0.7, 0, 0.24, D_2766E8},
};

Swing raxel_cloth_2[] = {
    {1284, 3, 0, 0.015, 0.7, 0, 0.24, D_2766E8},
};

/* What TOKIO's first piece cannot go through. */
Solid D_276768[] = {
    {2, 1, -0.18, 0, 0, 0.13, -0.15, 1.0},
    {0, 13, 0.12, 0.01, 0, 0.18},
    {0, 13, 0.11, 0.01, -0.08, 0.12},
    {0, 13, 0.11, 0.01, 0.08, 0.12},
    {4},
};

/* TOKIO, with the upper armour or without. */
Swing tokio_cloth_0[] = {
    {1388, 12, 0, 0.021, 0.75, 0.011, 0.1, D_276768},
};

/* What it cannot go through. */
Solid D_27680C[] = {
    {1, 1, 0.14, 0, 0.16, 0, -0.15, 0.15},
    {4},
};

Swing tokio_cloth_1[] = {
    {1452, 3, 0, 0.02, 1.0, 0, 0.1, cloth_test_shapes},
};

/* What EMI's first piece cannot go through. */
Solid D_27685C[] = {
    {0, 13, 0.11, -0.05, 0, 0.18},
    {2, 20, 0, 0, 0, 0.095, -0.4, 0.4},
    {2, 15, 0, 0, 0, 0.095, -0.4, 0.4},
    {4},
};

/* EMI, three pieces. */
Swing emi_cloth_0[] = {
    {1293, 13, 0, 0.004, 1.0, 0, 0.1, D_27685C},
};

/* What the second piece cannot go through. */
Solid D_2768E4[] = {
    {2, 20, 0, 0, 0, 0.09, -0.4, 0.4},
    {4},
};

/* What the third piece cannot go through. */
Solid D_27691C[] = {
    {2, 15, 0, 0, 0, 0.09, -0.4, 0.4},
    {4},
};

Swing emi_cloth_1[] = {
    {1296, 13, 0, 0.005, 1.0, 0, 0.045, D_2768E4},
};

Swing emi_cloth_2[] = {
    {1297, 13, 0, 0.005, 1.0, 0, 0.045, D_27691C},
};

/* What GRACE's ribbon cannot go through. */
Solid D_276984[] = {
    {0, 1, 0.23, 0, 0, 0.15},
    {4},
};

/* GRACE, once the upper armour is lost. */
Swing grace_cloth[] = {
    {1298, 3, 0, 0.04, 0.7, 0, 0.24, D_276984},
};

/* What HONEY's first piece cannot go through. */
Solid D_2769D4[] = {
    {0, 13, 0.2, -0.03, 0, 0.17},
    {2, 13, 0, 0.03, 0, 0.1},
    {2, 20, 0, 0, 0, 0.14, 0, 0.4},
    {2, 15, 0, 0, 0, 0.14, 0, 0.4},
    {4},
};

/* HONEY, two pieces. */
Swing honey_cloth_0[] = {
    {1317, 13, 1, 0.06, 0.7, 0, 0.3, D_2769D4},
};

/* What the second piece cannot go through. */
Solid D_276A78[] = {
    {0, 13, 0.25, -0.08, 0, 0.28},
    {2, 20, 0, 0, 0, 0.13, 0, 0.4},
    {2, 15, 0, 0, 0, 0.13, 0, 0.4},
    {4},
};

Swing honey_cloth_1[] = {
    {5293, 13, 0, 0.02, 0.7, 0, 0.14, D_276A78},
};
