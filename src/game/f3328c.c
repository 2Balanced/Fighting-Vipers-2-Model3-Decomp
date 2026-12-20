/* FUNC 0x3328C 0x50 */
extern void real3d_loading_on(void *);
extern int load_texture_list();
extern int real3d_loading_off();

/* Loads a list of textures of kind 0. Nothing calls it. */
void load_texture_list_0(void *p)
{
    real3d_loading_on(p);
    load_texture_list(p, 0);
    real3d_loading_off();
}
