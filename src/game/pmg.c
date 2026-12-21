/* FUNC 0x67834 0x3B0 */

/* The nodes and views of the scene */

#include "task.h"
#include "player.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern char view_mtx[];
extern int view_priority, view_bit_5, view_bits_8_9, view_bit_2, view_bit_7, view_angle, view_angle_right;
extern int view_angle_left, view_angle_bottom, view_angle_top, fog_r, fog_g, fog_b, view_lod, pmg_flags;
extern float view_window_left, view_window_top, view_window_right, view_window_bottom, light_direct;
extern float light_dir_x, light_dir_y, light_dir_z, light_ambient, fog_ambient, view_word_70_low, view_word_70_high, spot_y;
extern float spot_x, spot_extent, spot_start, fog_scroll_atten, fog_scroll_density, fog_density, fog_atten;
extern float fog_offset;
extern unsigned int spot_ysize, spot_xsize, spot_color, spot_fog_color, texture_offset;

extern void pmg_close_node(void);
extern void pmg_open_node(void);
extern void mtx_store(void *);
extern int set_light_angles();

/* Puts the changed settings into a new node: all models drawn from here on belong to it. */
void pmg_new_node(void)
{
    if (pmg_flags < 0)
        pmg_close_node();
    else
        pmg_flags |= 0x80000000;
    pmg_open_node();
}

/* The next node gets the current matrix as its view. */
void view_set_matrix(void)
{
    pmg_flags |= 0x0A000000;
    mtx_store(&view_mtx);
}

/* The priority of the next node, 0 to 3. */
void view_set_priority(int x)
{
    view_priority = x;
    pmg_flags |= 0x20000000;
}

/* Bits 8 and 9 of the viewport's first word, for the next node. Nothing calls it or the next three,
   and the four numbers stay 0; what the bits tell the board is not known. */
void view_set_bits_8_9(int x)
{
    view_bits_8_9 = x;
    pmg_flags |= 0x20000000;
}

/* Bit 5 of the viewport's first word. */
void view_set_bit_5(int x)
{
    view_bit_5 = x;
    pmg_flags |= 0x20000000;
}

/* Bit 2 of the viewport's first word. */
void view_set_bit_2(int x)
{
    view_bit_2 = x;
    pmg_flags |= 0x20000000;
}

/* Bit 7 of the viewport's first word. */
void view_set_bit_7(int x)
{
    view_bit_7 = x;
    pmg_flags |= 0x20000000;
}

/* The part of the screen the next node draws to. Nothing calls it. */
void view_set_window(float a, float b, float c, float d)
{
    view_window_left = a;
    view_window_top = b;
    view_window_right = c;
    view_window_bottom = d;
    pmg_flags |= 3;
}

/* The angle of view of the next node. Nothing calls it. */
void view_set_angle(int x)
{
    view_angle = x;
    pmg_flags |= 0x10000000;
    pmg_flags &= ~0x40000000;
}

/* The angle of view of the next node, by the angles of the four edges. Nothing calls it. */
void view_set_edge_angles(int a, int b, int c, int d)
{
    view_angle_left = a;
    view_angle_right = b;
    view_angle_top = c;
    view_angle_bottom = d;
    pmg_flags |= 0x50000000;
}

/* The strength of the light that comes from one direction. */
void light_set_direct(float x)
{
    light_direct = x;
    pmg_flags |= 0x04000000;
}

/* The direction of the light, as a vector. */
void light_set_direction(float a, float b, float c)
{
    int t = pmg_flags;

    light_dir_x = a;
    light_dir_y = b;
    light_dir_z = c;
    pmg_flags = t | 0x2000000;
}

/* The strength of the light that is everywhere, and the same for the fog. */
void light_set_ambient(float a, float b)
{
    light_ambient = a;
    fog_ambient = b;
    pmg_flags |= 0x1000000;
}

/* Two numbers for the viewport's word 0x70, which pmg_apply_light fills with the fog and the ambient
   light: a for the lower half and b for the upper, each times 16 in 14 bits. Nothing calls it, both
   stay 0, and what they tell the board is not known. */
void view_set_word_70(float a, float b)
{
    view_word_70_low = a;
    view_word_70_high = b;
    pmg_flags |= 0x1000000;
}

/* The spotlight: two colours, size, place on the screen, where it starts and how far it reaches.
   Nothing calls it. */
void light_set_spot(int a, int b, int c, int d, float e, float f, float g, float h)
{
    spot_color = a;
    spot_fog_color = b;
    spot_xsize = c;
    spot_ysize = d;
    spot_x = e;
    spot_y = f;
    spot_start = g;
    spot_extent = h;
    pmg_flags |= 0x1000000;
}

/* How much the fog covers the tile layer behind the 3D picture, and how much darker it gets. */
void fog_set_scroll(float a, float b)
{
    fog_scroll_atten = a;
    fog_scroll_density = b;
    pmg_flags |= 7;
}

/* The fog: colour, density, the light left in it and its offset (den, atn and ofs in the debug
   window). */
void fog_set(int a, int b, int c, float x, float y, float z)
{
    int f = pmg_flags;

    fog_r = a;
    fog_g = b;
    fog_b = c;
    fog_density = x;
    fog_atten = y;
    fog_offset = z;
    pmg_flags = f | 7;
}

/* Which entry of the table of the levels of detail the next node uses. Nothing calls it. */
void view_set_lod(int v)
{
    view_lod = v;
}

/* Where the textures of the next model lie: a and b are added in steps of 32 texels, c is the half
   of the memory; -1 leaves one out. */
void model_set_texture_offset(int a, int b, int c)
{
    if (a != -1)
        texture_offset |= (a & 0x7E) << 7;
    if (b != -1)
        texture_offset |= b & 0x7F;
    if (c != -1)
        texture_offset |= (c & 1) << 14;
    texture_offset |= 0x8000;
}

/* Starts a task with this routine. */
void task_start(Task *task, void (*routine)(void))
{
    task->flag |= 1;
    task->routine = routine;
}

/* Stops a task. */
void task_stop(Task *task)
{
    task->flag &= ~1;
}

/* The direction of the light, as angles. */
int light_set_angles(short a, short b, short c)
{
    pmg_flags |= 0x02000000;
    return set_light_angles(a, b, c);
}
