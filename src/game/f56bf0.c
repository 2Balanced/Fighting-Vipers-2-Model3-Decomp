/* FUNC 0x56BF0 0xDC */
extern int D_115754;
extern void pmg_push_state(void);
extern void mtx_push(void);
extern void mtx_identity(void);
extern void F_67874(void);
extern void F_678AC(int);
extern void pmg_open_node(void);
extern void mtx_translate(float, float, float);
extern void mtx_rot_z_back(int);
extern void mtx_rot_y_back(int);
extern void mtx_rot_x_back(int);
extern void pmg_draw_model();
extern void mtx_pop(void);
extern void pmg_pop_state(void);
extern void F_56CCC(void *);

typedef struct { int a; int b; } Slot;
extern Slot D_FFDCB000[];
extern float D_581468, D_58146C, D_581470;
extern unsigned short D_580ECA, D_580EC6, D_580EC2;

void F_56BF0(void)
{
    /* The frame (0x40C0) has room for 0x40A0 bytes below s that the code
       never touches: an unused local buffer, kept for the layout. */
    char buf[0x40A0];
    struct { short a; short b; } s;
    short *p = (short *)&D_115754;

    if (D_FFDCB000[D_115754].a != 0) {
        s.a = p[1];
        s.b = -1;
        F_56CCC(&s);
    }
    pmg_push_state();
    mtx_push();
    mtx_identity();
    F_67874();
    F_678AC(3);
    pmg_open_node();
    mtx_translate(D_581468, D_58146C, D_581470);
    mtx_rot_z_back(D_580ECA << 8);
    mtx_rot_y_back(D_580EC6 << 8);
    mtx_rot_x_back(D_580EC2 << 8);
    pmg_draw_model(D_115754);
    mtx_pop();
    pmg_pop_state();
}
