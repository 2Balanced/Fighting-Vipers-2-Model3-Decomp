/* RODATA 0x7516C */
# The stages
#
# Twelve arenas with a test stage in front of them, six scenes for the end of a match, seven for the
# attract mode and the one behind the character selection. load_stage_record picks one by its number.

    .include "asm.inc"
    .include "sound.inc"

    .section .rodata

# Stage 0, TEST.
entry   D_7516C
    .4byte  3, D_887D9                                      # name
    .4byte  D_75D3C, D_79D58                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  D_1155CE, D_761B0                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 0.0, 2.7                                   # half the width of the ring, drop outside, height of the fence
    .float  3.0, 0.3                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   255, 255, 255                                   # texture sets to load (255: none)
    .byte   170, 0, 0                                       # colour of the fog
    .byte   0, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 1, WESTERN.
entry   D_751DC
    .4byte  3, D_887DE                                      # name
    .4byte  D_75D3E, D_79D78                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  western_draw, western_light                                # called after and before its parts are drawn
    .4byte  western_effects, D_763A8                        # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 0.2, 2.8                                   # half the width of the ring, drop outside, height of the fence
    .float  2.98, 0.06                                      # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10240, 0, 0                                     # which way the light shines, line on which the fighters start
    .byte   58, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   0, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 2, AC_CARRIER.
entry   D_7524C
    .4byte  3, D_887E6                                      # name
    .4byte  D_75D42, D_79D98                                # models drawn as parts, sounds
    .4byte  0, ac_carrier_start                                      # called for a new match or a replay, for a round
    .4byte  ac_carrier_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_11552A, D_765A0                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 0.0, 2.86                                  # half the width of the ring, drop outside, height of the fence
    .float  2.99, 0.05                                      # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.002, 0.0, -0.092                              # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  11547, -6370, -16384                            # which way the light shines, line on which the fighters start
    .byte   54, 255, 255                                    # texture sets to load (255: none)
    .byte   188, 201, 209                                   # colour of the fog
    .byte   0, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 3, ROOM_00.
entry   D_752BC
    .4byte  3, D_887F1                                      # name
    .4byte  D_75D3C, D_79DD8                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  room_00_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1154C9, D_76798                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 0.25, 2.7                                  # half the width of the ring, drop outside, height of the fence
    .float  2.79, 0.03                                      # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.2                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  16384, 0, 0                                     # which way the light shines, line on which the fighters start
    .byte   55, 255, 255                                    # texture sets to load (255: none)
    .byte   128, 128, 128                                   # colour of the fog
    .byte   0, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 4, GREAT_BM.
entry   D_7532C
    .4byte  3, D_887F9                                      # name
    .4byte  D_75D46, D_79DB8                                # models drawn as parts, sounds
    .4byte  0, great_bm_start                                      # called for a new match or a replay, for a round
    .4byte  great_bm_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_115542, D_76990                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 99.99, 2.7                                 # half the width of the ring, drop outside, height of the fence
    .float  2.9, 0.05                                       # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   48, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   0, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 5, FURNACE.
entry   D_7539C
    .4byte  3, D_88802                                      # name
    .4byte  D_75D48, D_79DF8                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  furnace_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1154E1, D_76B88                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 99.99, 2.7                                 # half the width of the ring, drop outside, height of the fence
    .float  3.01, 0.07                                      # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.000002, 0.0, 0.0                              # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  -16384, 0, 0                                    # which way the light shines, line on which the fighters start
    .byte   43, 255, 255                                    # texture sets to load (255: none)
    .byte   32, 32, 32                                      # colour of the fog
    .byte   0, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 6, STORE.
entry   D_7540C
    .4byte  3, D_8880A                                      # name
    .4byte  D_75D4E, D_79E18                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  store_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1154F9, D_76D80                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 1.0, 2.7                                   # half the width of the ring, drop outside, height of the fence
    .float  3.03, 0.09                                      # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.71, 1.0                                  # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  22359, -9767, 0                                 # which way the light shines, line on which the fighters start
    .byte   41, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   0, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 7, HANGAR.
entry   D_7547C
    .4byte  3, D_88810                                      # name
    .4byte  D_75D52, D_79E38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  hangar_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_115573, D_76F78                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 0.2, 2.7                                   # half the width of the ring, drop outside, height of the fence
    .float  3.02, 0.05                                      # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.2                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  20480, 16384, 16384                             # which way the light shines, line on which the fighters start
    .byte   40, 255, 255                                    # texture sets to load (255: none)
    .byte   40, 80, 50                                      # colour of the fog
    .byte   0, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 8, CAPSULE.
entry   D_754EC
    .4byte  3, D_88817                                      # name
    .4byte  D_75D56, D_79E58                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  capsule_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_11558B, D_77170                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 1.0, 2.7                                   # half the width of the ring, drop outside, height of the fence
    .float  3.0, 0.1                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   45, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   0, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 9, DAM.
entry   D_7555C
    .4byte  3, D_8881F                                      # name
    .4byte  D_75D5A, D_79ED8                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  dam_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_115512, D_77368                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 99.99, 2.7                                 # half the width of the ring, drop outside, height of the fence
    .float  2.98, 0.08                                      # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.6, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0005, 0.0, 0.0                                # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10794, -27757, 0                                # which way the light shines, line on which the fighters start
    .byte   56, 255, 60                                     # texture sets to load (255: none)
    .byte   30, 91, 193                                     # colour of the fog
    .byte   0, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 10, TOWER.
