/* DATA 0x2750D4 */
/* What the loader of textures is doing

   The debug window TEX shows them: the most pieces unpacked in one frame, the queue being
   worked on (99 for none), time, runs, and whether a piece is on its way to the board. */

int lzss_max_comp = 0;

int texture_retry_queue = 99;

int dma_time = 0;

int tex_exec_count = 0;

int tex_trans = 0;
