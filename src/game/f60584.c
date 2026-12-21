/* FUNC 0x60584 0x14C */
extern unsigned char who_plays, champion;
extern signed char D_279670[2];
extern int D_279688[2];
extern unsigned int D_279694[2];

/* Both chose the same fighter: one of them gets the other costume. Returns whose changed. */
int entry_split_costumes(void)
{
    signed char old[2] = { D_279670[0], D_279670[1] };
    int r = 0;

    switch (who_plays) {
    case 1:
        D_279670[1] = !D_279670[0];
        break;
    case 2:
        D_279670[0] = !D_279670[1];
        break;
    case 3:
        if (champion == 1)
            D_279670[1] = !D_279670[0];
        else
            D_279670[0] = !D_279670[1];
        break;
    case 0:
    default:
        if (D_279688[0] != 0 || D_279688[1] != 0) {
            if (D_279688[0] <= D_279688[1])
                D_279670[0] = !D_279670[1];
            else
                D_279670[1] = !D_279670[0];
        } else {
            if (D_279694[0] >= D_279694[1])
                D_279670[1] = !D_279670[0];
            else
                D_279670[0] = !D_279670[1];
        }
        break;
    }
    if (D_279670[0] != old[0])
        r |= 1;
    if (D_279670[1] != old[1])
        r |= 2;
    return r;
}
