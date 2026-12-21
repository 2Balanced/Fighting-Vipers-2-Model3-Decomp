/* FUNC 0x50D84 0x20 */
#include "camera.h"

extern Camera *D_7515C;
extern unsigned char camera_test_old_mode;

/* Opens the window CAMERA_TEST: keeps the camera's mode and stops it. */
void camera_test_open(void)
{
    camera_test_old_mode = D_7515C->cam_mode;
    D_7515C->cam_mode = 0;
}
