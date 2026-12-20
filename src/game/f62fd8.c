/* FUNC 0x62FD8 0x13C */
#include "cpu.h"

register Cpu *cur asm("r12");

extern signed char cpu_stop_if_attack_landed(void);
extern int cpu_try_guard_attack(int);
extern int cpu_try_rise(int);
extern int cpu_try_recover(int);
extern int cpu_try_cancel(int);
extern int cpu_try_answer_throw(int);
extern int cpu_try_shake(int);
extern int cpu_try_guard(int);
extern int cpu_try_turn(int);
extern int cpu_try_forward(int);
extern int cpu_try_dodge(int);
extern int cpu_try_throw(int);
extern int cpu_try_attack(int);
extern int cpu_try_face(int);

/* Asks the reasons for each mode of the computer player in turn until one is chosen. Other lists
   while it can't act. */
void cpu_choose_mode(int v)
{
    if (cpu_stop_if_attack_landed() != 0)
        return;
    if (v & 1) {
        if (v & 2) {
            v = cpu_try_guard_attack(v);
            if (v & 2) {
                v = cpu_try_rise(v);
                if (v & 2) {
                    v = cpu_try_recover(v);
                    if (v & 2) {
                        v = cpu_try_cancel(v);
                        if (v & 2) {
                            v = cpu_try_answer_throw(v);
                            if (v & 2) {
                                v = cpu_try_shake(v);
                                if (v & 2) {
                                    v = cpu_try_guard(v);
                                }
                            }
                        }
                    }
                }
            }
        }
    } else {
        if (v & 2) {
            v = cpu_try_recover(v);
            if (v & 2) {
                v = cpu_try_turn(v);
                if (v & 2) {
                    v = cpu_try_forward(v);
                    if (v & 2) {
                        v = cpu_try_dodge(v);
                        if (v & 2) {
                            v = cpu_try_guard(v);
                            if (v & 2) {
                                v = cpu_try_throw(v);
                                if (v & 2) {
                                    v = cpu_try_attack(v);
                                    if (v & 2) {
                                        v = cpu_try_face(v);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    cur->cpu_flag = v;
}
