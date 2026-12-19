/* FUNC 0x32448 0x200 */
extern int D_580BEC;
extern int D_580C08[], D_580C6C[], D_300144[];
extern volatile int D_F118000C;
extern void F_335A0();
extern void F_A030(void), F_33B04(void), F_3C90(void), F_3C54(void);
extern void F_9088();
extern void F_9934(int, int, int);

void F_32448(void)
{
    int src[4];
    int dst[2];
    int one[2];

    one[1] = 0;
    one[0] = 1;
    src[1] = 0;
    src[0] = 1;
    F_335A0(dst, src, one, D_580BEC + 0x20, 0, 0, 8, 5, D_580C08);
    F_A030();
    F_A030();
    F_A030();
    F_33B04();
    F_A030();
    F_A030();
    F_A030();
    F_3C90();
    src[0] = 0x4000000;
    F_335A0(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C08);
    D_F118000C = 0x3000000;
    F_9088(0xD4347);
    F_9934(4, 2, 0x42);
    F_9934(0x10, 4, 0x80000000);
    F_9088(0xD4347);
    F_9934(4, 2, 0x42);
    F_9934(0x10, 4, 0x80000000);
    F_3C54();
    F_A030();
    F_A030();
    F_A030();
    src[0] = 0;
    F_335A0(dst, src, D_300144, D_580BEC + 0x19, 0, 0, 0xA, 5, D_580C6C);
    src[1] = 0;
    src[2] = 0;
    F_335A0(dst, src, D_300144, D_580BEC + 0x62, 0, 0, 0xB, 5, D_580C6C);
    F_A030();
    F_A030();
}
