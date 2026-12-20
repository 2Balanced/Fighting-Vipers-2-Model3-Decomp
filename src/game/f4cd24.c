/* FUNC 0x4CD24 0x24 */
extern int act_thrown_kind(int);

/* Action 37 (AIR_NAGERARE): being thrown in the air. */
int act_air_thrown(void)
{
    return act_thrown_kind(1);
}
