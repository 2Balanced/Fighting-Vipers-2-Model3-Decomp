/* FUNC 0x56D34 0x838 */
/* RODATA 0xB0E98 */
/* DATA 0x2750E8 */

/* Trails behind the fighters' limbs */

#include "task.h"
#include "trail.h"
#include "cloth.h"
#include "player.h"
#include "stage.h"

register TrailTask *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern Trail trail_records[2][11];
extern RamObject trail_objects[][11];
extern char trail_memory[][11][0x1000], *cloth_shape_names[];
extern unsigned int debug_switches;
extern void *player0_ptr, *player1_ptr;
extern signed char stage_no;

extern void ramobj_load();
extern void mtx_push(void);
extern void mtx_pop(void);
extern void mtx_load(float *);
extern void transform_point_store(float *, float, float, float);
extern void ramobj_add();
extern void view_set_priority();
extern void pmg_draw_node_matrix();
extern void pmg_new_node(void);
extern void mtx_identity(void);

void trails_step(void);
int find_obstacle(float, float);
int find_breakable(float, float);
int find_area(int, Area *, float, float);
void player_draw_trails();
void player_trails(Player *p);

/* First call of the task "zanzou" (afterimage): clears the trails of weapons and limbs. */
void zanzou(void)
{
    int i, j;

    for (i = 0; i < 2; i++)
        for (j = 10; j >= 0; j--)
            trail_records[i][j].on = 0;
    ((Task *)cur)->routine = trails_step;
}

/* The two parts of the body each weapon trail hangs between: twelve pairs. */
unsigned char trail_parts[] = {10, 11, 6, 7, 9, 10, 5, 6, 21, 23, 16, 18, 20, 21, 15, 16, 13, 3, 11, 26, 7,
    24, 0, 0};

/* The same for a fighter who is mirrored. */
unsigned char trail_parts_mirrored[] = {6, 7, 10, 11, 5, 6, 9, 10, 16, 18, 21, 23, 15, 16, 20, 21, 13, 3, 7,
    24, 11, 26, 0, 0};

/* Things that stand in the way outside the arenas

   Areas of the ground by stage, each with a number and its four corners. A fighter who flies
   into one is stopped (obstacle_lists) or knocks something down, and the number says which
   piece (breakable_lists). */

/* WESTERN: what stops a fighter. */
Area western_obstacles[] = {
    {16, -22.04, -25.56, -22.04, -23.91, 22.47, -23.91, 22.47, -25.56},
    {18, 7.32, 20.85, 7.32, 22.5, 22.38, 22.5, 22.38, 20.85},
    {19, 21.12, 22.66, 22.77, 22.66, 22.77, -25.5, 21.12, -25.5},
    {20, -22.74, 22.66, -21.09, 22.66, -21.09, -25.5, -22.74, -25.5},
    {17, -22.04, 20.85, -22.04, 22.5, -4.02, 22.5, -4.02, 20.85},
    {12, -6.5, 8.91, -6.5, 12.99, -1.59, 12.99, -1.59, 8.91},
    {14, 5.12, -10.17, 5.12, -9.81, 7.19, -9.81, 7.19, -10.17},
    {15, 9.99, -14.46, 9.99, -14.09, 12.05, -14.09, 12.05, -14.46},
    {11, 6.42, 16.53, 6.42, 16.89, 8.65, 16.89, 8.65, 16.53},
    {13, -9.97, -9.03, -7.89, -7.8, -5.74, -11.45, -7.83, -12.68},
};

/* WESTERN: what can be knocked down. */
Area western_breakables[] = {
    {5, -3.9, -18.85, -3.9, -17.2, 3.87, -17.2, 3.87, -18.85},
    {4, -9.23, -19.88, -9.23, -18.99, -4.3, -18.99, -4.3, -19.88},
    {6, 4.37, -19.88, 4.37, -18.99, 9.27, -18.99, 9.27, -19.88},
    {1, -16.88, -4.31, -16.88, 0.56, -15.0, 0.56, -15.0, -4.31},
    {0, -20.72, 3.44, -20.72, 12.77, -13.73, 12.77, -13.73, 3.44},
    {2, -17.2, -12.53, -17.2, -4.94, -13.08, -4.94, -13.08, -12.53},
    {7, 12.14, -10.95, 12.14, -5.14, 14.35, -5.14, 14.35, -10.95},
    {8, 13.73, -2.61, 13.73, 2.61, 16.01, 2.61, 16.01, -2.61},
    {9, 12.53, 5.68, 12.53, 15.52, 16.83, 15.52, 16.83, 5.68},
    {10, 12.92, 4.06, 12.92, 5.66, 14.55, 5.66, 14.55, 4.06},
    {3, -12.79, 3.14, -12.79, 6.15, -11.78, 6.15, -11.78, 3.14},
};

