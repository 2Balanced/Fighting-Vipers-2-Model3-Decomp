/* RODATA 0xB1982 */
/* Button sequences for the computer player

   cpu_mode_attack takes one of the first eight, by the number of the frame, while the computer's
   fighter runs. The sequences themselves are in cpu_lists.s. */

/* The sequence by the lowest three bits of the frame's number; the last three are never taken. */
const short cpu_run_sequences[] = {1, 246, 371, 441, 521, 624, 281, 281, 0, 0, 0};
