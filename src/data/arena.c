/* RODATA 0xB1A38 */
#include "stage.h"

/* Floor, walls and corners of the arenas

   By the number of the stage; the stages without a fight have none. arena_find_visible_walls
   works out each frame which walls the camera sees, from which side, and keeps it in
   arena_view_bits. The tables of bits say where; they have the first wall once more at their
   end, so that the walls can be taken in pairs. */

/* The models of the floor, of the post in a corner and of a second floor. */
const Floor D_B1A38[] = {
    {1596, -1, -1},
    {1578, 1577, -1},
    {1709, 1713, -1},
    {1512, 1511, -1},
    {1521, 1520, -1},
    {1595, -1, -1},
    {1538, 1537, -1},
    {1525, 1610, 1526},
    {1495, 1494, -1},
    {1602, 1600, -1},
    {1607, 1606, 1605},
    {1692, 1688, 1687},
    {1811, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {1521, 1520, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
};

/* The models of the walls 0 to 3. */
const short D_B1ADA[][4] = {
    {-1, -1, -1, -1},
    {1576, 1576, 1576, 1576},
    {1711, 1703, 1705, 1708},
    {1510, 1510, 1510, 1510},
    {1519, 1519, 1519, 1519},
    {1594, 1593, 1594, 1593},
    {1536, 1536, 1536, 1536},
    {1805, 1808, 1804, 1802},
    {1493, 1493, 1493, 1493},
    {1597, 1597, 1597, 1597},
    {1604, 1604, 1604, 1604},
    {1680, 1680, 1680, 1680},
    {1810, 1810, 1810, 1810},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {1519, 1519, 1519, 1519},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
};

/* How far out the walls are for this test: 1.0 is the edge of the ring. */
const float D_B1BB4[] = {
    1.0, 1.0, 1.0, 1.0, 0.9916667, 0.95, 0.93333334, 0.98333335, 1.0, 1.0, 0.98333335,
    0.98333335, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0,
};

/* The wall is seen from inside. */
const int D_B1C20[] = {0x80000000, 0x40000000, 0x20000000, 0x10000000, 0x80000000};

/* The corner behind the wall is seen. */
const int D_B1C34[] = {0x80000, 0x40000, 0x20000, 65536, 0x80000};

/* The corner behind the wall, when both walls beside it are broken. */
const int D_B1C48[] = {32768, 16384, 8192, 4096, 32768};

/* The wall is broken. */
const int D_B1C5C[] = {0x8000000, 0x4000000, 0x2000000, 0x1000000, 0x8000000};

/* The same bits in the order of D_B1C98. */
const int D_B1C70[] = {0x8000000, 0x1000000, 0x2000000, 0x4000000, 0x8000000};

/* The wall is seen from outside, or not at all. */
const int D_B1C84[] = {0x800000, 0x400000, 0x200000, 0x100000, 0x800000};

/* The bits for broken walls in wall_break of the record of the collision task (D_75124). */
const int D_B1C98[] = {1, 2, 4, 8};

/* By stage, 1: a wall that is seen from outside is turned round, so that its face shows. */
const unsigned char D_B1CA8[] = {0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0};
