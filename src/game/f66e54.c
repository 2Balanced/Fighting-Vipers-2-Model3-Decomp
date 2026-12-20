/* FUNC 0x66E54 0xB0 */
extern int D_581950;
extern int D_581738;
extern unsigned char D_2797A8;
extern void pmg_draw_model(int);

/* Three walls of the building around the ring of the stage STORE, until they are knocked down. */
void store_draw_pieces(void)
{
    int flags = D_581950;

    if ((D_2797A8 | (D_581738 & 0x40000000)) != 0 && !(flags & 2))
        pmg_draw_model(0x5f8);
    if ((D_2797A8 | (D_581738 & 0x20000000)) != 0 && !(flags & 8))
        pmg_draw_model(0x5fa);
    if ((D_2797A8 | (D_581738 & 0x10000000)) != 0 && !(flags & 4))
        pmg_draw_model(0x5f9);
}
