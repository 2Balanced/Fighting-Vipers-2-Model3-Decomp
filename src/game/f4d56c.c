/* FUNC 0x4D56C 0x24 */
extern int cancel_throw(int);

/* Action 45 (NAGE_CANCEL): a throw that comes to nothing. */
int act_throw_cancel(void)
{
    return cancel_throw(0);
}
