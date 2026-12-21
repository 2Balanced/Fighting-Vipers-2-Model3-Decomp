/* FUNC 0x50DA4 0x18 */
#include "camera.h"

extern Camera *camera_ptr;
extern unsigned char camera_test_old_mode;

/* Closes the window CAMERA_TEST: the camera goes on in the mode it had. */
void camera_test_close(void)
{
    camera_ptr->cam_mode = camera_test_old_mode;
}
