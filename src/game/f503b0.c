/* FUNC 0x503B0 0x24 */
/* DATA 0x274A68 */

extern int mirror_angle_pairs[][3];

unsigned int mirror_info2_unit = 0;
int (*mirror_info2_line)[3] = mirror_angle_pairs;

/* The window MIRROR_INFO2 shows a pair of bones that exchange their angles. */
void mirror_info2_step(void)
{
    mirror_info2_line = mirror_angle_pairs + mirror_info2_unit;
}
