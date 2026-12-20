/* FUNC 0x4CD00 0x24 */
extern int act_throw_kind(int);

/* Action 34 (AIR_NAGE): a throw in the air. */
int act_air_throw(void)
{
    return act_throw_kind(1);
}
