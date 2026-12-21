/* FUNC 0x62ED4 0x7C */
/* DATA 0x279724 */
#include "cpu.h"
#include "player.h"

typedef struct {
    void (*choose)(int);
    void (*run)(int);
} Mode;

register Cpu *cur asm("r12");
register Player *g asm("r14");

extern void cpu_run_sequence(void);
extern unsigned char cpu_mirror_buttons(unsigned char);

extern void cpu_choose_mode();
extern void cpu_mode_none();
extern void cpu_mode_turn();
extern void cpu_mode_forward();
extern void cpu_mode_backward();
extern void cpu_mode_rise();
extern void cpu_mode_attack();
extern void cpu_mode_throw();
extern void cpu_mode_close_in();
extern void cpu_mode_cancel();
extern void cpu_mode_guard();
extern void cpu_mode_dodge();
extern void cpu_mode_recover();
extern void cpu_mode_answer_throw();
extern void cpu_mode_shake();
extern void cpu_mode_face();
extern void cpu_mode_guard_attack();

/* The computer player's 16 modes: what chooses the next one, and what runs the mode. */
Mode cpu_modes[] = {
    {cpu_choose_mode, cpu_mode_none},
    {cpu_choose_mode, cpu_mode_turn},
    {cpu_choose_mode, cpu_mode_forward},
    {cpu_choose_mode, cpu_mode_backward},
    {cpu_choose_mode, cpu_mode_rise},
    {cpu_choose_mode, cpu_mode_attack},
    {cpu_choose_mode, cpu_mode_throw},
    {cpu_choose_mode, cpu_mode_close_in},
    {cpu_choose_mode, cpu_mode_cancel},
    {cpu_choose_mode, cpu_mode_guard},
    {cpu_choose_mode, cpu_mode_dodge},
    {cpu_choose_mode, cpu_mode_recover},
    {cpu_choose_mode, cpu_mode_answer_throw},
    {cpu_choose_mode, cpu_mode_shake},
    {cpu_choose_mode, cpu_mode_face},
    {cpu_choose_mode, cpu_mode_guard_attack},
};

/* Chooses the next mode or runs the present one, then presses the buttons of the sequence. */
void cpu_run_mode(void)
{
    cpu_modes[cur->cpu_mode].choose(cur->cpu_flag);
    if (cur->cpu_flag & 4)
        cpu_modes[cur->cpu_mode].run(cur->cpu_flag);
    cpu_run_sequence();
    g->buttons = cpu_mirror_buttons(cur->csw_level);
}
