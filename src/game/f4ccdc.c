/* FUNC 0x4CCDC 0x24 */
extern int act_throw_kind(int);

/* Action 30 (KABE_NAGE): a throw at the wall. */
int act_wall_throw(void)
{
    return act_throw_kind(5);
}
