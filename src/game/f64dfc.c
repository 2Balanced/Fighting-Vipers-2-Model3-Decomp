/* FUNC 0x64DFC 0xDC */
typedef struct {
    char pad[2];
    short v;
    char pad2[2];
} Rec;

extern Rec D_B1A38[];
extern int D_B1C34[];
extern unsigned char D_58FD9F;
extern float D_580D58;
extern int D_581738;

extern void mtx_push(void);
extern void mtx_scale_x(float);
extern void mtx_scale_z(float);
extern void pmg_draw_model(int);
extern void mtx_turn_y(int);
extern void mtx_pop(void);

void F_64DFC(void)
{
    unsigned char i = 0;

    if (D_B1A38[D_58FD9F].v >= 0) {
        mtx_push();
        mtx_scale_x(D_580D58);
        mtx_scale_z(D_580D58);
        for (; i <= 3; i++) {
            if (D_581738 & D_B1C34[i])
                pmg_draw_model(D_B1A38[D_58FD9F].v);
            mtx_turn_y(0x4000);
        }
        mtx_pop();
    }
}
