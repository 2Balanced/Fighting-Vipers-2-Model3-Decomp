/* FUNC 0x60584 0x14C */
extern unsigned char who_plays, champion;
extern signed char entry_costumes[2];
extern int entry_decide_times[2];
extern unsigned int entry_still_times[2];

/* Both chose the same fighter: one of them gets the other costume. Returns whose changed. */
int entry_split_costumes(void)
{
    signed char old[2] = { entry_costumes[0], entry_costumes[1] };
    int r = 0;

    switch (who_plays) {
    case 1:
        entry_costumes[1] = !entry_costumes[0];
        break;
    case 2:
        entry_costumes[0] = !entry_costumes[1];
        break;
    case 3:
        if (champion == 1)
            entry_costumes[1] = !entry_costumes[0];
        else
            entry_costumes[0] = !entry_costumes[1];
        break;
    case 0:
    default:
        if (entry_decide_times[0] != 0 || entry_decide_times[1] != 0) {
            if (entry_decide_times[0] <= entry_decide_times[1])
                entry_costumes[0] = !entry_costumes[1];
            else
                entry_costumes[1] = !entry_costumes[0];
        } else {
            if (entry_still_times[0] >= entry_still_times[1])
                entry_costumes[1] = !entry_costumes[0];
            else
                entry_costumes[0] = !entry_costumes[1];
        }
        break;
    }
    if (entry_costumes[0] != old[0])
        r |= 1;
    if (entry_costumes[1] != old[1])
        r |= 2;
    return r;
}
