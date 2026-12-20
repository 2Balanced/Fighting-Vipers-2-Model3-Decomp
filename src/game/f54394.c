/* FUNC 0x54394 0x88 */
/* Exchanges the places of two bones; flags says which values change their sign. */
void mirror_swap_places(float *a, float *b, unsigned char flags)
{
    float t, u;

    t = *a;
    if (flags & 1) t = -t;
    u = *b;
    *a = u;
    if (flags & 1) { u = -u; *a = u; }
    *b = t;

    a++;
    t = *a;
    b++;
    if (flags & 2) t = -t;
    u = *b;
    *a = u;
    if (flags & 2) { u = -u; *a = u; }
    *b = t;

    a++;
    t = *a;
    b++;
    if (flags & 4) t = -t;
    u = *b;
    *a = u;
    if (flags & 4) { u = -u; *a = u; }
    *b = t;
}
