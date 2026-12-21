/* DATA 0x2742E4 */
/* Names of the state and times of the frame

   main_mode_name and sub_mode_name are the name of the game's state and of the step it is
   in, which the debug screen shows. The rest are the readings of the clock from which the
   load of the processor is worked out. */

unsigned char viper_rank_drawn = 0;

char D_2742E8[8] = "\034";

char *main_mode_name = 0;

char *sub_mode_name = 0;

int irq_interval_ticks = 0;

int irq_length_ticks = 0;

int frame_delay_ticks = 0;

int frame_length_ticks = 0;

int irq_last_start = 0;

int irq_start = 0;

int irq_end = 0;

unsigned int frame_start = 0;

int frame_end = 0;
