/* FUNC 0x332DC 0x50 */
extern void real3d_loading_on(void);
extern void load_texture_list();
extern void real3d_loading_off(void);

/* Loads a list of textures of kind 1. Nothing calls it. */
void load_texture_list_1(void *p)
{
    real3d_loading_on();
    load_texture_list(p, 1);
    real3d_loading_off();
}
