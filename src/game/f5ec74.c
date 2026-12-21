/* FUNC 0x5EC74 0x38 */
extern char tiles_sudden_death[];
extern void draw_tiles(char *, int, int, int, int);

/* Draws SUDDEN DEATH. */
void draw_sudden_death(void)
{
    draw_tiles(tiles_sudden_death, 0x2E, 0x12, 0x14, 0);
}
