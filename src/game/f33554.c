/* FUNC 0x33554 0x3C */
extern void real3d_send(unsigned int, void *, int);

/* Sends e words to a place in the Real3D; its address is made of a kind (2 bits), a unit (4) and a
   word (24). */
void real3d_send_to(int a, int b, int c, void *d, int e)
{
    real3d_send((a << 30) | ((b & 0xF) << 26) | ((c & 0xFFFFFF) << 2), d, e);
}
