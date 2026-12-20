/* RODATA 0xA1168 */
/* DATA 0x274368 */
/* Switches of the debug windows

   D_274378 is 1 while the debug windows run, D_27437C while they are drawn. The six counters
   belong to window_double_press, which repeats a key that is held. D_27439C is the address of
   the list with the names of the motions in the data ROM (include/motions.inc). */

short D_274368[] = {3855, 0};

char *D_27436C[] = {"DIS", "EN "};

int D_274374 = 0;

int D_274378 = 0;

int D_27437C[] = {0, 0};

int D_274384 = 0;

int D_274388 = 0;

int D_27438C = 0;

int D_274390 = 0;

int D_274394 = 0;

int D_274398 = 0;

void *D_27439C = 0;