/* AC_CARRIER: what stops a fighter. */
Area ac_carrier_obstacles[] = {
    {1, -58.55, -21.53, -58.55, -15.67, 75.35, -15.67, 75.35, -21.53},
    {2, -59.26, 25.15, -59.26, 30.85, 16.56, 30.85, 16.56, 25.15},
    {3, 4.56, 14.01, 4.56, 27.49, 75.64, 27.49, 75.64, 14.01},
};

/* AC_CARRIER: what can be knocked down. */
Area ac_carrier_breakables[] = {
    {2, -32.01, -12.88, -36.04, -9.99, -24.48, 2.19, -26.06, -9.82},
    {3, -14.76, 15.29, 0.52, 23.51, 1.85, 18.87, -2.72, 13.51},
    {0, -15.06, -10.64, -20.61, -12.95, -14.25, -0.93, -13.56, -9.39},
    {0, -20.69, -13.05, -23.38, -3.22, -12.97, 2.34, -12.24, 1.89},
    {4, -26.9, 9.41, -15.8, 23.02, -14.13, 20.76, -15.14, 14.16},
};

/* CAPSULE: what stops a fighter. */
Area capsule_obstacles[] = {
    {1, -16.85, -15.31, -16.85, 15.46, -11.85, 15.46, -11.85, -15.31},
    {6, -5.76, -24.95, -5.76, -17.9, 5.66, -17.9, 5.66, -24.95},
    {5, -14.33, -21.81, -14.33, -11.34, -2.54, -11.34, -2.54, -21.81},
    {3, 2.42, -21.81, 2.42, -11.34, 14.08, -11.34, 14.08, -21.81},
    {2, 11.85, -15.31, 11.85, 15.46, 16.85, 15.46, 16.85, -15.31},
    {7, -5.76, 18.03, -5.76, 25.08, 5.66, 25.08, 5.66, 18.03},
    {4, 2.42, 11.96, 2.42, 22.48, 14.08, 22.48, 14.08, 11.96},
    {16, -14.33, 11.96, -14.33, 22.48, -2.51, 22.48, -2.51, 11.96},
    {17, 2.07, -11.74, 2.07, -11.23, 2.83, -11.23, 2.83, -11.74},
    {18, -2.83, -11.74, -2.83, -11.23, -2.07, -11.23, -2.07, -11.74},
    {20, 2.2, 11.74, 2.2, 12.24, 2.97, 12.24, 2.97, 11.74},
    {19, -2.93, 11.74, -2.93, 12.24, -2.16, 12.24, -2.16, 11.74},
};

/* ROOM_00: what stops a fighter. */
Area room_00_obstacles[] = {
    {10, 10.01, 13.85, 8.92, 16.06, 18.94, 21.02, 20.03, 18.81},
    {8, -12.78, 19.72, -12.64, 22.55, -10.67, 22.45, -10.81, 19.62},
    {14, -18.16, -10.82, -13.97, -7.76, -11.7, -10.87, -15.89, -13.93},
    {3, 26.09, -12.6, 26.09, 12.33, 41.49, 12.33, 41.49, -12.6},
    {9, -0.85, 17.07, -3.49, 19.53, 2.09, 25.51, 4.73, 23.04},
    {7, -18.83, 17.09, -17.62, 19.36, -9.26, 14.89, -10.47, 12.62},
    {14, -13.94, 7.92, -17.83, 10.7, -15.74, 13.63, -11.85, 10.85},
    {14, 3.22, 15.77, 4.28, 19.32, 7.78, 18.27, 6.72, 14.73},
    {14, -6.78, 14.76, -8.27, 19.41, -4.74, 20.54, -3.25, 15.89},
    {15, -8.37, -19.48, -6.85, -14.74, -3.31, -15.87, -4.83, -20.61},
    {6, 11.66, -10.99, 14.1, -7.77, 17.38, -10.27, 14.94, -13.48},
    {5, 6.57, -14.57, 6.57, -11.02, 10.12, -11.02, 10.12, -14.57},
    {4, 1.16, -27.79, 1.16, -23.44, 5.51, -23.44, 5.51, -27.79},
    {17, -14.15, -18.26, -14.91, -15.0, -11.65, -14.24, -10.88, -17.5},
    {16, 4.77, -20.93, 3.24, -15.79, 6.79, -14.73, 8.32, -19.87},
    {2, -0.47, -20.8, -5.42, -15.38, -2.72, -12.91, 2.23, -18.34},
    {1, 13.96, 7.86, 11.78, 10.97, 14.89, 13.15, 17.07, 10.04},
};

