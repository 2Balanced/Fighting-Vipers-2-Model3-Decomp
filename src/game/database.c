/* FUNC 0x32DC0 0x5BC */

/* The database of models that the Real3D board draws from */

#include "ppc.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int model_addresses[], lod_table[], dma_buffer[], model_count;
extern unsigned int lod_count, lods_block_addr, models_block_addr;

extern void dma_copy_and_wait(int *, int *, unsigned int);
extern void wait_vblank(void);
extern void real3d_send(int, int *, unsigned int);
extern void real3d_flush(int);
extern void real3d_loading_off(void);
extern void real3d_loading_on(void);

/* Notes where in the culling memory two tables of the models stand, from the first block of the
   file. */
void database_read_header(char *p)
{
    models_block_addr = (LOAD_LE32(p + 8) & 0x7FFFFF) << 2;
    lods_block_addr = (LOAD_LE32(p + 0x5C) & 0x7FFFFF) << 2;
}

/* Notes the table of the models' addresses (model_addresses). */
void database_read_models(unsigned int *p, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        model_addresses[i] = LOAD_LE32(p + i) & 0xFFFFFF;
    model_count = n;
}

/* Notes the table of the levels of detail (lod_table). */
void database_read_lods(int *src, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        lod_table[i] = src[i];
    lod_count = n;
}

/* Copies count words to the Real3D, 0x10000 at a time through a buffer in RAM. */
void database_copy(int *dst, int *src, unsigned int count)
{
    int *p = src;
    unsigned int i;

    while (count > 0x10000) {
        for (i = 0; i < 0x10000; i++)
            dma_buffer[i] = *p++;
        dma_copy_and_wait(dst, dma_buffer, 0x10000);
        count -= 0x10000;
        dst += 0x10000;
    }
    for (i = 0; i < count; i++)
        dma_buffer[i] = *p++;
    dma_copy_and_wait(dst, dma_buffer, count);
}

/* Loads a file of blocks (address, length, words): kind 0 takes the tables, below address 0x80000,
   kind 1 the nodes of the models, from 0x100000 on. Both go to the culling memory. */
#ifdef FVIPERS2O
#define TABLES_END 0x60000
#define NODES_START 0xC0000
extern int nodes_offset_set, nodes_offset;
#else
#define TABLES_END 0x80000
#define NODES_START 0x100000
#endif

int database_load(int *top, int kind)
{
    unsigned int a;
    unsigned int n;
    int *p = top;

    while (*p != -1) {
        LOAD_LE32_TO(a, p++);
        LOAD_LE32_TO(n, p++);
        if (kind == 0 && (unsigned int)a < TABLES_END) {
            a -= 0x10;
            if (a == 0)
                database_read_header((char *)p);
            if (a == models_block_addr)
                database_read_models((unsigned int *)p, n);
            if (a == lods_block_addr)
                database_read_lods(p, n);
            a |= 0x8E000000;
            database_copy((int *)a, p, n);
        } else if (kind == 1 && (unsigned int)a >= NODES_START) {
#ifdef FVIPERS2O
            if (nodes_offset_set == 0) {
                nodes_offset = (int)p - (int)top;
                nodes_offset_set = 1;
            }
#endif
            a |= 0x8C000000;
            database_copy((int *)a, p, n);
        }
        p += n;
    }
}

/* Loads the tables of a file of models. */
int database_load_tables(int a)
{
    return database_load(a, 0);
}

/* Loads the nodes of a file of models. */
int database_load_nodes(int x)
{
    return database_load(x, 1);
}

/* Loads a file of further models, which get the numbers from idx on. */
void database_add(unsigned int *p, int idx)
{
    unsigned int count, val, i;
    unsigned int *q;

    count = LOAD_LE32(p);
    q = p + 1;
    val = LOAD_LE32(q++);
    if (count == val) {
        for (i = 0; i < count; i++)
            model_addresses[idx + i] = LOAD_LE32(q++) & 0xFFFFFF;
        model_count += count;
        wait_vblank();
        real3d_flush(2);
        wait_vblank();
        wait_vblank();
        database_load_nodes(q);
        real3d_flush(2);
        wait_vblank();
        wait_vblank();
    }
}

/* Sends a list of textures in the video ROM to the Real3D: place in the ROM, header and length of
   each, up to a -1. kind goes into the header.
   An old-style definition: the calls further down are made without a prototype in sight. */
void load_texture_list(s, b)
int *s;
int b;
{
    int *p = s;
    int a, n;

    real3d_flush(2);
    wait_vblank();
    a = *p++;
    dma_buffer[0] = *p++;
    n = 3;
    while (dma_buffer[0] != -1) {
        if (b == 2)
            dma_buffer[0] += 0x8000;
        dma_buffer[1] = *p++ | (b << 24);
        dma_buffer[2] = *p++;
        real3d_send(a, dma_buffer, n);
        real3d_flush(2);
        wait_vblank();
        dma_buffer[0] = *p++;
    }
}

/* Loads a list of textures of kind 0. Nothing calls it. */
void load_texture_list_0(void *p)
{
    ((void (*)(void *))real3d_loading_on)(p);
    load_texture_list(p, 0);
    real3d_loading_off();
}

/* Loads a list of textures of kind 1. Nothing calls it. */
void load_texture_list_1(void *p)
{
    real3d_loading_on();
    load_texture_list(p, 1);
    real3d_loading_off();
}

/* Loads a list of textures of kind 2. Nothing calls it. */
void load_texture_list_2(void *p)
{
    real3d_loading_on();
    load_texture_list(p, 2);
    real3d_loading_off();
}
