/* FUNC 0x503D4 0x24 */
/* DATA 0x274A70 */

extern int mirror_place_pairs[][3];

int mirror_info3_unit = 0;
int (*mirror_info3_line)[3] = mirror_place_pairs;

/* The window MIRROR_INFO3 shows a pair of bones that exchange their places. */
void mirror_info3_step(void)
{
    mirror_info3_line = mirror_place_pairs + mirror_info3_unit;
}
