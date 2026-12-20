/* RODATA 0x8CEF0 */
# The tasks
#
# The main loop runs these 23 tasks every frame, in this order. A record holds whether the task runs
# from the start, its routine, its number, its work area with the size, and the name the debug windows
# show.

    .include "asm.inc"

    .section .rodata

# The tasks.
# Used by F_390B0, F_3AFB8, F_3B124.
    .macro  task on, routine, number, work, size, name
    .4byte  \on, \routine, \number, \work, \size, \name
    .endm

entry   D_8CEF0
    .global D_8CEFC
    .set    D_8CEFC, D_8CEF0 + 12
    task    0, F_5ED48, 0, D_700000, 256, D_8872A             # entry1
    task    0, F_5ED48, 1, D_700100, 256, D_88731             # entry2
    task    0, F_62144, 0, D_700200, 256, D_88738             # cpu0
    task    0, F_621B0, 1, D_700300, 256, D_8873D             # cpu1
    task    0, control, 0, D_700400, 256, D_88742             # control
    task    0, F_3F874, 0, D_700500, 28672, D_8874A           # player0
    task    0, F_3F874, 1, D_707500, 28672, D_88752           # player1
    task    0, F_44BD4, 0, D_70E500, 256, D_8875A             # coli
    task    0, replay, 0, D_70E600, 256, D_8875F             # replay
    task    1, F_380F4, 0, D_70E700, 256, D_88766             # game_disp
    task    1, osage, 0, D_70E800, 256, D_88770             # osage
    task    1, joint_pol0, 0, D_70E900, 256, D_88776             # joint_pol0
    task    1, joint_pol1, 1, D_70EA00, 256, D_88781             # joint_pol1
    task    1, F_56D34, 0, D_70EB00, 256, D_8878C             # zanzou
    task    1, F_5756C, 0, D_70EC00, 256, D_88793             # cloth0
    task    1, F_575A0, 1, D_70ED00, 256, D_8879A             # cloth1
    task    1, F_4DDDC, 0, D_70EE00, 256, D_887A1             # get_game_info
    task    1, effect, 0, D_70EF00, 49152, D_887AF           # effect
    task    1, efc_snd, 0, D_71AF00, 256, D_887B6             # efc_snd
    task    1, ramobj, 0, D_71B000, 256, D_887BE             # ramobj
    task    0, record, 0, D_71B100, 256, D_887C5             # record
    task    1, camera, 0, D_71B200, 1280, D_887CC            # camera
    task    0, F_39214, 0, D_71B700, 256, D_887D3             # trash