entry   D_755CC
    .4byte  3, D_88823                                      # name
    .4byte  D_75D3C, D_79E78                                # models drawn as parts, sounds
    .4byte  tower_start, 0                                      # called for a new match or a replay, for a round
    .4byte  tower_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1155A2, D_77560                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 99.99, 2.7                                 # half the width of the ring, drop outside, height of the fence
    .float  2.98, 0.06                                      # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0001, 0.0, 0.0                                # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   42, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   1, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 11, BUILDING.
entry   D_7563C
    .4byte  3, D_88829                                      # name
    .4byte  D_75D3C, D_79E98                                # models drawn as parts, sounds
    .4byte  building_start, 0                                      # called for a new match or a replay, for a round
    .4byte  building_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1155A2, D_77758                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 99.99, 2.7                                 # half the width of the ring, drop outside, height of the fence
    .float  2.98, 0.06                                      # where a fighter hangs on a wall: height, how far outside the ring
    .float  0.47, 0.9, 1.0                                  # light: strength, ambient, ambient of the fog
    .float  0.0003, 0.0, -0.4                               # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  25957, 30840, 0                                 # which way the light shines, line on which the fighters start
    .byte   39, 255, 255                                    # texture sets to load (255: none)
    .byte   162, 77, 56                                     # colour of the fog
    .byte   1, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 12, MUSEUM.
entry   D_756AC
    .4byte  3, D_88832                                      # name
    .4byte  D_75D3C, D_79EB8                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  museum_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_11555B, D_77950                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 1.0, 2.7                                   # half the width of the ring, drop outside, height of the fence
    .float  2.98, 0.1                                       # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 1.0, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.012, 0.0, 0.0                                 # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   57, 255, 255                                    # texture sets to load (255: none)
    .byte   96, 96, 64                                      # colour of the fog
    .byte   0, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 13, FINISH00.
entry   D_7571C
    .4byte  3, D_88839                                      # name
    .4byte  D_75D5E, D_79F38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  D_1155B8, D_77D40                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 99.0, 2.7                                  # half the width of the ring, drop outside, height of the fence
    .float  3.0, 0.3                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   47, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   0, 1, 0, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 14, FINISH01.
entry   D_7578C
    .4byte  3, D_88842                                      # name
    .4byte  D_75D62, D_79F38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  D_1155BA, D_77F38                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 99.0, 2.7                                  # half the width of the ring, drop outside, height of the fence
    .float  3.0, 0.3                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   49, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   0, 1, 0, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 15, FINISH02.
entry   D_757FC
    .4byte  3, D_8884B                                      # name
    .4byte  D_75D66, D_79EF8                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  D_1155BC, D_78130                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 99.0, 2.7                                  # half the width of the ring, drop outside, height of the fence
    .float  3.0, 0.3                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.5, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  257, -19276, 0                                  # which way the light shines, line on which the fighters start
    .byte   50, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   0, 1, 0, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 16, FINISH03.
entry   D_7586C
    .4byte  3, D_88854                                      # name
    .4byte  D_75D6A, D_79F18                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  D_1155BE, D_78328                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 99.0, 2.7                                  # half the width of the ring, drop outside, height of the fence
    .float  3.0, 0.3                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   51, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   0, 1, 0, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 17, FINISH04.
entry   D_758DC
    .4byte  3, D_8885D                                      # name
    .4byte  D_75D6E, D_79F38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  D_1155C0, D_78520                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 99.0, 2.7                                  # half the width of the ring, drop outside, height of the fence
    .float  3.0, 0.3                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   52, 255, 255                                    # texture sets to load (255: none)
    .byte   255, 80, 0                                      # colour of the fog
    .byte   0, 1, 0, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 18, FINISH05.
entry   D_7594C
    .4byte  3, D_88866                                      # name
    .4byte  D_75D3C, D_79F38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  finish05_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1155C2, D_77B48                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  5.0, 99.99, 2.7                                 # half the width of the ring, drop outside, height of the fence
    .float  2.9, 0.0                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   48, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   0, 1, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 19, ADV_SQUARE.
entry   D_759BC
    .4byte  3, D_8886F                                      # name
    .4byte  D_75D72, D_79F38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1155C4, D_78718                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  0.0, 99.99, 0.0                                 # half the width of the ring, drop outside, height of the fence
    .float  0.0, 0.0                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   44, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   1, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 20, ADV_SQUARE2.
entry   D_75A2C
    .4byte  3, D_8887A                                      # name
    .4byte  D_75D72, D_79F38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1155CC, D_78EF8                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  0.0, 99.99, 0.0                                 # half the width of the ring, drop outside, height of the fence
    .float  0.0, 0.0                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   44, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   1, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 21, ADV_TOWER.
entry   D_75A9C
    .4byte  3, D_88886                                      # name
    .4byte  D_75D76, D_79F38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_tower_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1155C6, D_78910                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  0.0, 99.99, 0.0                                 # half the width of the ring, drop outside, height of the fence
    .float  0.0, 0.0                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   44, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   1, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 22, ADV_TOWER2.
entry   D_75B0C
    .4byte  3, D_88890                                      # name
    .4byte  D_75DC4, D_79F38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1155CE, D_790F0                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  0.0, 99.99, 0.0                                 # half the width of the ring, drop outside, height of the fence
    .float  0.0, 0.0                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   44, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   1, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 23, ADV_DAM.
