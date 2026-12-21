/* RODATA 0xA1168 */
/* DATA 0x27436C */
/* Switches of the debug windows

   windows_active is 1 while the debug windows run, windows_visible while they are drawn. The
   six counters belong to window_double_press, which looks for a button pressed twice. motion_names
   is the address of the list with the names of the motions in the data ROM
   (include/motions.inc). */

char *task_enable_names[] = {"DIS", "EN "};

int no_sub_mode_name = 0;

int windows_active = 0;

int windows_visible[] = {0, 0};

int window_take_pressed = 0;

int window_take_frames = 0;

int window_close_pressed = 0;

int window_close_frames = 0;

int window_open_pressed = 0;

int window_open_frames = 0;

void *motion_names = 0;