/* HANGAR: what stops a fighter. */
Area hangar_obstacles[] = {
    {0, -22.43, -7.33, -22.43, 6.77, -17.43, 6.77, -17.43, -7.33},
    {4, -23.21, -25.7, -23.21, -12.76, -7.39, -12.76, -7.39, -25.7},
    {5, 7.55, -25.57, 7.55, -12.89, 107.55, -12.89, 107.55, -25.57},
    {3, -25.1, -15.25, -25.1, 24.23, -20.1, 24.23, -20.1, -15.25},
    {7, -25.06, 22.58, -25.06, 27.39, 130.94, 27.39, 130.94, 22.58},
    {6, -12.22, -27.15, -12.22, -20.29, 11.66, -20.29, 11.66, -27.15},
    {2, 5.6, -8.71, 5.6, -7.64, 6.43, -7.64, 6.43, -8.71},
    {1, -6.11, -8.41, -6.11, -7.35, -5.49, -7.35, -5.49, -8.41},
};

/* HANGAR: what can be knocked down. */
Area hangar_breakables[] = {
    {3, 13.49, -11.86, 13.49, -5.27, 30.86, -5.27, 30.86, -11.86},
    {2, 3.37, 11.51, -6.87, 18.11, 9.37, 13.85, 8.81, 11.6},
    {4, 30.99, -11.79, 30.99, -5.2, 48.36, -5.2, 48.36, -11.79},
    {5, 48.42, -11.86, 48.42, -5.27, 65.8, -5.27, 65.8, -11.86},
    {0, -16.09, 9.51, -9.54, 12.23, -9.16, 5.53, -12.0, 4.34},
    {1, -7.15, 9.79, -12.39, 16.91, 0.26, 8.3, -1.51, 6.87},
};

/* STORE: what stops a fighter. */
Area store_obstacles[] = {
    {0, -12.52, -37.33, -12.52, -35.73, 12.82, -35.73, 12.82, -37.33},
    {3, -12.52, 23.97, -12.52, 25.58, -7.97, 25.58, -7.97, 23.97},
    {12, 22.38, 10.31, 27.93, 10.31, 27.93, -2.24, 22.38, -2.24},
    {11, -24.21, 37.35, -24.21, 44.05, 32.34, 44.05, 32.34, 37.35},
    {13, 24.84, 43.97, 29.67, 43.97, 29.67, -30.31, 24.84, -30.31},
    {17, -11.79, 48.91, -7.81, 46.3, -23.62, 22.17, -27.6, 24.78},
    {15, -22.56, 43.61, -17.98, 43.62, -17.88, -8.66, -22.46, -8.67},
    {14, -24.28, 9.41, -19.74, 10.05, -12.45, -41.72, -16.98, -42.36},
    {16, 28.4, -16.74, 32.38, -19.35, 16.57, -43.48, 12.58, -40.87},
    {1, 10.85, -37.36, 10.85, -7.54, 12.75, -7.54, 12.75, -37.36},
    {2, 10.85, 8.42, 10.85, 25.3, 12.75, 25.3, 12.75, 8.42},
    {4, 7.96, 23.97, 7.96, 25.58, 12.51, 25.58, 12.51, 23.97},
    {18, -12.66, -36.2, -12.66, -10.14, -10.76, -10.14, -10.76, -36.2},
    {5, -12.66, 12.87, -12.66, 24.97, -10.76, 24.97, -10.76, 12.87},
    {8, 6.2, 6.21, 6.2, 7.4, 7.4, 7.4, 7.4, 6.21},
    {7, -7.4, -7.4, -7.4, -6.21, -6.2, -6.21, -6.2, -7.4},
    {9, -7.4, 6.21, -7.4, 7.4, -6.2, 7.4, -6.2, 6.21},
    {10, 6.2, -7.4, 6.2, -6.21, 7.4, -6.21, 7.4, -7.4},
};

