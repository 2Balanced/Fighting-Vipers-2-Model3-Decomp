/* FUNC 0x50D84 0x20 */
#include "camera.h"

extern Camera *camera_ptr;
extern unsigned char camera_test_old_mode;

/* Opens the window CAMERA_TEST: keeps the camera's mode and stops it. */
void camera_test_open(void)
{
    camera_test_old_mode = camera_ptr->cam_mode;
    camera_ptr->cam_mode = 0;
}
