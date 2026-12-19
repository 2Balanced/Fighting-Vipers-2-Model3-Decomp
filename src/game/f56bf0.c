/* FUNC 0x56BF0 0xDC */
extern int D_115754;
extern void F_5648(void);
extern void F_1FC0(void);
extern void F_213C(void);
extern void F_67874(void);
extern void F_678AC(int);
extern void F_6264(void);
extern void F_2610(float, float, float);
extern void F_24B0(int);
extern void F_2430(int);
extern void F_23B0(int);
extern void F_6B3C();
extern void F_201C(void);
extern void F_56BC(void);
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
    F_5648();
    F_1FC0();
    F_213C();
    F_67874();
    F_678AC(3);
    F_6264();
    F_2610(D_581468, D_58146C, D_581470);
    F_24B0(D_580ECA << 8);
    F_2430(D_580EC6 << 8);
    F_23B0(D_580EC2 << 8);
    F_6B3C(D_115754);
    F_201C();
    F_56BC();
}