/* STORE: what can be knocked down. */
Area store_breakables[] = {
    {2, 10.85, 4.5, 10.85, 8.35, 12.75, 8.35, 12.75, 4.5},
    {1, -12.66, -10.13, -12.66, 1.4, -10.76, 1.4, -10.76, -10.13},
    {2, 10.85, -7.57, 10.85, 1.63, 12.75, 1.63, 12.75, -7.57},
    {3, 1.51, 23.97, 1.51, 25.58, 7.94, 25.58, 7.94, 23.97},
    {1, -12.66, 4.14, -12.66, 12.85, -10.76, 12.85, -10.76, 4.14},
    {3, -7.88, 23.97, -7.88, 25.58, -1.46, 25.58, -1.46, 23.97},
};

/* GREAT_BM: not used, obstacle_lists says there are none. */
Area great_bm_obstacles[] = {
    {1, -4.62, 19.47, -6.05, 21.38, -1.06, 21.49, -2.55, 19.46},
    {2, 10.15, 13.41, 10.75, 15.88, 13.86, 12.35, 11.94, 11.61},
    {0, -10.52, -5.75, -21.34, 8.51, -18.66, 10.17, -10.43, 1.38},
    {4, 3.0, 20.54, 7.91, 18.82, 5.92, 17.5, 3.71, 18.32},
    {3, 16.64, 2.82, 15.39, 4.29, 16.63, 8.26, 18.0, 3.15},
};

/* MUSEUM: what stops a fighter. */
Area museum_obstacles[] = {
    {5, -26.94, -17.0, -26.94, -15.0, -8.51, -15.0, -8.51, -17.0},
    {0, -9.21, -27.0, -9.21, -25.0, 9.22, -25.0, 9.22, -27.0},
    {1, -9.21, 24.99, -9.21, 26.99, 9.22, 26.99, 9.22, 24.99},
    {4, 8.5, -17.0, 8.5, -15.0, 26.93, -15.0, 26.93, -17.0},
    {3, -28.43, 15.99, -26.43, 15.99, -26.43, -15.7, -28.43, -15.7},
    {2, 26.3, 15.99, 28.3, 15.99, 28.3, -15.7, 26.3, -15.7},
    {10, -26.94, 14.97, -26.94, 16.97, -8.51, 16.97, -8.51, 14.97},
    {11, 8.5, 14.97, 8.5, 16.97, 26.93, 16.97, 26.93, 14.97},
    {12, 5.96, -10.76, 5.96, -6.02, 8.99, -6.02, 8.99, -10.76},
    {15, -9.02, 6.01, -9.02, 10.75, -5.98, 10.75, -5.98, 6.01},
    {16, -9.02, -10.74, -9.02, -6.0, -5.98, -6.0, -5.98, -10.74},
    {17, 8.67, 6.98, 8.67, 10.79, 15.76, 10.79, 15.76, 6.98},
    {18, -16.08, 6.98, -16.08, 10.79, -8.99, 10.79, -8.99, 6.98},
    {19, -16.08, -10.3, -16.08, -6.49, -8.99, -6.49, -8.99, -10.3},
    {14, 5.96, 6.01, 5.96, 10.75, 8.99, 10.75, 8.99, 6.01},
    {13, 8.67, -10.76, 8.67, -6.96, 15.76, -6.96, 15.76, -10.76},
    {20, -10.5, -15.04, -8.5, -15.04, -8.5, -28.03, -10.5, -28.03},
    {21, 8.52, -15.04, 10.52, -15.04, 10.52, -28.03, 8.52, -28.03},
    {23, -10.52, 27.98, -8.52, 27.98, -8.52, 14.99, -10.52, 14.99},
    {22, 8.46, 27.98, 10.46, 27.98, 10.46, 14.99, 8.46, 14.99},
};

/* MUSEUM: what can be knocked down. */
Area museum_breakables[] = {
    {0, -6.18, -13.43, -3.0, -10.14, 3.0, -10.14, 6.18, -13.43},
    {2, 6.18, 13.43, 3.0, 10.14, -3.0, 10.14, -6.18, 13.43},
    {1, 13.43, -6.18, 10.14, -3.0, 10.14, 3.0, 13.43, 6.18},
    {3, -13.43, 6.18, -10.14, 3.0, -10.14, -3.0, -13.43, -6.18},
};

