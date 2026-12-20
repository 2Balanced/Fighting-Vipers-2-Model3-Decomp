/* FUNC 0x42E60 0x28 */
extern int set_motion_kind(int, unsigned short);

/* Starts move x for a fighter who was hit, is thrown or falls. One thing differs from set_motion:
   after a fall that turned the fighter, they face the way the body does. */
int set_motion_hurt(unsigned short x)
{
    return set_motion_kind(1, x);
}
