/* FUNC 0x62FD8 0x13C */
typedef struct {
    char pad[0x54];
    int w54;
} Obj;

register Obj *cur asm("r12");

extern signed char F_62F6C(void);
extern int F_637F8(int);
extern int F_631F4(int);
extern int F_6368C(int);
extern int F_63454(int);
extern int F_636FC(int);
extern int F_63754(int);
extern int F_6351C(int);
extern int F_63114(int);
extern int F_63140(int);
extern int F_635FC(int);
extern int F_63308(int);
extern int F_63228(int);
extern int F_63780(int);

void F_62FD8(int v)
{
    if (F_62F6C() != 0)
        return;
    if (v & 1) {
        if (v & 2) {
            v = F_637F8(v);
            if (v & 2) {
                v = F_631F4(v);
                if (v & 2) {
                    v = F_6368C(v);
                    if (v & 2) {
                        v = F_63454(v);
                        if (v & 2) {
                            v = F_636FC(v);
                            if (v & 2) {
                                v = F_63754(v);
                                if (v & 2) {
                                    v = F_6351C(v);
                                }
                            }
                        }
                    }
                }
            }
        }
    } else {
        if (v & 2) {
            v = F_6368C(v);
            if (v & 2) {
                v = F_63114(v);
                if (v & 2) {
                    v = F_63140(v);
                    if (v & 2) {
                        v = F_635FC(v);
                        if (v & 2) {
                            v = F_6351C(v);
                            if (v & 2) {
                                v = F_63308(v);
                                if (v & 2) {
                                    v = F_63228(v);
                                    if (v & 2) {
                                        v = F_63780(v);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    cur->w54 = v;
}