entry   D_75B7C
    .4byte  3, D_8889B                                      # name
    .4byte  D_75DC6, D_79F38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1155C8, D_78B08                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  0.0, 99.99, 0.0                                 # half the width of the ring, drop outside, height of the fence
    .float  0.0, 0.0                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   44, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   1, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 24, ADV_DAM2.
entry   D_75BEC
    .4byte  3, D_888A3                                      # name
    .4byte  D_75DF0, D_79F38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1155CE, D_792E8                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  0.0, 99.99, 0.0                                 # half the width of the ring, drop outside, height of the fence
    .float  0.0, 0.0                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   44, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   1, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 25, ADV_BM.
entry   D_75C5C
    .4byte  3, D_888AC                                      # name
    .4byte  D_75E1A, D_79F38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_draw, 0                                      # called after and before its parts are drawn
    .4byte  D_1155CA, D_78D00                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  0.0, 99.99, 0.0                                 # half the width of the ring, drop outside, height of the fence
    .float  0.0, 0.0                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 0.8, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  10537, 28728, 0                                 # which way the light shines, line on which the fighters start
    .byte   44, 255, 255                                    # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   1, 0, 1, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# Stage 26, SELECT.
entry   D_75CCC
    .4byte  3, D_888B3                                      # name
    .4byte  D_75D3C, D_79F38                                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  D_1155CE, D_794E0                               # effects, what effect 8 (the fence) needs
    .4byte  wind_settings, wind_settings
    .float  0.0, 0.0, 0.0                                   # half the width of the ring, drop outside, height of the fence
    .float  0.0, 0.0                                        # where a fighter hangs on a wall: height, how far outside the ring
    .float  1.0, 1.0, 1.0                                   # light: strength, ambient, ambient of the fog
    .float  0.0, 0.0, 0.0                                   # fog: density, attenuation, offset
    .float  0.0040833335                                    # gravity
    .2byte  0, 0, 0                                         # which way the light shines, line on which the fighters start
    .byte   8, 255, 255                                     # texture sets to load (255: none)
    .byte   0, 0, 0                                         # colour of the fog
    .byte   0, 0, 0, 255                                    # 1: no ground around the ring; 1: a picture after a super K.O.; 1: the fighters cast shadows

# TEST, ROOM_00, TOWER, BUILDING and 3 more: models the stage draws as parts, ended by -1.
entry   D_75D3C
    .2byte  -1

# WESTERN: models the stage draws as parts, ended by -1.
entry   D_75D3E
    .2byte  1579, -1

# AC_CARRIER: models the stage draws as parts, ended by -1.
entry   D_75D42
    .2byte  1715, -1

# GREAT_BM: models the stage draws as parts, ended by -1.
entry   D_75D46
    .2byte  -1

# FURNACE: models the stage draws as parts, ended by -1.
entry   D_75D48
    .2byte  2534, 4851, -1

# STORE: models the stage draws as parts, ended by -1.
entry   D_75D4E
    .2byte  1540, -1

# HANGAR: models the stage draws as parts, ended by -1.
entry   D_75D52
    .2byte  1527, -1

# CAPSULE: models the stage draws as parts, ended by -1.
entry   D_75D56
    .2byte  1496, -1

# DAM: models the stage draws as parts, ended by -1.
entry   D_75D5A
    .2byte  1601, -1

# FINISH00: models the stage draws as parts, ended by -1.
entry   D_75D5E
    .2byte  4488, -1

# FINISH01: models the stage draws as parts, ended by -1.
entry   D_75D62
    .2byte  4502, -1

# FINISH02: models the stage draws as parts, ended by -1.
entry   D_75D66
    .2byte  4513, -1

# FINISH03: models the stage draws as parts, ended by -1.
entry   D_75D6A
    .2byte  4516, -1

# FINISH04: models the stage draws as parts, ended by -1.
entry   D_75D6E
    .2byte  4520, -1

# ADV_SQUARE, ADV_SQUARE2: models the stage draws as parts, ended by -1.
entry   D_75D72
    .2byte  2001, -1

# ADV_TOWER: models the stage draws as parts, ended by -1.
entry   D_75D76
    .2byte  1900, 2256, 2458, 2550, 2551, 2552, 2553, 2554, 2555, 2556, 2557, 2558
    .2byte  2559, 2560, 2561, 2562, 2563, 2564, 2565, 2566, 2567, 2568, 2569, 2570
    .2byte  2571, 2572, 2573, 2574, 2575, 2576, 2577, 2578, 2579, 2580, 2581, 2582
    .2byte  2583, 2584, 2585

# ADV_TOWER2: models the stage draws as parts, ended by -1.
entry   D_75DC4
    .2byte  -1

# ADV_DAM: models the stage draws as parts, ended by -1.
entry   D_75DC6
    .2byte  1836, 2463, 2468, 2469, 2470, 2475, 2476, 2477, 2480, 2481, 2486, 2487
    .2byte  2491, 2492, 2496, 2497, 2502, 2505, 2506, 2510, -1

# ADV_DAM2: models the stage draws as parts, ended by -1.
entry   D_75DF0
    .2byte  1840, 2463, 2468, 2469, 2470, 2475, 2476, 2477, 2480, 2481, 2486, 2487
    .2byte  2491, 2492, 2496, 2497, 2502, 2505, 2506, 2510, -1

