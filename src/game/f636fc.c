/* FUNC 0x636FC 0x58 */
#include "cpu.h"

register Cpu *cur asm("r12");

extern int cpu_random(int);
extern int cpu_set_mode(int, int);

/* Chooses mode 12 (nagekaeshi) while it can answer a throw, by chance. */
int cpu_try_answer_throw(int arg)
{
    int result = arg;
    if (arg & 0x100000) {
        int val = cpu_random(arg);
        unsigned int a = (unsigned char)(val & 0xFF);
        unsigned int b = cur->rate.kaeshi;
        if (a < b) {
            result = cpu_set_mode(arg, 12);
        }
    }
    return result;
}
