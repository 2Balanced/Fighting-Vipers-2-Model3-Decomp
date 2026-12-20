/* RODATA 0xA1780 */
/* The direction of each wall

   Seen from the middle of the arena: wall 0 is at -z, wall 1 at +x, wall 2 at +z, wall 3 at -x. */

typedef struct {
    float x, y, z;                 /* 0x0 */
} Vec;

/* The walls 0 to 3. */
const Vec D_A1780[] = {
    {0, 0, -1.0},
    {1.0},
    {0, 0, 1.0},
    {-1.0},
};
