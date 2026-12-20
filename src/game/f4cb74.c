/* FUNC 0x4CB74 0x24 */
extern void *act_thrown_kind(int);

/* Action 42 (NAGE_TSUKAMARE): being held. */
void *act_held(void)
{
    return act_thrown_kind(4);
}
