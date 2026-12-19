/* FUNC 0x5043C 0x98 */
/* RODATA 0xA2328 */
typedef struct {
    char pad[0x1A3A];
    short state;                    /* 0x1A3A */
} Obj;

void F_5043C(Obj *o, char **out)
{
    switch (o->state) {
    case 0:    *out = "TA_KAMAE"; return;
    case 0x80: *out = "SY_KAMAE"; return;
    case 3:    *out = "TA_GUARD"; return;
    case 0x83: *out = "SY_GUARD"; return;
    case 4:    *out = "DOWN"; return;
    default:   *out = "OTHER"; return;
    }
}
