/* FUNC 0x47C54 0x3CC */
/* RODATA 0xA1738 */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    char pad0[0x44];
    float f44, f48;                /* 0x44 */
} Obj;

typedef struct Player {
    char pad0[0x44];
    struct Player *w44;            /* 0x44 */
    char pad48[0xDD8 - 0x48];
    float x, y, z;                 /* 0xDD8 */
    char padDE4[0xE20 - 0xDE4];
    float fE20, fE24, fE28, fE2C;  /* 0xE20 */
} Player;

register Obj *cur asm("r12");

extern const Vec D_A1780[];
extern int D_274964;
extern void F_47BA8(Player *, float, float, float);

void F_47C54(Player *p)
{
    Player *o = p->w44;
    float x = p->x;
    float y = p->y;
    float z = p->z;
    float zero = 0;
    float dx, dz, lim, lim2;

    if (z < zero) {
        lim = p->fE20;
        if (-z > lim) {
            dx = 0;
            dz = -z - lim;
            o->x += dx;
            o->z += dz;
            z = -lim;
        }
    } else {
        lim = p->fE28;
        if (z > lim) {
            dx = 0;
            dz = -z + lim;
            o->x += dx;
            o->z += dz;
            z = lim;
        }
    }
    if (x < zero) {
        lim2 = p->fE2C;
        if (-x > lim2) {
            dz = zero;
            dx = -x - lim2;
            o->x += dx;
            o->z += dz;
            x = -lim2;
        }
    } else {
        lim2 = p->fE24;
        if (x > lim2) {
            dz = zero;
            dx = -x + lim2;
            o->x += dx;
            o->z += dz;
            x = lim2;
        }
    }
    F_47BA8(p, x, y, z);
}

void F_47D70(Player *p, float *px, float *pz)
{
    float zero = 0;
    float hit = 0;
    float x = *px;
    float z = *pz;
    float dx = cur->f44;
    float dz = cur->f48;
    float v;

    if (p->fE20 == zero) {
        v = (float)__builtin_fabs(D_A1780[0].x * dx + D_A1780[0].z * dz);
        if (v > 0.5) {
            if (dz > 0.3 || dz < -0.3)
                x += z * dx / dz;
        }
    }
    if (p->fE28 == zero) {
        v = (float)__builtin_fabs(D_A1780[2].x * dx + D_A1780[2].z * dz);
        if (v > 0.5) {
            if (dz > 0.3 || dz < -0.3)
                x += z * dx / dz;
        }
    }
    if (p->fE24 == zero) {
        v = (float)__builtin_fabs(D_A1780[1].x * dx + D_A1780[1].z * dz);
        if (v > 0.5) {
            if (dx > 0.3 || dx < -0.3)
                z += x * dz / dx;
        }
    }
    if (p->fE2C == zero) {
        v = (float)__builtin_fabs(D_A1780[3].x * dx + D_A1780[3].z * dz);
        if (v > 0.5) {
            if (dx > 0.3 || dx < -0.3)
                z += x * dz / dx;
        }
    }
    if (x > zero) {
        if (x > p->fE24) {
            x = p->fE24;
            hit = 1;
        }
    } else {
        if (x < -p->fE2C) {
            x = -p->fE2C;
            hit = 1;
        }
    }
    if (z > zero) {
        if (z > p->fE28) {
            z = p->fE28;
            hit = 1;
        }
    } else {
        if (z < -p->fE20) {
            z = -p->fE20;
            hit = 1;
        }
    }
    *px = x;
    *pz = z;
    D_274964 += hit;
}