/* FURNACE: what stops a fighter. */
Area furnace_obstacles[] = {
    {0, -26.93, 13.72, -26.93, 17.08, 4.73, 33.21, 4.73, 29.86},
    {1, -32.85, -17.33, -32.85, 17.2, -26.86, 17.2, -26.86, -17.33},
    {2, 27.84, -17.47, 27.84, 17.06, 33.82, 17.06, 33.82, -17.47},
    {3, -3.21, 28.76, -3.21, 32.11, 28.45, 16.53, 28.45, 13.17},
    {4, -27.86, -17.08, -27.86, -13.73, 3.79, -29.31, 3.79, -32.67},
    {5, -4.43, -32.99, -4.43, -29.64, 27.22, -13.5, 27.22, -16.86},
    {6, 8.04, 14.91, 8.04, 32.38, 9.99, 32.38, 9.99, 14.91},
    {7, 11.89, 13.44, 11.89, 30.92, 13.84, 30.92, 13.84, 13.44},
    {8, 4.19, 18.02, 4.19, 35.5, 6.14, 35.5, 6.14, 18.02},
    {9, 25.05, -18.05, 25.05, -9.16, 28.56, -1.8, 28.56, -18.1},
};

/* Starts trail n of a fighter for a frames; p and q are the places of its two edges on their
   bones. */
void trail_start(int n, unsigned char a, float *p, float *q)
{
    float v[3];
    int k = g->no;
    Trail *r = &trail_records[k][n];
    unsigned char *t;
    float *s;
    float (*m)[12];
    int i, j;

    r->on = 1;
    r->frames = 0;
    r->length = a;
    for (i = 0; i < 3; i++) {
        r->edge1[i] = p[i];
        r->edge2[i] = q[i];
    }
    if (!(g->flag & 0x2000000))
        t = trail_parts;
    else
        t = trail_parts_mirrored;
    ramobj_load(&trail_objects[k][n], 0xD6F, trail_memory[k][n]);
    mtx_push();
    m = g->mtx[0];
    for (i = 0; i < 2; i++) {
        mtx_load(m[t[n * 2 + i]]);
        transform_point_store(v, r->edge1[0], r->edge1[1], r->edge1[2]);
        r->bones[i] = t[n * 2 + i];
        s = r->points[i][0];
        s--;
        for (j = 0; j < 34; j++) {
            *++s = v[0];
            *++s = v[1];
            *++s = v[2];
        }
    }
    mtx_pop();
}

/* Ends all trails of a fighter. */
void player_clear_trails(void)
{
    int idx = g->no;
    int i;

    for (i = 10; i >= 0; i--)
        trail_records[idx][i].on = 0;
}

/* One frame of the task "zanzou". */
void trails_step(void)
{
    if (!(debug_switches & 0x4000000)) {
        if (++cur->place > 16)
            cur->place = debug_switches & 0x4000000;
    }
    player_trails(player0_ptr);
    player_trails(player1_ptr);
}

/* Moves the trails of a fighter on and works out their shape: the two rows of points that
   trail_start set up move along with their bones, and the last 17 steps go into the strip's vertex
   buffer. `out` is used for the call arguments too: that is what puts it first in register
   allocation (r8). */
void player_trails(Player *p)
{
    int id, i, j, k, n;
    Trail *r;
    float *out;
    float (*m1)[12], (*m2)[12];
    float v[3];

    mtx_push();
    id = p->no;
    m1 = p->mtx[0];
    m2 = p->mtx[1];
    for (i = 0; i < 11; i++) {
        r = &trail_records[id][i];
        if (r->on == 0)
            continue;
        if (!(debug_switches & 0x4000000)) {
            if (++r->frames >= r->length) {
                r->on = 0;
                continue;
            }
        }
        mtx_load(m2[r->bones[0]]);
        out = r->points[0][cur->place * 2];
        transform_point_store(out, r->edge1[0], r->edge1[1], r->edge1[2]);
        mtx_load(m1[r->bones[0]]);
        out = r->points[0][cur->place * 2 + 1];
        transform_point_store(out, r->edge1[0], r->edge1[1], r->edge1[2]);
        mtx_load(m2[r->bones[1]]);
        out = r->points[1][cur->place * 2];
        transform_point_store(out, r->edge2[0], r->edge2[1], r->edge2[2]);
        mtx_load(m1[r->bones[1]]);
        out = r->points[1][cur->place * 2 + 1];
        transform_point_store(out, r->edge2[0], r->edge2[1], r->edge2[2]);
        out = (float *)trail_objects[id][i].points;
        n = cur->place * 2 + 1;
        for (j = 0; j < 17; j++) {
            for (k = 0; k < 3; k++) {
                out[(j * 2) * 3 + k] = r->points[0][n][k];
                out[(j * 2 + 1) * 3 + k] = r->points[1][n][k];
            }
            n--;
            n = n >= 0 ? n : 33;
        }
        ramobj_add(&trail_objects[id][i]);
    }
    mtx_pop();
}

