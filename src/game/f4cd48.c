/* FUNC 0x4CD48 0x24 */
extern int act_throw_kind(int);

/* Action 38 (AIRZ_NAGE): throws somebody on the ground out of a jump. */
int act_airz_throw(void)
{
    return act_throw_kind(2);
}
