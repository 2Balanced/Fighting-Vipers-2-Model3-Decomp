/* FUNC 0x4F5C4 0x44 */
/* RODATA 0xA22F0 */
extern int D_71B200;
extern float D_581468, D_58146C, D_581470;

/* Opens the window POLYGON_TEST: the model stands 5 in front of the camera. */
void polygon_test_open(void)
{
    D_71B200 |= 0x8000;
    D_581468 = 0.0f;
    D_58146C = 0.0f;
    D_581470 = -5.0f;
}
