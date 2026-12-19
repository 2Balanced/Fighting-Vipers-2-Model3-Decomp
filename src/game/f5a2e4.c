/* FUNC 0x5A2E4 0xB0 */
/* RODATA 0xB0F98 */
extern int memcpy();
extern void F_3BA30(int, int, int, int);

typedef struct {
    char pad[0xB8];
    unsigned char col;      /* 0xB8 */
    unsigned char row;      /* 0xB9 */
} Obj;

extern Obj *D_7511C, *D_75120;

void F_5A2E4(void)
{
    unsigned short tbl[2][16];

    memcpy(tbl, "", 0x40);
    F_3BA30(tbl[D_7511C->row][D_7511C->col], 5, 7, 0);
    F_3BA30(tbl[D_75120->row][D_75120->col], 0x2f, 7, 0);
}
