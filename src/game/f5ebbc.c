/* FUNC 0x5EBBC 0xB8 */
/* RODATA 0xB1598 */
/* DATA 0x279656 */
extern int vblank_count;
extern void copy_tile_colors(int, int, int, int);

unsigned char name_glow_step = 0;

/* Thirty pictures by their addresses, up and back down; a new one every eighth frame. */
const int name_glow[] = {
    0x2786A4, 0x278784, 0x278864, 0x278944, 0x278A24, 0x278B04, 0x278BE4, 0x278CC4, 0x278DA4,
    0x278E84, 0x278F64, 0x279044, 0x279124, 0x279204, 0x2792E4, 0x2793C4, 0x2792E4, 0x279204,
    0x279124, 0x279044, 0x278F64, 0x278E84, 0x278DA4, 0x278CC4, 0x278BE4, 0x278B04, 0x278A24,
    0x278944, 0x278864, 0x278784,
};

/* The letters of the name entry glow. */
void glow_name_colors(void)
{
    int buf[30];
    unsigned char i;

    memcpy(buf, name_glow, 0x78);
    if (!(vblank_count & 7)) {
        for (i = 0; i <= 10; i++)
            copy_tile_colors(buf[name_glow_step], i + 10, 0, 0x38);
        if (++name_glow_step > 29)
            name_glow_step = 0;
    }
}
