/* FUNC 0x4F608 0x14 */
extern unsigned int D_71B200;

/* Closes the windows with a model: the game's picture comes back. */
void model_test_close(void)
{
    D_71B200 &= ~0x8000;
}