# ADV_BM: models the stage draws as parts, ended by -1.
entry   D_75E1A
    .2byte  2464, 2465, 2466, 2467, 2471, 2472, 2473, 2474, 2478, 2479, 2482, 2483
    .2byte  2484, 2485, 2488, 2489, 2490, 2493, 2494, 2495, 2498, 2499, 2500, 2501
    .2byte  2503, 2504, 2507, 2508, 2509, 2511, 2512, 2513, -1

# What lies around the ring by stage, in 6 by 6 squares: models, width of all six together, how far
# beyond the picture a corner still counts as in view (Ground in include/stage.h).
# Used by draw_ground, ground_draw_one, room_00_draw.
entry   ground_layer_1
    .4byte  D_8D184; .float  0.0, 1.0                       # 0 TEST
    .4byte  D_8D1CC; .float  100.0, 1.0                     # 1 WESTERN
    .4byte  D_8D214; .float  310.0, 1.0                     # 2 AC_CARRIER
    .4byte  D_8D25C; .float  0.0, 10.0                      # 3 ROOM_00
    .4byte  D_8D2A4; .float  7778.0, 1.0                    # 4 GREAT_BM
    .4byte  D_8D2EC; .float  2715.0, 1.0                    # 5 FURNACE
    .4byte  D_8D334; .float  260.0, 2.0                     # 6 STORE
    .4byte  D_8D37C; .float  220.0, 1.0                     # 7 HANGAR
    .4byte  D_8D3C4; .float  0.0, 1.0                       # 8 CAPSULE
    .4byte  D_8D40C; .float  2121.0, 1.0                    # 9 DAM
    .4byte  D_8D454; .float  0.0, 1.0                       # 10 TOWER
    .4byte  D_8D49C; .float  0.0, 1.0                       # 11 BUILDING
    .4byte  D_8D4E4; .float  54.0, 1.0                      # 12 MUSEUM
    .4byte  D_8D52C; .float  0.0, 1.0                       # 13 FINISH00
    .4byte  D_8D574; .float  0.0, 1.0                       # 14 FINISH01
    .4byte  D_8D5BC; .float  0.0, 1.0                       # 15 FINISH02
    .4byte  D_8D604; .float  0.0, 1.0                       # 16 FINISH03
    .4byte  D_8D64C; .float  0.0, 1.0                       # 17 FINISH04
    .4byte  D_8D2A4; .float  7778.0, 1.0                    # 18 FINISH05
    .4byte  D_8D694; .float  0.0, 1.0                       # 19 ADV_SQUARE
    .4byte  D_8D694; .float  0.0, 1.0                       # 20 ADV_SQUARE2
    .4byte  D_8D6DC; .float  10000.0, 1.0                   # 21 ADV_TOWER
    .4byte  D_8D694; .float  0.0, 1.0                       # 22 ADV_TOWER2
    .4byte  D_8D724; .float  420.0, 1.0                     # 23 ADV_DAM
    .4byte  D_8D724; .float  420.0, 1.0                     # 24 ADV_DAM2
    .4byte  D_8D76C; .float  11000.0, 1.0                   # 25 ADV_BM
    .4byte  D_8D7B4; .float  0.0, 1.0                       # 26 SELECT

# The second layer of squares by stage.
# Used by draw_ground, ground_draw_one, room_00_draw.
entry   ground_layer_2
    .4byte  D_8D7FC; .float  0.0, 1.0                       # 0 TEST
    .4byte  D_8D844; .float  48.0, 1.0                      # 1 WESTERN
    .4byte  D_8D88C; .float  100.0, 1.0                     # 2 AC_CARRIER
    .4byte  D_8D8D4; .float  0.0, 10.0                      # 3 ROOM_00
    .4byte  D_8D91C; .float  44.0, 1.0                      # 4 GREAT_BM
    .4byte  D_8D964; .float  62.0, 1.0                      # 5 FURNACE
    .4byte  D_8D9AC; .float  730.0, 2.0                     # 6 STORE
    .4byte  D_8D9F4; .float  40.0, 1.0                      # 7 HANGAR
    .4byte  D_8DA3C; .float  37.0, 1.0                      # 8 CAPSULE
    .4byte  D_8DA84; .float  0.0, 1.0                       # 9 DAM
    .4byte  D_8DACC; .float  0.0, 1.0                       # 10 TOWER
    .4byte  D_8DB14; .float  0.0, 1.0                       # 11 BUILDING
    .4byte  D_8DB5C; .float  0.0, 1.0                       # 12 MUSEUM
    .4byte  D_8DBA4; .float  0.0, 1.0                       # 13 FINISH00
    .4byte  D_8DBEC; .float  0.0, 1.0                       # 14 FINISH01
    .4byte  D_8DC34; .float  0.0, 1.0                       # 15 FINISH02
    .4byte  D_8DC7C; .float  0.0, 1.0                       # 16 FINISH03
    .4byte  D_8DCC4; .float  0.0, 1.0                       # 17 FINISH04
    .4byte  D_8DD0C; .float  44.0, 1.0                      # 18 FINISH05
    .4byte  D_8DD54; .float  0.0, 1.0                       # 19 ADV_SQUARE
    .4byte  D_8DD9C; .float  0.0, 1.0                       # 20 ADV_SQUARE2
    .4byte  D_8DDE4; .float  0.0, 1.0                       # 21 ADV_TOWER
    .4byte  D_8DE2C; .float  0.0, 1.0                       # 22 ADV_TOWER2
    .4byte  D_8DE74; .float  0.0, 1.0                       # 23 ADV_DAM
    .4byte  D_8DEBC; .float  0.0, 1.0                       # 24 ADV_DAM2
    .4byte  D_8DF04; .float  0.0, 1.0                       # 25 ADV_BM
    .4byte  D_8DF4C; .float  0.0, 1.0                       # 26 SELECT

