/* The pictures of the two-dimensional layers, a list in CROM at 0xFFDE0004. map points to the width
   and the height in tiles and then the tiles; set is the tile set they come from, whose place in
   the tile memory stands in tileset_places. */
#ifndef PICTURE_H
#define PICTURE_H

typedef struct {
    unsigned short *map;                /* 0x0 */
    int set;                            /* 0x4 */
} Picture;                              /* 0x8 */

#endif
