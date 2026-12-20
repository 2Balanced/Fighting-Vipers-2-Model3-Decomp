/* FUNC 0x5BBAC 0x90 */
typedef struct {
    unsigned short x;
    unsigned short y;
} Place;

extern unsigned char D_279638[];
extern void erase_picture(int, int, int, int);

/* Takes the stick of side idx away. */
void erase_shake_stick(unsigned char idx)
{
    Place tbl[2] = {{5, 9}, {53, 9}};

    erase_picture(0x5f, tbl[idx].x, tbl[idx].y, 0);
    D_279638[idx] = 0;
}
