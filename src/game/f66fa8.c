/* FUNC 0x66FA8 0xE0 */
/* RODATA 0xB1F80 */
typedef struct {
    float x, y, z;
    unsigned short a, b;
} Rec;

extern void mtx_push(void);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern void mtx_turn_y(int);
extern void mtx_turn_z(int);
extern void pmg_draw_model(int);
extern void mtx_pop(void);
extern unsigned short D_5819F8[];

void F_66FA8(void)
{
    Rec tbl[4] = {
        { 111.7f, 95.3f, 3759.9f, 0, 5033 },
        { 460.0f, 95.3f, 3469.5f, 16384, 5033 },
        { 292.1f, 84.3f, 3435.0f, 32768, 5033 },
        { 30.8f, 84.3f, 3525.0f, 49152, 5033 }
    };
    unsigned char i;

    for (i = 0; i <= 3; i++) {
        mtx_push();
        mtx_translate(tbl[i].x, tbl[i].y, tbl[i].z);
        mtx_scale(100.0f, 100.0f, 100.0f);
        mtx_turn_y(tbl[i].a + (D_5819F8[1] << 7));
        mtx_turn_z(0x2000);
        pmg_draw_model(tbl[i].b);
        mtx_pop();
    }
}
