/* FUNC 0x4CD6C 0x24 */
extern int act_thrown_kind(int);

/* Action 39 (AIRZ_NAGERARE): being thrown by somebody who jumps. */
int act_airz_thrown(void)
{
    return act_thrown_kind(2);
}