/* Draws the trails of both fighters. */
void draw_trails(void)
{
    player_draw_trails(player0_ptr);
    player_draw_trails(player1_ptr);
}

/* Draws the trails of one fighter. */
void player_draw_trails(Player *p)
{
    int idx = p->no;
    int i;

    view_set_priority(2);
    pmg_new_node();
    mtx_push();
    mtx_identity();
    for (i = 0; i < 11; i++)
        if (trail_records[idx][i].on)
            pmg_draw_node_matrix(&trail_objects[idx][i]);
    mtx_pop();
}

/* A fighter flying outside the arena: what stops them, and what they knock down. */
void player_meet_obstacles(Player *o)
{
    int st = 0xA00036C;
    float x, z;

    x = o->gpos.x + o->spd.x * 2.0;
    z = o->gpos.z + o->spd.z * 2.0;
    if (o->flag & 8)
        return;
    if (find_obstacle(x, z) >= 0) {
        if (stage_no == 5) {
            o->spd.x = 0.0f;
            o->spd.z = 0.0f;
        } else {
            o->command_first.w = st;
            o->flag |= 8;
            o->blow_spd.x = 0.0f;
            o->blow_spd.z = 0.0f;
        }
    }
    o->struck_thing = find_breakable(x, z);
}

/* What stops a fighter who flies out of the arena, by stage: the areas and how many there are. */
AreaList obstacle_lists[27] = {
    {0},
    {western_obstacles, 10},
    {ac_carrier_obstacles, 3},
    {room_00_obstacles, 17},
    {great_bm_obstacles},
    {furnace_obstacles, 10},
    {store_obstacles, 18},
    {hangar_obstacles, 8},
    {capsule_obstacles, 12},
    {0},
    {0},
    {0},
    {museum_obstacles, 20},
};

/* The area of the stage that stops a fighter at this place, -1 if none does. x and y pass on to
   find_area in f1 and f2 untouched. */
int find_obstacle(float x, float y)
{
    int i = stage_no;
    int n = obstacle_lists[i].count;
    Area *p = obstacle_lists[i].areas;

    if (n <= 0)
        return -1;
    return find_area(n, p, x, y);
}

/* What such a fighter knocks down, by stage: the areas and how many there are. */
AreaList breakable_lists[27] = {
    {0},
    {western_breakables, 11},
    {ac_carrier_breakables, 5},
    {hangar_obstacles},
    {museum_obstacles},
    {(Area *)obstacle_lists},
    {store_breakables, 6},
    {hangar_breakables, 6},
    {room_00_obstacles},
    {0},
    {0},
    {0},
    {museum_breakables, 4},
};

/* The area of the stage where something is knocked down, -1 if there is none. x and y pass on to
   find_area in f1 and f2 untouched; player_meet_obstacles stores the result, which is find_area's
   (r3 is left as it is when n <= 0). */
int find_breakable(float x, float y)
{
    int i = stage_no;
    int n = breakable_lists[i].count;
    Area *p = breakable_lists[i].areas;

    if (n > 0)
        return find_area(n, p, x, y);
}

/* Which of n four-cornered areas holds the point, -1 if none does. */
int find_area(int n, Area *q, float x, float y)
{
    int j, i, k, id;
    float x0, y0, x1, y1;
    float *v;

    for (j = 0; j < n; j++) {
        id = q[j].no;
        v = q[j].v;
        k = 0;
        for (i = 0; i <= 3; i++) {
            x0 = v[(i * 2) & 7];
            y0 = v[(i * 2 + 1) & 7];
            x1 = v[(i * 2 + 2) & 7];
            y1 = v[(i * 2 + 3) & 7];
            if ((x - x0) * (y1 - y0) - (y - y0) * (x1 - x0) <= 0.0)
                k++;
        }
        if (k == 0)
            return id;
    }
    return -1;
}
