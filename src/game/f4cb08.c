/* FUNC 0x4CB08 0x24 */
extern int act_throw_kind(int);

/* Action 12 (NAGE): throwing. */
int act_throw(void)
{
    return act_throw_kind(0);
}
