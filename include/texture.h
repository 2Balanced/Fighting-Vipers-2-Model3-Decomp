/* The textures that wait to be loaded: five queues (texture_queues), each a ring of 128
   entries. */
#ifndef TEXTURE_H
#define TEXTURE_H

typedef struct {
    int *data;                          /* 0x0 */
    int place;                          /* 0x4 */
    unsigned int size;                  /* 0x8 */
    unsigned char bank;                 /* 0xC */
    unsigned short kind;                /* 0xE */
} TextureJob;                           /* 0x10 */

typedef struct {
    int head;                           /* 0x0 the next free entry */
    int tail;                           /* 0x4 the next one to load */
    TextureJob jobs[128];               /* 0x8 */
} TextureQueue;                         /* 0x808 */

/* How a texture lies in the CROM. */
typedef struct {
    int kind;                           /* 0x0 0 as it is, 2 packed */
    int length;                         /* 0x4 of the packed one; the other kind starts here */
    char pad8[0xF - 0x8];
    unsigned char data[1];              /* 0xF */
} PackedTexture;                        /* 0x10 */

#endif
