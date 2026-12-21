/* FUNC 0x679DC 0x2C */
extern int pmg_flags;
extern float light_dir_x, light_dir_y, light_dir_z;

/* The direction of the light, as a vector. */
void light_set_direction(float a, float b, float c)
{
    int t = pmg_flags;

    light_dir_x = a;
    light_dir_y = b;
    light_dir_z = c;
    pmg_flags = t | 0x2000000;
}