# More models by stage.
# Used by draw_stage_extras.
entry   stage_extra_models
    .4byte  D_76150                                         # 0 TEST
    .4byte  D_76152                                         # 1 WESTERN
    .4byte  D_76156                                         # 2 AC_CARRIER
    .4byte  D_76150                                         # 3 ROOM_00
    .4byte  D_7615A                                         # 4 GREAT_BM
    .4byte  D_76168                                         # 5 FURNACE
    .4byte  D_76150                                         # 6 STORE
    .4byte  D_76174                                         # 7 HANGAR
    .4byte  D_76172                                         # 8 CAPSULE
    .4byte  D_76150                                         # 9 DAM
    .4byte  D_76150                                         # 10 TOWER
    .4byte  D_76150                                         # 11 BUILDING
    .4byte  D_76178                                         # 12 MUSEUM
    .4byte  D_76150                                         # 13 FINISH00
    .4byte  D_76150                                         # 14 FINISH01
    .4byte  D_76150                                         # 15 FINISH02
    .4byte  D_76150                                         # 16 FINISH03
    .4byte  D_76150                                         # 17 FINISH04
    .4byte  D_7617E                                         # 18 FINISH05
    .4byte  D_76150                                         # 19 ADV_SQUARE
    .4byte  D_76150                                         # 20 ADV_SQUARE2
    .4byte  D_7618C                                         # 21 ADV_TOWER
    .4byte  D_76198                                         # 22 ADV_TOWER2
    .4byte  D_7619A                                         # 23 ADV_DAM
    .4byte  D_7619A                                         # 24 ADV_DAM2
    .4byte  D_761A2                                         # 25 ADV_BM
    .4byte  D_76150                                         # 26 SELECT

# TEST, ROOM_00, STORE, DAM and 10 more: more models of the stage, ended by 0.
entry   D_76150
    .space  2

# WESTERN: more models of the stage, ended by 0.
entry   D_76152
    .2byte  1541, 0

# AC_CARRIER: more models of the stage, ended by 0.
entry   D_76156
    .2byte  1706, 0

# GREAT_BM: more models of the stage, ended by 0.
entry   D_7615A
    .2byte  1906, 1905, 1904, 1903, 1902, 1901, 0

# FURNACE: more models of the stage, ended by 0.
entry   D_76168
    .2byte  1580, 1581, 1582, 1584, 0

# CAPSULE: more models of the stage, ended by 0.
entry   D_76172
    .space  2

# HANGAR: more models of the stage, ended by 0.
entry   D_76174
    .2byte  1523, 0

# MUSEUM: more models of the stage, ended by 0.
entry   D_76178
    .2byte  2089, 2087, 0

# FINISH05: more models of the stage, ended by 0.
entry   D_7617E
    .2byte  1906, 1905, 1904, 1903, 1902, 1901, 0

# ADV_TOWER: more models of the stage, ended by 0.
entry   D_7618C
    .2byte  1833, 1826, 1829, 1838, 1842, 1899

# ADV_TOWER2: more models of the stage, ended by 0.
entry   D_76198
    .space  2

# ADV_DAM, ADV_DAM2: more models of the stage, ended by 0.
entry   D_7619A
    .2byte  1831, 1823, 1827, 0

# ADV_BM: more models of the stage, ended by 0.
entry   D_761A2
    .2byte  1832, 1824, 1828, 1837, 1841, 1834, 0

# TEST: what effect 8 needs for the pieces of the fence: their models, five values for their flight,
# then points.
entry   D_761B0
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# WESTERN: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_763A8
    .4byte  D_796D8; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  -0.05, 1.083, -0.05, 0.05, 1.183, -0.05
    .float  0.05, 1.083, 0.05, -0.05, 1.183, 0.05
    .float  -0.05, -1.083, 0.05, 0.05, -1.083, 0.05
    .float  0.05, -1.083, -0.05, -0.05, -1.083, -0.05
    .float  -0.083, 1.05, -0.104, 0.083, 1.05, -0.104
    .float  0.041, 1.375, 0.66, -0.041, 1.375, 0.66
    .float  -0.083, -1.208, 0.06, 0.083, -1.208, 0.06
    .float  0.29, -1.208, -0.58, -0.29, -1.208, -0.58
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# AC_CARRIER: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_765A0
    .4byte  D_79758; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  -0.02, 1.66, -0.02, 0.02, 1.66, -0.02
    .float  0.02, 1.66, 0.02, -0.02, 1.66, 0.02
    .float  -0.02, -1.66, 0.02, 0.02, -1.66, 0.02
    .float  0.02, -1.66, -0.02, -0.02, -1.66, -0.02
    .float  -0.12, 1.66, 0.42, 0.12, 1.66, 0.42
    .float  0.12, 1.66, 0.82, -0.12, 1.66, 0.82
    .float  -0.12, -1.36, 0.1, 0.12, -1.36, 0.1
    .float  0.3, -1.36, -0.72, -0.3, -1.36, -0.72
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# ROOM_00: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_76798
    .4byte  D_797D8; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  -0.07, 0.34, 0.21, 0.067, 0.34, 0.21
    .float  0.067, 0.34, -0.21, -0.07, 0.34, -0.21
    .float  -0.07, -0.34, -0.21, 0.067, -0.34, -0.21
    .float  0.067, -0.34, 0.21, -0.07, -0.34, 0.21
    .float  -0.11, 1.55, 0.11, -0.11, 1.55, -0.11
    .float  0.11, 1.55, -0.11, 0.11, 1.55, 0.11
    .float  0.11, -1.1, 0.11, -0.11, -1.1, 0.11
    .float  -0.11, -1.1, -0.11, 0.11, -1.1, -0.11
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# GREAT_BM: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_76990
    .4byte  D_79858; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# FURNACE: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_76B88
    .4byte  D_798D8; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# STORE: what effect 8 needs for the pieces of the fence: their models, five values for their flight,
