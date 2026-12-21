/* FUNC 0x5024C 0xB0 */
/* RODATA 0xA2320 */
extern void mtx_push(void);
extern void mtx_identity(void);
extern void mtx_turn_y(short);
extern void mtx_turn_x(short);
extern void mtx_vec_to(float *, float, float, float);
extern void mtx_pop(void);
extern float light_dir_x, light_dir_y, light_dir_z;

/* Sets the direction of the light by two angles. */
void set_light_angles(short a, short b)
{
    float out[3];

    mtx_push();
    mtx_identity();
    mtx_turn_y(b);
    mtx_turn_x(a);
    mtx_vec_to(out, 0.0f, 0.0f, 1.0f);
    light_dir_x = out[0];
    light_dir_y = out[1];
    light_dir_z = out[2];
    mtx_pop();
}
