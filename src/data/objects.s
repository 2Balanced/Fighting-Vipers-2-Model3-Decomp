/* RODATA 0x75108 */
# The work areas of the tasks
#
# Where the work area of each task is, in the order of tasks.s. Much of the game starts from here:
# D_7511C is player 1, D_75120 player 2.

    .include "asm.inc"

    .section .rodata

# entry1
entry   D_75108
    .4byte  D_700000

# entry2
entry   D_7510C
    .4byte  D_700100

# cpu0
entry   D_75110
    .4byte  D_700200

# cpu1
entry   D_75114
    .4byte  D_700300

# control
entry   D_75118
    .4byte  D_700400

# player0
entry   D_7511C
    .4byte  D_700500

# player1
entry   D_75120
    .4byte  D_707500

# coli
entry   D_75124
    .4byte  D_70E500

# replay
entry   D_75128
    .4byte  D_70E600

# game_disp
entry   D_7512C
    .4byte  D_70E700

# osage
entry   D_75130
    .4byte  D_70E800

# joint_pol0
entry   D_75134
    .4byte  D_70E900

# joint_pol1
entry   D_75138
    .4byte  D_70EA00

# zanzou
entry   D_7513C
    .4byte  D_70EB00

# cloth0
entry   D_75140
    .4byte  D_70EC00

# cloth1
entry   D_75144
    .4byte  D_70ED00

# get_game_info
entry   D_75148
    .4byte  D_70EE00

# effect
entry   D_7514C
    .4byte  D_70EF00

# efc_snd
entry   D_75150
    .4byte  D_71AF00

# ramobj
entry   D_75154
    .4byte  D_71B000

# record
entry   D_75158
    .4byte  D_71B100

# camera
entry   D_7515C
    .4byte  D_71B200

# trash
entry   D_75160
    .4byte  D_71B700

entry   D_75164
    .4byte  23

entry   D_75168
    .4byte  lbl_1B800