# then points.
entry   D_76D80
    .4byte  D_79958; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  -0.04, 1.0, 0.016, 0.04, 1.0, 0.016
    .float  0.04, 1.0, -0.083, -0.04, 1.0, -0.083
    .float  -0.04, -1.0, -0.083, -0.04, -1.0, 0.016
    .float  0.04, -1.0, 0.016, 0.04, -1.0, -0.083
    .float  -0.02, 1.14, 0.02, -0.02, 1.14, -0.02
    .float  0.02, 1.14, -0.02, 0.02, 1.14, 0.02
    .float  0.02, -1.14, 0.02, -0.02, -1.14, 0.02
    .float  -0.02, -1.14, -0.02, 0.02, -1.14, -0.02
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# HANGAR: what effect 8 needs for the pieces of the fence: their models, five values for their flight,
# then points.
entry   D_76F78
    .4byte  D_799D8; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  -0.053, 1.583, -0.053, 0.053, 1.583, -0.053
    .float  0.053, 1.583, 0.053, -0.053, 1.583, 0.053
    .float  -0.053, -1.583, 0.053, 0.053, -1.583, 0.053
    .float  0.053, -1.583, -0.053, -0.053, -1.583, -0.053
    .float  -0.053, 1.583, -0.053, 0.053, 1.583, -0.053
    .float  0.053, 1.583, 0.053, -0.053, 1.583, 0.053
    .float  -0.053, -1.583, 0.053, 0.053, -1.583, 0.053
    .float  0.053, -1.583, -0.053, -0.053, -1.583, -0.053
    .float  -0.053, 1.583, -0.053, 0.053, 1.583, -0.053
    .float  0.053, 1.583, 0.053, -0.053, 1.583, 0.053
    .float  -0.053, -1.583, 0.053, 0.053, -1.583, 0.053
    .float  0.053, -1.583, -0.053, -0.053, -1.583, -0.053
    .float  -0.053, 1.583, -0.053, 0.053, 1.583, -0.053
    .float  0.053, 1.583, 0.053, -0.053, 1.583, 0.053
    .float  -0.053, -1.583, 0.053, 0.053, -1.583, 0.053
    .float  0.053, -1.583, -0.053, -0.053, -1.583, -0.053
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# CAPSULE: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_77170
    .4byte  D_79A58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# DAM: what effect 8 needs for the pieces of the fence: their models, five values for their flight,
# then points.
entry   D_77368
    .4byte  D_79AD8; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# TOWER: what effect 8 needs for the pieces of the fence: their models, five values for their flight,
# then points.
entry   D_77560
    .4byte  D_79B58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# BUILDING: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_77758
    .4byte  D_79BD8; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# MUSEUM: what effect 8 needs for the pieces of the fence: their models, five values for their flight,
# then points.
entry   D_77950
    .4byte  D_79C58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  -0.0025, 1.4, 0.05, 0.0025, 1.4, 0.05
    .float  -0.0025, 1.4, -0.05, 0.0025, 1.4, -0.05
    .float  -0.0025, -1.4, 0.05, 0.025, -1.4, 0.05
    .float  -0.025, -1.4, -0.05, 0.025, -1.4, -0.05
    .float  0.0, 1.4, 0.025, -0.025, 1.4, 0.0
    .float  0.025, 1.4, 0.0, 0.0, 1.4, -0.025
    .float  0.0, -1.4, 0.025, -0.25, -1.4, 0.0
    .float  0.025, -1.4, 0.0, 0.0, -1.4, -0.025
    .float  -0.65, 0.65, 0.025, 0.65, 0.65, 0.025
    .float  -0.65, 0.65, -0.025, 0.65, 0.65, -0.025
    .float  -0.65, -0.65, 0.025, 0.65, -0.65, 0.025
    .float  -0.65, -0.65, -0.025, 0.65, -0.65, -0.025
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# FINISH05: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_77B48
    .4byte  D_79CD8; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# FINISH00: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_77D40
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# FINISH01: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_77F38
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# FINISH02: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_78130
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# FINISH03: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_78328
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# FINISH04: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_78520
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# ADV_SQUARE: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_78718
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# ADV_TOWER: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_78910
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# ADV_DAM: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_78B08
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# ADV_BM: what effect 8 needs for the pieces of the fence: their models, five values for their flight,
# then points.
entry   D_78D00
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# ADV_SQUARE2: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_78EF8
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# ADV_TOWER2: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_790F0
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# ADV_DAM2: what effect 8 needs for the pieces of the fence: their models, five values for their
# flight, then points.
entry   D_792E8
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# SELECT: what effect 8 needs for the pieces of the fence: their models, five values for their flight,
# then points.
entry   D_794E0
    .4byte  D_79D58; .float  0.4, 0.823, 0.433, 0.85, 20.0
    .float  0.05, -0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.05, 0.05, 1.183, -1.083
    .float  0.05, 0.05, 1.183, -1.083, 0.05, 0.05
    .float  1.183, -1.083, 0.01, 0.02, 0.03, 0.04
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24
    .float  0.01, 0.02, 0.03, 0.04, 0.05, 0.06
    .float  0.07, 0.08, 0.09, 0.1, 0.11, 0.12
    .float  0.13, 0.14, 0.15, 0.16, 0.17, 0.18
    .float  0.19, 0.2, 0.21, 0.22, 0.23, 0.24

