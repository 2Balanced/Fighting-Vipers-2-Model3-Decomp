/* FUNC 0x66DAC 0xA8 */
extern int D_581738;
extern void mtx_push(void);
extern void pmg_draw_model(int);
extern void mtx_pop(void);

/* The columns outside the ring of the stage ROOM_00, some of them broken: a model at two of the walls
   and one at each corner, when the camera sees them. */
void room_00_draw_surroundings(void)
{
    mtx_push();
    if (D_581738 < 0)
        pmg_draw_model(0x953);
    if (D_581738 & 0x80000)
        pmg_draw_model(0x955);
    if (D_581738 & 0x40000)
        pmg_draw_model(0x951);
    if (D_581738 & 0x20000000)
        pmg_draw_model(0x952);
    if (D_581738 & 0x20000)
        pmg_draw_model(0x950);
    if (D_581738 & 0x10000)
        pmg_draw_model(0x954);
    mtx_pop();
}
