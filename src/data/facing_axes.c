/* RODATA 0xA1DC8 */
/* Which way a body that flies or lies is facing

   F_4DE98 cannot tell it from the direction of the steps then, so it looks at the chest and at
   both feet. Each table has the two axes of that part of the body that are asked, the second
   when the first one points up or down. */

typedef struct {
    float x, y, z;
} Vec;

const Vec D_A1DC8[] = {
    {0, -1.0},
    {1.0},
};

const Vec D_A1DE0[] = {
    {0, 0, 1.0},
    {0, 1.0},
};
