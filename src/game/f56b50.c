/* FUNC 0x56B50 0xA0 */
#include "model.h"

extern int polygon_ram_next;
extern int CROM_MODEL_COUNT;
extern void crom_bank(int);
extern void end_frame(void);
extern void send_model(int);

extern ModelData CROM_MODEL_DATA[];

/* Sends all models of the program to the graphics board, behind the first 0x10000 words. Nothing
   calls it. The count is read into a local before end_frame because the code loads it there and
   keeps it across the calls. */
void send_all_models(void)
{
    int i, n;

    crom_bank(1);
    polygon_ram_next = 0x10000;
    n = CROM_MODEL_COUNT;
    end_frame();
    for (i = 0; i < n; i++)
        if (CROM_MODEL_DATA[i].size)
            send_model(i);
    crom_bank(3);
}
