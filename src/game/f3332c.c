/* FUNC 0x3332C 0x50 */
extern void real3d_loading_on(void);
extern int load_texture_list();
extern void real3d_loading_off(void);

/* Loads a list of textures of kind 2. Nothing calls it. */
void load_texture_list_2(void *p)
{
    real3d_loading_on();
    load_texture_list(p, 2);
    real3d_loading_off();
}
