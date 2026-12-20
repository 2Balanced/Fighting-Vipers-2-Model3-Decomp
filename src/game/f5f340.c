/* FUNC 0x5F340 0x864 */
/* DATA 0x279691 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[4];
    signed char b8;                /* 0x8 */
} Obj;

typedef struct {
    int w0, w4, w8, wC;
} Pad;

typedef struct {
    char pad0[0x3C];
    unsigned char b3C, b3D;        /* 0x3C */
    char pad3E[0x4B - 0x3E];
    unsigned char b4B;             /* 0x4B */
} Book;

register Obj *cur asm("r12");
register int *g asm("r14"), *g2 asm("r15");

extern Book D_11F024;
extern Pad D_3179CC[];
extern const float D_B1610[2];
extern signed char D_279668[], D_27966C[], D_279670[], D_279674[], D_27967C[];
extern float D_279680[];
extern int D_279694[];
extern int D_581408;
extern unsigned char D_580F00, D_58FDAA;
extern int F_60584(void);
extern void F_5FC64(int), F_5FBA4(void);

unsigned char D_279691 = 0;
unsigned char D_279692 = 0;
unsigned char D_279693 = 0;

void F_5F340(void)
{
    Obj *o = cur;

    D_27967C[o->b8] = D_27967C[o->b8];
    D_27966C[o->b8] = D_279668[o->b8];
    D_279674[o->b8] = D_279670[o->b8];
    D_279694[0]++;
    D_279694[1]++;
    if ((D_580F00 & 0xC0) == 0xC0) {
        if (D_3179CC[o->b8].w4 & 0x800) {
            D_279668[o->b8]--;
            D_279680[o->b8] = D_B1610[o->b8];
            if (D_279668[o->b8] < 0)
                D_279668[o->b8] = 0xE;
        }
        if (D_3179CC[o->b8].w4 & 0x400) {
            D_279668[o->b8]++;
            D_279680[o->b8] = D_B1610[o->b8];
            if (D_279668[o->b8] > 0xE)
                D_279668[o->b8] = 0;
        }
    } else if (D_11F024.b3C != 0 || D_279691 != 0) {
        if (D_3179CC[o->b8].w4 & 0x800) {
            D_279668[o->b8]--;
            D_279680[o->b8] = D_B1610[o->b8];
            if (D_279668[o->b8] < 0)
                D_279668[o->b8] = 0xC;
        }
        if (D_3179CC[o->b8].w4 & 0x400) {
            D_279668[o->b8]++;
            D_279680[o->b8] = D_B1610[o->b8];
            if (D_279668[o->b8] > 0xC)
                D_279668[o->b8] = 0;
        }
    } else if (D_11F024.b3D != 0 && D_11F024.b4B != 0) {
        if (D_3179CC[o->b8].w4 & 0x800) {
            if ((D_3179CC[o->b8].w0 & 0x200) && D_279668[o->b8] == 0 && D_581408 > 0x480) {
                D_279668[o->b8] = 0xC;
                D_279691 = 1;
                D_279693 = 1;
            }
            if (D_279693 == 0) {
                D_279668[o->b8]--;
                D_279680[o->b8] = D_B1610[o->b8];
                if (D_279668[o->b8] < 0)
                    D_279668[o->b8] = 0xB;
            }
        }
        if (D_3179CC[o->b8].w4 & 0x400) {
            if ((D_3179CC[o->b8].w0 & 0x200) && D_581408 > 0x480 && D_279668[o->b8] == 0xA) {
                D_279668[o->b8] = 0xC;
                D_279691 = 1;
                D_279693 = 1;
            }
            if (D_279693 == 0) {
                D_279668[o->b8]++;
                D_279680[o->b8] = D_B1610[o->b8];
                if (D_279668[o->b8] > 0xB)
                    D_279668[o->b8] = 0;
            }
        }
    } else if (D_11F024.b3D != 0 || D_279692 != 0) {
        if (D_3179CC[o->b8].w4 & 0x800) {
            D_279668[o->b8]--;
            D_279680[o->b8] = D_B1610[o->b8];
            if (D_279668[o->b8] < 0)
                D_279668[o->b8] = 0xB;
        }
        if (D_3179CC[o->b8].w4 & 0x400) {
            D_279668[o->b8]++;
            D_279680[o->b8] = D_B1610[o->b8];
            if (D_279668[o->b8] > 0xB)
                D_279668[o->b8] = 0;
        }
    } else {
        if (D_3179CC[o->b8].w4 & 0x800) {
            if ((D_3179CC[o->b8].w0 & 0x200) && D_279668[o->b8] == 0 && D_581408 > 0x480) {
                D_279668[o->b8] = 0xB;
                D_279692 = 1;
                D_279693 = 1;
            }
            if (D_279693 == 0) {
                D_279668[o->b8]--;
                D_279680[o->b8] = D_B1610[o->b8];
                if (D_279668[o->b8] < 0)
                    D_279668[o->b8] = 0xA;
            }
        }
        if (D_3179CC[o->b8].w4 & 0x400) {
            if ((D_3179CC[o->b8].w0 & 0x200) && D_581408 > 0x480 && D_279668[o->b8] == 0xA) {
                D_279668[o->b8] = 0xB;
                D_279692 = 1;
                D_279693 = 1;
            }
            if (D_279693 == 0) {
                D_279668[o->b8]++;
                D_279680[o->b8] = D_B1610[o->b8];
                if (D_279668[o->b8] > 0xA)
                    D_279668[o->b8] = 0;
            }
        }
    }
    D_279693 = 0;
    if (D_279668[0] != D_279668[1] || (D_58FDAA & 3) != 3) {
        if (D_3179CC[o->b8].w8 & 0x200)
            D_279670[o->b8] = !D_279670[o->b8];
        if (D_3179CC[o->b8].w8 & 0x100)
            D_279670[o->b8] = !D_279670[o->b8];
    }
    if (D_279668[o->b8] != D_27966C[o->b8])
        D_279694[o->b8] = 0;
    if (D_279670[o->b8] != D_279674[o->b8] || D_279668[o->b8] != D_27966C[o->b8]) {
        o->w0 &= ~0x20;
        if (D_279668[0] == D_279668[1]) {
            if (D_58FDAA & 1) {
                if (D_58FDAA & 2) {
                    F_5FC64(F_60584());
                    return;
                }
            }
        }
        F_5FBA4();
    }
}
