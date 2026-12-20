/* DATA 0x27667C */
/* Cloth and ribbons that swing

   For each piece the model, the bone it hangs on, whether it closes to a ring, how stiff it is,
   how much of its speed it keeps, its extra weight, and the farthest two points next to each
   other can be apart. Then the parts of the body it cannot go through: 0 a ball (bone, middle,
   radius), 1 to 3 a cylinder along z, x or y (bone, middle, radius, from, to); 4 ends the list. */

typedef struct Step {
    short flag, kind;
    float f4, f8, fC, f10, f14, f18;
} Step;
typedef struct {
    short model;
    unsigned char a, b;
    float size, x, y, z;
    struct Step *steps;
} Part;

extern struct Step D_2765D4[];

/* What BAHN's cloth cannot go through. */
Step D_27667C[] = {
    {0, 13, 0.35, 0.2, 0, 0.33},
    {2, 1, 0, 0, 0, 0.25, 0, 0.4},
    {4},
};

/* BAHN. */
Part D_2766D0[] = {
    {1275, 13, 0, 0.023, 0.8, 0.008, 0.24, D_27667C},
};

/* What RAXEL's first piece cannot go through. */
Step D_2766E8[] = {
    {0, 3, 0, 0, -0.04, 0.11},
    {4},
};

/* RAXEL, three pieces. */
Part D_276720[] = {
    {1282, 3, 0, 0.015, 0.7, 0, 0.24, D_2766E8},
};

Part D_276738[] = {
    {1283, 3, 0, 0.015, 0.7, 0, 0.24, D_2766E8},
};

Part D_276750[] = {
    {1284, 3, 0, 0.015, 0.7, 0, 0.24, D_2766E8},
};

/* What TOKIO's first piece cannot go through. */
Step D_276768[] = {
    {2, 1, -0.18, 0, 0, 0.13, -0.15, 1.0},
    {0, 13, 0.12, 0.01, 0, 0.18},
    {0, 13, 0.11, 0.01, -0.08, 0.12},
    {0, 13, 0.11, 0.01, 0.08, 0.12},
    {4},
};

/* TOKIO, with the upper armour or without. */
Part D_2767F4[] = {
    {1388, 12, 0, 0.021, 0.75, 0.011, 0.1, D_276768},
};

/* What it cannot go through. */
Step D_27680C[] = {
    {1, 1, 0.14, 0, 0.16, 0, -0.15, 0.15},
    {4},
};

Part D_276844[] = {
    {1452, 3, 0, 0.02, 1.0, 0, 0.1, D_2765D4},
};

/* What EMI's first piece cannot go through. */
Step D_27685C[] = {
    {0, 13, 0.11, -0.05, 0, 0.18},
    {2, 20, 0, 0, 0, 0.095, -0.4, 0.4},
    {2, 15, 0, 0, 0, 0.095, -0.4, 0.4},
    {4},
};

/* EMI, three pieces. */
Part D_2768CC[] = {
    {1293, 13, 0, 0.004, 1.0, 0, 0.1, D_27685C},
};

/* What the second piece cannot go through. */
Step D_2768E4[] = {
    {2, 20, 0, 0, 0, 0.09, -0.4, 0.4},
    {4},
};

/* What the third piece cannot go through. */
Step D_27691C[] = {
    {2, 15, 0, 0, 0, 0.09, -0.4, 0.4},
    {4},
};

Part D_276954[] = {
    {1296, 13, 0, 0.005, 1.0, 0, 0.045, D_2768E4},
};

Part D_27696C[] = {
    {1297, 13, 0, 0.005, 1.0, 0, 0.045, D_27691C},
};

/* What GRACE's ribbon cannot go through. */
Step D_276984[] = {
    {0, 1, 0.23, 0, 0, 0.15},
    {4},
};

/* GRACE, once the upper armour is lost. */
Part D_2769BC[] = {
    {1298, 3, 0, 0.04, 0.7, 0, 0.24, D_276984},
};

/* What HONEY's first piece cannot go through. */
Step D_2769D4[] = {
    {0, 13, 0.2, -0.03, 0, 0.17},
    {2, 13, 0, 0.03, 0, 0.1},
    {2, 20, 0, 0, 0, 0.14, 0, 0.4},
    {2, 15, 0, 0, 0, 0.14, 0, 0.4},
    {4},
};

/* HONEY, two pieces. */
Part D_276A60[] = {
    {1317, 13, 1, 0.06, 0.7, 0, 0.3, D_2769D4},
};

/* What the second piece cannot go through. */
Step D_276A78[] = {
    {0, 13, 0.25, -0.08, 0, 0.28},
    {2, 20, 0, 0, 0, 0.13, 0, 0.4},
    {2, 15, 0, 0, 0, 0.13, 0, 0.4},
    {4},
};

Part D_276AE8[] = {
    {5293, 13, 0, 0.02, 0.7, 0, 0.14, D_276A78},
};
