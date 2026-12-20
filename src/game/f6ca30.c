/* FUNC 0x6CA30 0x88 */
extern void pmg_draw_model(int);

void F_6CA30(short *t)
{
    int i, j, k = 0;

    for (i = 0; i < 6; i++)
        for (j = 0; j < 6; j++, k++)
            if (t[k] != -1)
                pmg_draw_model(t[k]);
}
