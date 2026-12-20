/* FUNC 0x56B50 0xA0 */
#include "model.h"

extern int D_580D44;
extern int D_FFDC5000;
extern void crom_bank(int);
extern void end_frame(void);
extern void send_model(int);

extern ModelData D_FFDCB000[];

/* Sends all models of the program to the graphics board, behind the first 0x10000 words. Nothing
   calls it. The count is read into a local before end_frame because the code loads it there and
   keeps it across the calls. */
void send_all_models(void)
{
    int i, n;

    crom_bank(1);
    D_580D44 = 0x10000;
    n = D_FFDC5000;
    end_frame();
    for (i = 0; i < n; i++)
        if (D_FFDCB000[i].size)
            send_model(i);
    crom_bank(3);
}
