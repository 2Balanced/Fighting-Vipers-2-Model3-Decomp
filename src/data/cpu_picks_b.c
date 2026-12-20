/* RODATA 0xB1982 */
/* Button sequences for the computer player

   F_63AA0 takes one of the first eight, by the number of the frame. The sequences themselves
   are in cpu_lists.s. */

/* The sequence by the lowest three bits of the frame's number; the last three are never taken. */
const short D_B1982[] = {1, 246, 371, 441, 521, 624, 281, 281, 0, 0, 0};