# WESTERN: models of the pieces the fence breaks into.
entry   D_796D8
    .2byte  1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0
    .2byte  1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0
    .2byte  1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0
    .2byte  1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0
    .2byte  1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0
    .2byte  1574, 0, 1574, 0

# AC_CARRIER: models of the pieces the fence breaks into.
entry   D_79758
    .2byte  1710, 1, 1712, 0, 1712, 0, 1712, 0, 1712, 0, 1712, 0
    .2byte  1712, 0, 1712, 0, 1712, 0, 1712, 0, 1710, 1, 1712, 0
    .2byte  1712, 0, 1712, 0, 1712, 0, 1712, 0, 1712, 0, 1712, 0
    .2byte  1712, 0, 1712, 0, 1710, 1, 1712, 0, 1712, 0, 1712, 0
    .2byte  1712, 0, 1712, 0, 1712, 0, 1712, 0, 1712, 0, 1712, 0
    .2byte  1712, 0, 1710, 1

# ROOM_00: models of the pieces the fence breaks into.
entry   D_797D8
    .2byte  1498, 1, 1503, 0, 1503, 0, 1503, 0, 1503, 0, 1503, 0
    .2byte  1503, 0, 1503, 0, 1503, 0, 1503, 0, 1498, 1, 1503, 0
    .2byte  1503, 0, 1503, 0, 1503, 0, 1503, 0, 1503, 0, 1503, 0
    .2byte  1503, 0, 1503, 0, 1503, 0, 1498, 1, 1503, 0, 1503, 0
    .2byte  1503, 0, 1503, 0, 1503, 0, 1503, 0, 1503, 0, 1503, 0
    .2byte  1503, 0, 1498, 1

# GREAT_BM: models of the pieces the fence breaks into.
entry   D_79858
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0

# FURNACE: models of the pieces the fence breaks into.
entry   D_798D8
    .2byte  1585, 0, 1586, 0, 1587, 0, 1588, 0, 1585, 0, 1585, 0
    .2byte  1586, 0, 1587, 0, 1588, 0, 1585, 0, 1585, 0, 1586, 0
    .2byte  1587, 0, 1588, 0, 1585, 0, 1585, 0, 1586, 0, 1587, 0
    .2byte  1588, 0, 1585, 0, 1585, 0, 1586, 0, 1587, 0, 1588, 0
    .2byte  1585, 0, 1585, 0, 1586, 0, 1587, 0, 1588, 0, 1585, 0
    .2byte  1585, 0, 1586, 0

# STORE: models of the pieces the fence breaks into.
entry   D_79958
    .2byte  1532, 0, 1532, 0, 1531, 1, 1531, 1, 1531, 1, 1532, 0
    .2byte  1532, 0, 1531, 1, 1531, 1, 1531, 1, 1532, 0, 1532, 0
    .2byte  1531, 1, 1531, 1, 1531, 1, 1532, 0, 1532, 0, 1531, 1
    .2byte  1531, 1, 1531, 1, 1532, 0, 1532, 0, 1531, 1, 1531, 1
    .2byte  1531, 1, 1532, 0, 1532, 0, 1531, 1, 1531, 1, 1531, 1
    .2byte  1532, 0, 1532, 0

# HANGAR: models of the pieces the fence breaks into.
entry   D_799D8
    .2byte  1652, 3, 1654, 1, 1654, 1, 1654, 1, 1653, 2, 1655, 0
    .2byte  1654, 1, 1654, 1, 1654, 1, 1654, 1, 1654, 1, 1652, 3
    .2byte  1653, 2, 1655, 0, 1654, 1, 1654, 1, 1654, 1, 1654, 1
    .2byte  1654, 1, 1652, 3, 1653, 2, 1655, 0, 1654, 1, 1654, 1
    .2byte  1654, 1, 1654, 1, 1654, 1, 1654, 1, 1653, 2, 1652, 3
    .2byte  1654, 1, 1655, 0

# CAPSULE: models of the pieces the fence breaks into.
entry   D_79A58
    .2byte  1648, 0, 1645, 0, 1631, 0, 1632, 0, 1629, 0, 1630, 0
    .2byte  1627, 0, 1628, 0, 1643, 0, 1646, 0, 1648, 0, 1645, 0
    .2byte  1642, 0, 1641, 0, 1640, 0, 1639, 0, 1638, 0, 1637, 0
    .2byte  1636, 0, 1634, 0, 1647, 0, 1644, 0, 1648, 0, 1645, 0
    .2byte  1631, 0, 1632, 0, 1629, 0, 1630, 0, 1627, 0, 1628, 0
    .2byte  1643, 0, 1646, 0

