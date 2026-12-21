/* FUNC 0x73FF0 0x88 */
extern short heli_main_rotor, heli_main_speed, heli_tail_rotor, heli_tail_speed;
extern int *moving_objects[];
extern void object_draw(int *);

/* Moves and draws the moving objects of the stage. */
void stage_draw_objects(void)
{
    int i;
    int *p;

    heli_main_rotor += heli_main_speed;
    heli_tail_rotor += heli_tail_speed;
    for (i = 0; i < 8; i++) {
        p = moving_objects[i];
        if (*p != 0)
            object_draw(p);
    }
}
