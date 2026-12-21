/* FUNC 0x4F608 0x14 */
extern unsigned int camera_work;

/* Closes the windows with a model: the game's picture comes back. */
void model_test_close(void)
{
    camera_work &= ~0x8000;
}
