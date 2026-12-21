/* RODATA 0xB1962 */
/* Button sequences for the computer player

   cpu_mode_recover takes one of the eight, by the number of the frame. The sequences
   themselves are in cpu_lists.s. */

/* The sequence by the lowest three bits of the frame's number. */
const short cpu_recover_sequences[] = {624, 632, 637, 641, 642, 644, 646, 645};
