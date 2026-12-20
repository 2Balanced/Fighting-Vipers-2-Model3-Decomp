/* FUNC 0x42E38 0x28 */
extern int set_motion_kind(int, unsigned short);

/* Starts move x. */
int set_motion(unsigned short x)
{
    return set_motion_kind(0, x);
}
