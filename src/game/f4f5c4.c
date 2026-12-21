/* FUNC 0x4F5C4 0x44 */
/* RODATA 0xA22F0 */
extern int camera_work;
extern float test_model_x, test_model_y, test_model_z;

/* Opens the window POLYGON_TEST: the model stands 5 in front of the camera. */
void polygon_test_open(void)
{
    camera_work |= 0x8000;
    test_model_x = 0.0f;
    test_model_y = 0.0f;
    test_model_z = -5.0f;
}
