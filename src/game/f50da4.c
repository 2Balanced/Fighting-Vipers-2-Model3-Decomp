/* FUNC 0x50DA4 0x18 */
#include "camera.h"

extern Camera *D_7515C;
extern unsigned char camera_test_old_mode;

/* Closes the window CAMERA_TEST: the camera goes on in the mode it had. */
void camera_test_close(void)
{
    D_7515C->cam_mode = camera_test_old_mode;
}
