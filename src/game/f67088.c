/* FUNC 0x67088 0xE0 */
/* RODATA 0xB1FC4 */
typedef struct {
    float x, y, z;
    unsigned short a;
    unsigned short b;
} Vec;

typedef struct {
    char pad[2];
    unsigned short b;
} Ctrl;

extern Ctrl D_5819F8;
extern void mtx_push(void);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern void mtx_turn_y(int);
extern void mtx_turn_z(int);
extern void pmg_draw_model(int);
extern void mtx_pop(void);

void F_67088(void)
{
    Vec v[4] = {
        { 1075.6f, 69.8f, 3976.4f, 0, 5032 },
        { 951.6f, 62.5f, 3951.2f, 16384, 5032 },
        { 759.9f, 62.5f, 4017.2f, 32768, 5032 },
        { 819.3f, 69.8f, 4189.5f, 49152, 5032 }
    };
    unsigned char i;

    for (i = 0; i <= 3; i++) {
        mtx_push();
        mtx_translate(v[i].x, v[i].y, v[i].z);
        mtx_scale(100.0f, 100.0f, 100.0f);
        mtx_turn_y(v[i].a + D_5819F8.b * 0x80);
        mtx_turn_z(0x2000);
        pmg_draw_model(v[i].b);
        mtx_pop();
    }
}
