/* FUNC 0x4D590 0x24 */
extern int cancel_throw(int);

/* Action 46 (NAGERARE_CANCEL): the throw comes to nothing, for the one who was to be thrown. */
int act_thrown_cancel(void)
{
    return cancel_throw(1);
}
