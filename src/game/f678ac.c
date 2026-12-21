/* FUNC 0x678AC 0x114 */
extern int pmg_flags, view_priority, D_5810C8, D_5810CC, D_5810D0, D_5810D4, view_angle;
extern int view_angle_right, view_angle_left, view_angle_bottom, view_angle_top;
extern float view_window_left, view_window_top, view_window_right, view_window_bottom;

/* The priority of the next node, 0 to 3. */
void view_set_priority(int x)
{
    view_priority = x;
    pmg_flags |= 0x20000000;
}

void F_678C8(int x)
{
    D_5810CC = x;
    pmg_flags |= 0x20000000;
}

void F_678E4(int x)
{
    D_5810C8 = x;
    pmg_flags |= 0x20000000;
}

void F_67900(int x)
{
    D_5810D0 = x;
    pmg_flags |= 0x20000000;
}

void F_6791C(int x)
{
    D_5810D4 = x;
    pmg_flags |= 0x20000000;
}

/* The part of the screen the next node draws to. Nothing calls it. */
void view_set_window(float a, float b, float c, float d)
{
    view_window_left = a;
    view_window_top = b;
    view_window_right = c;
    view_window_bottom = d;
    pmg_flags |= 3;
}

/* The angle of view of the next node. Nothing calls it. */
void view_set_angle(int x)
{
    view_angle = x;
    pmg_flags |= 0x10000000;
    pmg_flags &= ~0x40000000;
}

/* The angle of view of the next node, by the angles of the four edges. Nothing calls it. */
void view_set_edge_angles(int a, int b, int c, int d)
{
    view_angle_left = a;
    view_angle_right = b;
    view_angle_top = c;
    view_angle_bottom = d;
    pmg_flags |= 0x50000000;
}
