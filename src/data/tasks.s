/* RODATA 0x8CEF0 */
# The tasks
#
# The main loop runs these 23 tasks every frame, in this order. A record holds whether the task runs
# from the start, its routine, its number, its work area with the size, and the name the debug windows
# show.

    .include "asm.inc"

    .section .rodata

# The tasks.
# Used by tasks_init, window_draw_task_times, window_draw_task_list.
    .macro  task on, routine, number, work, size, name
    .4byte  \on, \routine, \number, \work, \size, \name
    .endm

entry   task_setups
    .global task_works
    .set    task_works, task_setups + 12
    task    0, entry_task, 0, entry1_work, 256, D_8872A       # entry1
    task    0, entry_task, 1, entry2_work, 256, D_88731       # entry2
    task    0, cpu0, 0, cpu0_work, 256, D_88738               # cpu0
    task    0, cpu1, 1, cpu1_work, 256, D_8873D               # cpu1
    task    0, control, 0, control_work, 256, D_88742         # control
    task    0, player, 0, player0_work, 28672, D_8874A        # player0
    task    0, player, 1, player1_work, 28672, D_88752        # player1
    task    0, coli, 0, coli_work, 256, D_8875A               # coli
    task    0, replay, 0, replay_work, 256, D_8875F          # replay
    task    1, game_disp, 0, game_disp_work, 256, D_88766     # game_disp
    task    1, osage, 0, osage_work, 256, D_88770           # osage
    task    1, joint_pol0, 0, joint_pol0_work, 256, D_88776      # joint_pol0
    task    1, joint_pol1, 1, joint_pol1_work, 256, D_88781      # joint_pol1
    task    1, zanzou, 0, zanzou_work, 256, D_8878C                # zanzou
    task    1, cloth0, 0, cloth0_work, 256, D_88793                # cloth0
    task    1, cloth1, 1, cloth1_work, 256, D_8879A                # cloth1
    task    1, get_game_info, 0, get_game_info_work, 256, D_887A1  # get_game_info
    task    1, effect, 0, effect_work, 49152, D_887AF        # effect
    task    1, efc_snd, 0, efc_snd_work, 256, D_887B6         # efc_snd
    task    1, ramobj, 0, ramobj_work, 256, D_887BE          # ramobj
    task    0, record, 0, record_work, 256, D_887C5          # record
    task    1, camera, 0, camera_work, 1280, D_887CC         # camera
    task    0, trash, 0, trash_work, 256, D_887D3             # trash
