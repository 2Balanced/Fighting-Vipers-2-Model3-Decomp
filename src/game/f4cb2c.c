/* FUNC 0x4CB2C 0x24 */
extern int act_thrown_kind(int);

/* Action 13 (NAGERARE): being thrown. */
int act_thrown(void)
{
    return act_thrown_kind(0);
}
