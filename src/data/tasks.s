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
    task    0, entry_task, 0, entry1_work, 256, entry1_text   # entry1
    task    0, entry_task, 1, entry2_work, 256, entry2_text   # entry2
    task    0, cpu0, 0, cpu0_work, 256, cpu0_text             # cpu0
    task    0, cpu1, 1, cpu1_work, 256, cpu1_text             # cpu1
    task    0, control, 0, control_work, 256, control_text    # control
    task    0, player, 0, player0_work, 28672, player0_text   # player0
    task    0, player, 1, player1_work, 28672, player1_text   # player1
    task    0, coli, 0, coli_work, 256, coli_text             # coli
    task    0, replay, 0, replay_work, 256, replay_text      # replay
    task    1, game_disp, 0, game_disp_work, 256, game_disp_text  # game_disp
    task    1, osage, 0, osage_work, 256, osage_text        # osage
    task    1, joint_pol0, 0, joint_pol0_work, 256, joint_pol0_text  # joint_pol0
    task    1, joint_pol1, 1, joint_pol1_work, 256, joint_pol1_text  # joint_pol1
    task    1, zanzou, 0, zanzou_work, 256, zanzou_text            # zanzou
    task    1, cloth0, 0, cloth0_work, 256, cloth0_text            # cloth0
    task    1, cloth1, 1, cloth1_work, 256, cloth1_text            # cloth1
    task    1, get_game_info, 0, get_game_info_work, 256, get_game_info_text  # get_game_info
    task    1, effect, 0, effect_work, 49152, effect_text    # effect
    task    1, efc_snd, 0, efc_snd_work, 256, efc_snd_text    # efc_snd
    task    1, ramobj, 0, ramobj_work, 256, ramobj_text      # ramobj
    task    0, record, 0, record_work, 256, record_text      # record
    task    1, camera, 0, camera_work, 1280, camera_text     # camera
    task    0, trash, 0, trash_work, 256, trash_text          # trash
