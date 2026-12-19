/* FUNC 0x68A54 0x48 */
typedef struct {
    char pad[0x54];
    int flags;   /* 0x54 */
} Obj;

register void *g14 asm("r14");
register void *g15 asm("r15");

extern void F_68A9C(Obj *, void *);

void F_68A54(Obj *obj)
{
    if (obj->flags & 1) {
        F_68A9C(obj, g14);
        F_68A9C(obj, g15);
    }
}
