/* FUNC 0x6D364 0x6C */
extern short energy_vs;

/* The energy for play between two: 180 to 400 in steps of ten, up if a is set. Each wrap is turned
   into masks: mfcr takes the compare's LT bit (rlwinm 5, so v < 401 keeps v) or GT bit (rlwinm 6,
   so v > 179 keeps v). */
void change_energy_vs(signed char a)
{
    short v = energy_vs;

    if (a) {
        v += 10;
        if (v > 400)
            v = 180;
    } else {
        v -= 10;
        if (v < 180)
            v = 400;
    }
    energy_vs = v;
}
