/* RODATA 0x75108 */
# The work areas of the tasks
#
# Where the work area of each task is, in the order of tasks.s. Much of the game starts from here:
# D_7511C is player 1, D_75120 player 2.

    .include "asm.inc"

    .section .rodata

# entry1
entry   D_75108
    .4byte  entry1_work

# entry2
entry   D_7510C
    .4byte  entry2_work

# cpu0
entry   D_75110
    .4byte  cpu0_work

# cpu1
entry   D_75114
    .4byte  cpu1_work

# control
entry   D_75118
    .4byte  control_work

# player0
entry   D_7511C
    .4byte  player0_work

# player1
entry   D_75120
    .4byte  player1_work

# coli
entry   D_75124
    .4byte  coli_work

# replay
entry   D_75128
    .4byte  replay_work

# game_disp
entry   D_7512C
    .4byte  game_disp_work

# osage
entry   D_75130
    .4byte  osage_work

# joint_pol0
entry   D_75134
    .4byte  joint_pol0_work

# joint_pol1
entry   D_75138
    .4byte  joint_pol1_work

# zanzou
entry   D_7513C
    .4byte  zanzou_work

# cloth0
entry   D_75140
    .4byte  cloth0_work

# cloth1
entry   D_75144
    .4byte  cloth1_work

# get_game_info
entry   D_75148
    .4byte  get_game_info_work

# effect
entry   D_7514C
    .4byte  effect_work

# efc_snd
entry   D_75150
    .4byte  efc_snd_work

# ramobj
entry   D_75154
    .4byte  ramobj_work

# record
entry   D_75158
    .4byte  record_work

# camera
entry   D_7515C
    .4byte  camera_work

# trash
entry   D_75160
    .4byte  trash_work

entry   D_75164
    .4byte  23

entry   D_75168
    .4byte  lbl_1B800
