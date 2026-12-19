/* FUNC 0x5C050 0x644 */
typedef struct {
    char pad0[0x180];
    unsigned char b180[2];         /* 0x180 */
} Book;

extern Book D_11F024;
extern unsigned char D_580D7C;
extern signed char D_580D75, D_580D7A;
extern int D_5819F8;
extern const unsigned char D_B30D4[];
extern void F_3BA30(int, int, int, int);
extern void F_3BDB8(int, int, int, int);
extern void F_5D020(void);

#define CREDITS(p, x) { \
    Book *b = &D_11F024; \
    if (b->b180[p] < 10) { \
        F_3BA30(b->b180[p] + 0x62, x, 0x2D, 0); \
        if (D_580D7A > 1) { \
            F_3BA30(0x6C, x + 2, 0x2D, 0); \
            F_3BA30(D_580D7A + 0x62, x + 4, 0x2D, 0); \
        } \
    } else { \
        hi = b->b180[p] / 10; \
        F_3BA30(hi + 0x62, x, 0x2D, 0); \
        lo = b->b180[p] % 10; \
        F_3BA30(lo + 0x62, x + 2, 0x2D, 0); \
        if (D_580D7A > 1) { \
            F_3BA30(0x6C, x + 4, 0x2D, 0); \
            F_3BA30(D_580D7A + 0x62, x + 6, 0x2D, 0); \
        } \
    } \
}


void F_5C050(void)
{
    signed char hi, lo;
    if (D_580D7C == 0) {
        if (D_580D75 == 0x1B) {
            if ((D_5819F8 & 0x1F) <= 0x18)
                F_3BA30(0x73, 0x12, 0x2A, 0);
            else
                F_3BDB8(0x73, 0x12, 0x2A, 0);
            F_3BA30(0x70, 2, 0x2D, 0);
        } else {
            if (D_11F024.b180[0] == 0) {
                if ((D_5819F8 & 0x1F) <= 0x18)
                    F_3BA30(0x71, 0x16, 0x2A, 0);
                else
                    F_3BDB8(0x73, 0x12, 0x2A, 0);
            } else if (D_11F024.b180[0] < D_580D7A) {
            if ((D_5819F8 & 0x1F) <= 0x18)
                F_3BA30(0x72, 0x12, 0x2A, 0);
            else
                F_3BDB8(0x73, 0x12, 0x2A, 0);
            } else {
            if ((D_5819F8 & 0x1F) <= 0x18)
                F_3BA30(0x73, 0x12, 0x2A, 0);
            else
                F_3BDB8(0x73, 0x12, 0x2A, 0);
            }
            F_3BA30(0x6F, 1, 0x2D, 0);
            CREDITS(0, 0xF)
        }
    } else {
        if (D_B30D4[D_580D75] == 0x1B) {
            if ((D_5819F8 & 0x1F) <= 0x18) {
                F_3BA30(0x73, 2, 0x2A, 0);
                F_3BA30(0x73, 0x22, 0x2A, 0);
            } else {
                F_3BDB8(0x73, 2, 0x2A, 0);
                F_3BDB8(0x73, 0x22, 0x2A, 0);
            }
            F_3BA30(0x70, 2, 0x2D, 0);
            F_3BA30(0x70, 0x2E, 0x2D, 0);
        } else {
            if (D_11F024.b180[0] == 0) {
                if ((D_5819F8 & 0x1F) <= 0x18)
                    F_3BA30(0x71, 2, 0x2A, 0);
                else
                    F_3BDB8(0x73, 2, 0x2A, 0);
            } else if (D_11F024.b180[0] < D_580D7A) {
            if ((D_5819F8 & 0x1F) <= 0x18)
                F_3BA30(0x72, 2, 0x2A, 0);
            else
                F_3BDB8(0x73, 2, 0x2A, 0);
            } else {
            if ((D_5819F8 & 0x1F) <= 0x18)
                F_3BA30(0x73, 2, 0x2A, 0);
            else
                F_3BDB8(0x73, 2, 0x2A, 0);
            }
            F_3BA30(0x6F, 1, 0x2D, 0);
            CREDITS(0, 0xF)
            if (D_11F024.b180[1] == 0) {
                if ((D_5819F8 & 0x1F) <= 0x18)
                    F_3BA30(0x71, 0x2A, 0x2A, 0);
                else
                    F_3BDB8(0x73, 0x22, 0x2A, 0);
            } else if (D_11F024.b180[1] < D_580D7A) {
            if ((D_5819F8 & 0x1F) <= 0x18)
                F_3BA30(0x72, 0x23, 0x2A, 0);
            else
                F_3BDB8(0x73, 0x22, 0x2A, 0);
            } else {
            if ((D_5819F8 & 0x1F) <= 0x18)
                F_3BA30(0x73, 0x22, 0x2A, 0);
            else
                F_3BDB8(0x73, 0x22, 0x2A, 0);
            }
            F_3BA30(0x6F, 0x28, 0x2D, 0);
            CREDITS(1, 0x36)
        }
    }
    F_5D020();
}