# DAM: models of the pieces the fence breaks into.
entry   D_79AD8
    .2byte  1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0
    .2byte  1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0
    .2byte  1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0
    .2byte  1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0
    .2byte  1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0
    .2byte  1664, 0, 1664, 0

# TOWER: models of the pieces the fence breaks into.
entry   D_79B58
    .2byte  1678, 0, 1676, 0, 1675, 0, 1677, 0, 1675, 0, 1677, 0
    .2byte  1675, 0, 1677, 0, 1675, 0, 1677, 0, 1678, 0, 1676, 0
    .2byte  1675, 0, 1677, 0, 1675, 0, 1677, 0, 1675, 0, 1677, 0
    .2byte  1675, 0, 1677, 0, 1678, 0, 1676, 0, 1675, 0, 1677, 0
    .2byte  1675, 0, 1677, 0, 1675, 0, 1677, 0, 1675, 0, 1677, 0
    .2byte  1678, 0, 1676, 0

# BUILDING: models of the pieces the fence breaks into.
entry   D_79BD8
    .2byte  1689, 0, 1686, 0, 1684, 0, 1691, 0, 1684, 0, 1691, 0
    .2byte  1684, 0, 1691, 0, 1684, 0, 1691, 0, 1689, 0, 1686, 0
    .2byte  1684, 0, 1691, 0, 1684, 0, 1691, 0, 1684, 0, 1691, 0
    .2byte  1684, 0, 1691, 0, 1689, 0, 1686, 0, 1684, 0, 1691, 0
    .2byte  1684, 0, 1691, 0, 1684, 0, 1691, 0, 1684, 0, 1691, 0
    .2byte  1689, 0, 1686, 0

# MUSEUM: models of the pieces the fence breaks into.
entry   D_79C58
    .2byte  2083, 0, 2084, 1, 2082, 2, 2083, 0, 2084, 1, 2082, 2
    .2byte  2083, 0, 2084, 1, 2082, 2, 2082, 2, 2083, 0, 2084, 1
    .2byte  2082, 2, 2083, 0, 2084, 1, 2082, 2, 2083, 0, 2084, 1
    .2byte  2082, 2, 2082, 2, 2083, 0, 2084, 1, 2082, 2, 2083, 0
    .2byte  2084, 1, 2082, 2, 2083, 0, 2084, 1, 2082, 2, 2082, 2
    .2byte  2082, 2, 2082, 2

# FINISH05: models of the pieces the fence breaks into.
entry   D_79CD8
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0

# TEST: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor. TEST, FINISH00, FINISH01, FINISH02 and 10 more: models of the pieces
# the fence breaks into.
entry   D_79D58
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, 0, 0
    .4byte  0, sd_DSPCC_DEF, 0

# WESTERN: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79D78
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_Western, sd_Fire_16k
    .4byte  sd_Fire_16k_off, sd_DSPCC_DEF, 0

# AC_CARRIER: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79D98
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_Ravin, sd_Harrier_Idling16
    .4byte  sd_Harrier_Idling16_off, sd_DSPCC_DEF, 0

# GREAT_BM: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79DB8
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_UFOdiner, 0
    .4byte  0, sd_DSPCC_ON, 0

# ROOM_00: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79DD8
    .4byte  sd_GtrHit02_22, sd_ChainFall00_16, sd_Glass1e_22, sd_TripBack, 0
    .4byte  0, sd_DSPCC_ON, 0

# FURNACE: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79DF8
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_NightCall, sd_volcano00_16k
    .4byte  sd_volcano00_16k_off, sd_DSPCC_DEF, 0

# STORE: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79E18
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_3rdSignal, 0
    .4byte  0, sd_DSPCC_DEF, 0

# HANGAR: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79E38
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_Inspire, sd_Harrier_Idling16
    .4byte  sd_Harrier_Idling16_off, sd_DSPCC_DEF, 0

# CAPSULE: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79E58
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_LSD, 0
    .4byte  0, sd_DSPCC_ON, 0

# TOWER: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79E78
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_GoodNoise, sd_Heli_16
    .4byte  sd_Heli_16_off, sd_DSPCC_DEF, 0

# BUILDING: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79E98
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_Deeper, sd_Heli_16
    .4byte  sd_Heli_16_off, sd_DSPCC_DEF, 0

# MUSEUM: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79EB8
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_BrainCreanser, 0
    .4byte  0, sd_DSPCC_ON, 0

# DAM: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end, setting
# of the sound processor.
entry   D_79ED8
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_UnderTheSun, sd_WaterFall00_22
    .4byte  sd_WaterFall00_22_off, sd_DSPCC_DEF, 0

# FINISH02: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79EF8
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, 0, sd_Gusts01
    .4byte  sd_Gusts01_off, sd_DSPCC_DEF, 0

# FINISH03: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   D_79F18
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, 0, sd_Space01_22k
    .4byte  sd_Space01_22k_off, sd_DSPCC_DEF, 0

# FINISH00, FINISH01, FINISH04, FINISH05 and 8 more: sounds of the stage: the fence hit, the fence
# falls, glass, music, background, its end, setting of the sound processor.
entry   D_79F38
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, 0, 0
    .4byte  0, sd_DSPCC_DEF, 0
