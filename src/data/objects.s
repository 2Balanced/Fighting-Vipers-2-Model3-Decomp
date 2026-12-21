/* RODATA 0x75108 */
# The work areas of the tasks
#
# Where the work area of each task is, in the order of tasks.s. Much of the game starts from here:
# player0_ptr is player 1, player1_ptr player 2.

    .include "asm.inc"

    .section .rodata

# entry1
entry   entry1_ptr
    .4byte  entry1_work

# entry2
entry   entry2_ptr
    .4byte  entry2_work

# cpu0
entry   cpu0_ptr
    .4byte  cpu0_work

# cpu1
entry   cpu1_ptr
    .4byte  cpu1_work

# control
entry   control_ptr
    .4byte  control_work

# player0
entry   player0_ptr
    .4byte  player0_work

# player1
entry   player1_ptr
    .4byte  player1_work

# coli
entry   coli_ptr
    .4byte  coli_work

# replay
entry   replay_ptr
    .4byte  replay_work

# game_disp
entry   game_disp_ptr
    .4byte  game_disp_work

# osage
entry   osage_ptr
    .4byte  osage_work

# joint_pol0
entry   joint_pol0_ptr
    .4byte  joint_pol0_work

# joint_pol1
entry   joint_pol1_ptr
    .4byte  joint_pol1_work

# zanzou
entry   zanzou_ptr
    .4byte  zanzou_work

# cloth0
entry   cloth0_ptr
    .4byte  cloth0_work

# cloth1
entry   cloth1_ptr
    .4byte  cloth1_work

# get_game_info
entry   get_game_info_ptr
    .4byte  get_game_info_work

# effect
entry   effect_ptr
    .4byte  effect_work

# efc_snd
entry   efc_snd_ptr
    .4byte  efc_snd_work

# ramobj
entry   ramobj_ptr
    .4byte  ramobj_work

# record
entry   record_ptr
    .4byte  record_work

# camera
entry   camera_ptr
    .4byte  camera_work

# trash
entry   trash_ptr
    .4byte  trash_work

entry   task_count
    .4byte  23

# The size of all the work areas together, entry1_work to the end of trash_work. Nothing reads it.
entry   task_work_size
    .4byte  0x1B800
