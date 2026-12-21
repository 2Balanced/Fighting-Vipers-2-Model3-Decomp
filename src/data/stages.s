/* RODATA 0x7516C */
# The stages
#
# Twelve arenas with a test stage in front of them, six scenes for the end of a match, seven for the
# attract mode and the one behind the character selection. load_stage_record picks one by its number.

    .include "asm.inc"
    .include "sound.inc"

    .section .rodata

# Stage 0, TEST.
entry   test_stage
    .4byte  3, test_text_3                                  # name
    .4byte  no_stage_models, test_stage_sounds              # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  no_stage_effects, test_stage_fence              # effects, what effect 8 (the fence) needs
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
entry   western_stage
    .4byte  3, western_text                                 # name
    .4byte  western_models, western_sounds                  # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  western_draw, western_light                                # called after and before its parts are drawn
    .4byte  western_effects, western_fence                  # effects, what effect 8 (the fence) needs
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
entry   ac_carrier_stage
    .4byte  3, ac_carrier_text                              # name
    .4byte  ac_carrier_models, ac_carrier_sounds            # models drawn as parts, sounds
    .4byte  0, ac_carrier_start                                      # called for a new match or a replay, for a round
    .4byte  ac_carrier_draw, 0                                      # called after and before its parts are drawn
    .4byte  ac_carrier_effects, ac_carrier_fence            # effects, what effect 8 (the fence) needs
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
entry   room_00_stage
    .4byte  3, room_00_text                                 # name
    .4byte  no_stage_models, room_00_sounds                 # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  room_00_draw, 0                                      # called after and before its parts are drawn
    .4byte  room_00_effects, room_00_fence                  # effects, what effect 8 (the fence) needs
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
entry   great_bm_stage
    .4byte  3, great_bm_text                                # name
    .4byte  great_bm_models, great_bm_sounds                # models drawn as parts, sounds
    .4byte  0, great_bm_start                                      # called for a new match or a replay, for a round
    .4byte  great_bm_draw, 0                                      # called after and before its parts are drawn
    .4byte  great_bm_effects, great_bm_fence                # effects, what effect 8 (the fence) needs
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
entry   furnace_stage
    .4byte  3, furnace_text                                 # name
    .4byte  furnace_models, furnace_sounds                  # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  furnace_draw, 0                                      # called after and before its parts are drawn
    .4byte  furnace_effects, furnace_fence                  # effects, what effect 8 (the fence) needs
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
entry   store_stage
    .4byte  3, store_text                                   # name
    .4byte  store_models, store_sounds                      # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  store_draw, 0                                      # called after and before its parts are drawn
    .4byte  store_effects, store_fence                      # effects, what effect 8 (the fence) needs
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
entry   hangar_stage
    .4byte  3, hangar_text                                  # name
    .4byte  hangar_models, hangar_sounds                    # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  hangar_draw, 0                                      # called after and before its parts are drawn
    .4byte  hangar_effects, hangar_fence                    # effects, what effect 8 (the fence) needs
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
entry   capsule_stage
    .4byte  3, capsule_text                                 # name
    .4byte  capsule_models, capsule_sounds                  # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  capsule_draw, 0                                      # called after and before its parts are drawn
    .4byte  capsule_effects, capsule_fence                  # effects, what effect 8 (the fence) needs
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
entry   dam_stage
    .4byte  3, dam_text                                     # name
    .4byte  dam_models, dam_sounds                          # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  dam_draw, 0                                      # called after and before its parts are drawn
    .4byte  dam_effects, dam_fence                          # effects, what effect 8 (the fence) needs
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
entry   tower_stage
    .4byte  3, tower_text                                   # name
    .4byte  no_stage_models, tower_sounds                   # models drawn as parts, sounds
    .4byte  tower_start, 0                                      # called for a new match or a replay, for a round
    .4byte  tower_draw, 0                                      # called after and before its parts are drawn
    .4byte  tower_effects, tower_fence                      # effects, what effect 8 (the fence) needs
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
entry   building_stage
    .4byte  3, building_text                                # name
    .4byte  no_stage_models, building_sounds                # models drawn as parts, sounds
    .4byte  building_start, 0                                      # called for a new match or a replay, for a round
    .4byte  building_draw, 0                                      # called after and before its parts are drawn
    .4byte  tower_effects, building_fence                   # effects, what effect 8 (the fence) needs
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
entry   museum_stage
    .4byte  3, museum_text                                  # name
    .4byte  no_stage_models, museum_sounds                  # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  museum_draw, 0                                      # called after and before its parts are drawn
    .4byte  museum_effects, museum_fence                    # effects, what effect 8 (the fence) needs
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
entry   finish00_stage
    .4byte  3, finish00_text                                # name
    .4byte  finish00_models, finish00_sounds                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  finish00_effects, finish00_fence                # effects, what effect 8 (the fence) needs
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
entry   finish01_stage
    .4byte  3, finish01_text                                # name
    .4byte  finish01_models, finish00_sounds                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  finish01_effects, finish01_fence                # effects, what effect 8 (the fence) needs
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
entry   finish02_stage
    .4byte  3, finish02_text                                # name
    .4byte  finish02_models, finish02_sounds                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  finish02_effects, finish02_fence                # effects, what effect 8 (the fence) needs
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
entry   finish03_stage
    .4byte  3, finish03_text                                # name
    .4byte  finish03_models, finish03_sounds                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  finish03_effects, finish03_fence                # effects, what effect 8 (the fence) needs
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
entry   finish04_stage
    .4byte  3, finish04_text                                # name
    .4byte  finish04_models, finish00_sounds                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  finish04_effects, finish04_fence                # effects, what effect 8 (the fence) needs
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
entry   finish05_stage
    .4byte  3, finish05_text                                # name
    .4byte  no_stage_models, finish00_sounds                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  finish05_draw, 0                                      # called after and before its parts are drawn
    .4byte  finish05_effects, finish05_fence                # effects, what effect 8 (the fence) needs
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
entry   adv_square_stage
    .4byte  3, adv_square_text                              # name
    .4byte  adv_square_models, finish00_sounds              # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_draw, 0                                      # called after and before its parts are drawn
    .4byte  adv_square_effects, adv_square_fence            # effects, what effect 8 (the fence) needs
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
entry   adv_square2_stage
    .4byte  3, adv_square2_text                             # name
    .4byte  adv_square_models, finish00_sounds              # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_draw, 0                                      # called after and before its parts are drawn
    .4byte  adv_square2_effects, adv_square2_fence          # effects, what effect 8 (the fence) needs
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
entry   adv_tower_stage
    .4byte  3, adv_tower_text                               # name
    .4byte  adv_tower_models, finish00_sounds               # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_tower_draw, 0                                      # called after and before its parts are drawn
    .4byte  adv_tower_effects, adv_tower_fence              # effects, what effect 8 (the fence) needs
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
entry   adv_tower2_stage
    .4byte  3, adv_tower2_text                              # name
    .4byte  adv_tower2_models, finish00_sounds              # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_draw, 0                                      # called after and before its parts are drawn
    .4byte  no_stage_effects, adv_tower2_fence              # effects, what effect 8 (the fence) needs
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
entry   adv_dam_stage
    .4byte  3, adv_dam_text                                 # name
    .4byte  adv_dam_models, finish00_sounds                 # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_draw, 0                                      # called after and before its parts are drawn
    .4byte  adv_dam_effects, adv_dam_fence                  # effects, what effect 8 (the fence) needs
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
entry   adv_dam2_stage
    .4byte  3, adv_dam2_text                                # name
    .4byte  adv_dam2_models, finish00_sounds                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_draw, 0                                      # called after and before its parts are drawn
    .4byte  no_stage_effects, adv_dam2_fence                # effects, what effect 8 (the fence) needs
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
entry   adv_bm_stage
    .4byte  3, adv_bm_text                                  # name
    .4byte  adv_bm_models, finish00_sounds                  # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  adv_draw, 0                                      # called after and before its parts are drawn
    .4byte  adv_bm_effects, adv_bm_fence                    # effects, what effect 8 (the fence) needs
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
entry   select_stage
    .4byte  3, select_text                                  # name
    .4byte  no_stage_models, finish00_sounds                # models drawn as parts, sounds
    .4byte  0, 0                                            # called for a new match or a replay, for a round
    .4byte  0, 0                                            # called after and before its parts are drawn
    .4byte  no_stage_effects, select_fence                  # effects, what effect 8 (the fence) needs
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
entry   no_stage_models
    .2byte  -1

# WESTERN: models the stage draws as parts, ended by -1.
entry   western_models
    .2byte  1579, -1

# AC_CARRIER: models the stage draws as parts, ended by -1.
entry   ac_carrier_models
    .2byte  1715, -1

# GREAT_BM: models the stage draws as parts, ended by -1.
entry   great_bm_models
    .2byte  -1

# FURNACE: models the stage draws as parts, ended by -1.
entry   furnace_models
    .2byte  2534, 4851, -1

# STORE: models the stage draws as parts, ended by -1.
entry   store_models
    .2byte  1540, -1

# HANGAR: models the stage draws as parts, ended by -1.
entry   hangar_models
    .2byte  1527, -1

# CAPSULE: models the stage draws as parts, ended by -1.
entry   capsule_models
    .2byte  1496, -1

# DAM: models the stage draws as parts, ended by -1.
entry   dam_models
    .2byte  1601, -1

# FINISH00: models the stage draws as parts, ended by -1.
entry   finish00_models
    .2byte  4488, -1

# FINISH01: models the stage draws as parts, ended by -1.
entry   finish01_models
    .2byte  4502, -1

# FINISH02: models the stage draws as parts, ended by -1.
entry   finish02_models
    .2byte  4513, -1

# FINISH03: models the stage draws as parts, ended by -1.
entry   finish03_models
    .2byte  4516, -1

# FINISH04: models the stage draws as parts, ended by -1.
entry   finish04_models
    .2byte  4520, -1

# ADV_SQUARE, ADV_SQUARE2: models the stage draws as parts, ended by -1.
entry   adv_square_models
    .2byte  2001, -1

# ADV_TOWER: models the stage draws as parts, ended by -1.
entry   adv_tower_models
    .2byte  1900, 2256, 2458, 2550, 2551, 2552, 2553, 2554, 2555, 2556, 2557, 2558
    .2byte  2559, 2560, 2561, 2562, 2563, 2564, 2565, 2566, 2567, 2568, 2569, 2570
    .2byte  2571, 2572, 2573, 2574, 2575, 2576, 2577, 2578, 2579, 2580, 2581, 2582
    .2byte  2583, 2584, 2585

# ADV_TOWER2: models the stage draws as parts, ended by -1.
entry   adv_tower2_models
    .2byte  -1

# ADV_DAM: models the stage draws as parts, ended by -1.
entry   adv_dam_models
    .2byte  1836, 2463, 2468, 2469, 2470, 2475, 2476, 2477, 2480, 2481, 2486, 2487
    .2byte  2491, 2492, 2496, 2497, 2502, 2505, 2506, 2510, -1

# ADV_DAM2: models the stage draws as parts, ended by -1.
entry   adv_dam2_models
    .2byte  1840, 2463, 2468, 2469, 2470, 2475, 2476, 2477, 2480, 2481, 2486, 2487
    .2byte  2491, 2492, 2496, 2497, 2502, 2505, 2506, 2510, -1

# ADV_BM: models the stage draws as parts, ended by -1.
entry   adv_bm_models
    .2byte  2464, 2465, 2466, 2467, 2471, 2472, 2473, 2474, 2478, 2479, 2482, 2483
    .2byte  2484, 2485, 2488, 2489, 2490, 2493, 2494, 2495, 2498, 2499, 2500, 2501
    .2byte  2503, 2504, 2507, 2508, 2509, 2511, 2512, 2513, -1

# What lies around the ring by stage, in 6 by 6 squares: models, width of all six together, how far
# beyond the picture a corner still counts as in view (Ground in include/stage.h).
# Used by draw_ground, ground_draw_one, room_00_draw.
entry   ground_layer_1
    .4byte  test_stage_ground_1; .float  0.0, 1.0           # 0 TEST
    .4byte  western_ground_1; .float  100.0, 1.0            # 1 WESTERN
    .4byte  ac_carrier_ground_1; .float  310.0, 1.0         # 2 AC_CARRIER
    .4byte  room_00_ground_1; .float  0.0, 10.0             # 3 ROOM_00
    .4byte  great_bm_ground_1; .float  7778.0, 1.0          # 4 GREAT_BM
    .4byte  furnace_ground_1; .float  2715.0, 1.0           # 5 FURNACE
    .4byte  store_ground_1; .float  260.0, 2.0              # 6 STORE
    .4byte  hangar_ground_1; .float  220.0, 1.0             # 7 HANGAR
    .4byte  capsule_ground_1; .float  0.0, 1.0              # 8 CAPSULE
    .4byte  dam_ground_1; .float  2121.0, 1.0               # 9 DAM
    .4byte  tower_ground_1; .float  0.0, 1.0                # 10 TOWER
    .4byte  building_ground_1; .float  0.0, 1.0             # 11 BUILDING
    .4byte  museum_ground_1; .float  54.0, 1.0              # 12 MUSEUM
    .4byte  finish00_ground_1; .float  0.0, 1.0             # 13 FINISH00
    .4byte  finish01_ground_1; .float  0.0, 1.0             # 14 FINISH01
    .4byte  finish02_ground_1; .float  0.0, 1.0             # 15 FINISH02
    .4byte  finish03_ground_1; .float  0.0, 1.0             # 16 FINISH03
    .4byte  finish04_ground_1; .float  0.0, 1.0             # 17 FINISH04
    .4byte  great_bm_ground_1; .float  7778.0, 1.0          # 18 FINISH05
    .4byte  no_ground_1; .float  0.0, 1.0                   # 19 ADV_SQUARE
    .4byte  no_ground_1; .float  0.0, 1.0                   # 20 ADV_SQUARE2
    .4byte  adv_tower_ground_1; .float  10000.0, 1.0        # 21 ADV_TOWER
    .4byte  no_ground_1; .float  0.0, 1.0                   # 22 ADV_TOWER2
    .4byte  adv_dam_ground_1; .float  420.0, 1.0            # 23 ADV_DAM
    .4byte  adv_dam_ground_1; .float  420.0, 1.0            # 24 ADV_DAM2
    .4byte  adv_bm_ground_1; .float  11000.0, 1.0           # 25 ADV_BM
    .4byte  select_ground_1; .float  0.0, 1.0               # 26 SELECT

# The second layer of squares by stage.
# Used by draw_ground, ground_draw_one, room_00_draw.
entry   ground_layer_2
    .4byte  test_stage_ground_2; .float  0.0, 1.0           # 0 TEST
    .4byte  western_ground_2; .float  48.0, 1.0             # 1 WESTERN
    .4byte  ac_carrier_ground_2; .float  100.0, 1.0         # 2 AC_CARRIER
    .4byte  room_00_ground_2; .float  0.0, 10.0             # 3 ROOM_00
    .4byte  great_bm_ground_2; .float  44.0, 1.0            # 4 GREAT_BM
    .4byte  furnace_ground_2; .float  62.0, 1.0             # 5 FURNACE
    .4byte  store_ground_2; .float  730.0, 2.0              # 6 STORE
    .4byte  hangar_ground_2; .float  40.0, 1.0              # 7 HANGAR
    .4byte  capsule_ground_2; .float  37.0, 1.0             # 8 CAPSULE
    .4byte  dam_ground_2; .float  0.0, 1.0                  # 9 DAM
    .4byte  tower_ground_2; .float  0.0, 1.0                # 10 TOWER
    .4byte  building_ground_2; .float  0.0, 1.0             # 11 BUILDING
    .4byte  museum_ground_2; .float  0.0, 1.0               # 12 MUSEUM
    .4byte  finish00_ground_2; .float  0.0, 1.0             # 13 FINISH00
    .4byte  finish01_ground_2; .float  0.0, 1.0             # 14 FINISH01
    .4byte  finish02_ground_2; .float  0.0, 1.0             # 15 FINISH02
    .4byte  finish03_ground_2; .float  0.0, 1.0             # 16 FINISH03
    .4byte  finish04_ground_2; .float  0.0, 1.0             # 17 FINISH04
    .4byte  finish05_ground_2; .float  44.0, 1.0            # 18 FINISH05
    .4byte  adv_square_ground_2; .float  0.0, 1.0           # 19 ADV_SQUARE
    .4byte  adv_square2_ground_2; .float  0.0, 1.0          # 20 ADV_SQUARE2
    .4byte  adv_tower_ground_2; .float  0.0, 1.0            # 21 ADV_TOWER
    .4byte  adv_tower2_ground_2; .float  0.0, 1.0           # 22 ADV_TOWER2
    .4byte  adv_dam_ground_2; .float  0.0, 1.0              # 23 ADV_DAM
    .4byte  adv_dam2_ground_2; .float  0.0, 1.0             # 24 ADV_DAM2
    .4byte  adv_bm_ground_2; .float  0.0, 1.0               # 25 ADV_BM
    .4byte  select_ground_2; .float  0.0, 1.0               # 26 SELECT

# More models by stage.
# Used by draw_stage_extras.
entry   stage_extra_models
    .4byte  no_extra_models                                 # 0 TEST
    .4byte  western_extra_models                            # 1 WESTERN
    .4byte  ac_carrier_extra_models                         # 2 AC_CARRIER
    .4byte  no_extra_models                                 # 3 ROOM_00
    .4byte  great_bm_extra_models                           # 4 GREAT_BM
    .4byte  furnace_extra_models                            # 5 FURNACE
    .4byte  no_extra_models                                 # 6 STORE
    .4byte  hangar_extra_models                             # 7 HANGAR
    .4byte  capsule_extra_models                            # 8 CAPSULE
    .4byte  no_extra_models                                 # 9 DAM
    .4byte  no_extra_models                                 # 10 TOWER
    .4byte  no_extra_models                                 # 11 BUILDING
    .4byte  museum_extra_models                             # 12 MUSEUM
    .4byte  no_extra_models                                 # 13 FINISH00
    .4byte  no_extra_models                                 # 14 FINISH01
    .4byte  no_extra_models                                 # 15 FINISH02
    .4byte  no_extra_models                                 # 16 FINISH03
    .4byte  no_extra_models                                 # 17 FINISH04
    .4byte  finish05_extra_models                           # 18 FINISH05
    .4byte  no_extra_models                                 # 19 ADV_SQUARE
    .4byte  no_extra_models                                 # 20 ADV_SQUARE2
    .4byte  adv_tower_extra_models                          # 21 ADV_TOWER
    .4byte  adv_tower2_extra_models                         # 22 ADV_TOWER2
    .4byte  adv_dam_extra_models                            # 23 ADV_DAM
    .4byte  adv_dam_extra_models                            # 24 ADV_DAM2
    .4byte  adv_bm_extra_models                             # 25 ADV_BM
    .4byte  no_extra_models                                 # 26 SELECT

# TEST, ROOM_00, STORE, DAM and 10 more: more models of the stage, ended by 0.
entry   no_extra_models
    .space  2

# WESTERN: more models of the stage, ended by 0.
entry   western_extra_models
    .2byte  1541, 0

# AC_CARRIER: more models of the stage, ended by 0.
entry   ac_carrier_extra_models
    .2byte  1706, 0

# GREAT_BM: more models of the stage, ended by 0.
entry   great_bm_extra_models
    .2byte  1906, 1905, 1904, 1903, 1902, 1901, 0

# FURNACE: more models of the stage, ended by 0.
entry   furnace_extra_models
    .2byte  1580, 1581, 1582, 1584, 0

# CAPSULE: more models of the stage, ended by 0.
entry   capsule_extra_models
    .space  2

# HANGAR: more models of the stage, ended by 0.
entry   hangar_extra_models
    .2byte  1523, 0

# MUSEUM: more models of the stage, ended by 0.
entry   museum_extra_models
    .2byte  2089, 2087, 0

# FINISH05: more models of the stage, ended by 0.
entry   finish05_extra_models
    .2byte  1906, 1905, 1904, 1903, 1902, 1901, 0

# ADV_TOWER: more models of the stage, ended by 0.
entry   adv_tower_extra_models
    .2byte  1833, 1826, 1829, 1838, 1842, 1899

# ADV_TOWER2: more models of the stage, ended by 0.
entry   adv_tower2_extra_models
    .space  2

# ADV_DAM, ADV_DAM2: more models of the stage, ended by 0.
entry   adv_dam_extra_models
    .2byte  1831, 1823, 1827, 0

# ADV_BM: more models of the stage, ended by 0.
entry   adv_bm_extra_models
    .2byte  1832, 1824, 1828, 1837, 1841, 1834, 0

# TEST: what effect 8 needs for the pieces of the fence: their models, five values for their flight,
# then points.
entry   test_stage_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   western_fence
    .4byte  western_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   ac_carrier_fence
    .4byte  ac_carrier_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   room_00_fence
    .4byte  room_00_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   great_bm_fence
    .4byte  great_bm_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   furnace_fence
    .4byte  furnace_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   store_fence
    .4byte  store_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   hangar_fence
    .4byte  hangar_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   capsule_fence
    .4byte  capsule_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   dam_fence
    .4byte  dam_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   tower_fence
    .4byte  tower_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   building_fence
    .4byte  building_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   museum_fence
    .4byte  museum_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   finish05_fence
    .4byte  finish05_fence_models; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   finish00_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   finish01_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   finish02_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   finish03_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   finish04_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   adv_square_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   adv_tower_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   adv_dam_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   adv_bm_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   adv_square2_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   adv_tower2_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   adv_dam2_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   select_fence
    .4byte  test_stage_sounds; .float  0.4, 0.823, 0.433, 0.85, 20.0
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
entry   western_fence_models
    .2byte  1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0
    .2byte  1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0
    .2byte  1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0
    .2byte  1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0
    .2byte  1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0, 1574, 0
    .2byte  1574, 0, 1574, 0

# AC_CARRIER: models of the pieces the fence breaks into.
entry   ac_carrier_fence_models
    .2byte  1710, 1, 1712, 0, 1712, 0, 1712, 0, 1712, 0, 1712, 0
    .2byte  1712, 0, 1712, 0, 1712, 0, 1712, 0, 1710, 1, 1712, 0
    .2byte  1712, 0, 1712, 0, 1712, 0, 1712, 0, 1712, 0, 1712, 0
    .2byte  1712, 0, 1712, 0, 1710, 1, 1712, 0, 1712, 0, 1712, 0
    .2byte  1712, 0, 1712, 0, 1712, 0, 1712, 0, 1712, 0, 1712, 0
    .2byte  1712, 0, 1710, 1

# ROOM_00: models of the pieces the fence breaks into.
entry   room_00_fence_models
    .2byte  1498, 1, 1503, 0, 1503, 0, 1503, 0, 1503, 0, 1503, 0
    .2byte  1503, 0, 1503, 0, 1503, 0, 1503, 0, 1498, 1, 1503, 0
    .2byte  1503, 0, 1503, 0, 1503, 0, 1503, 0, 1503, 0, 1503, 0
    .2byte  1503, 0, 1503, 0, 1503, 0, 1498, 1, 1503, 0, 1503, 0
    .2byte  1503, 0, 1503, 0, 1503, 0, 1503, 0, 1503, 0, 1503, 0
    .2byte  1503, 0, 1498, 1

# GREAT_BM: models of the pieces the fence breaks into.
entry   great_bm_fence_models
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0

# FURNACE: models of the pieces the fence breaks into.
entry   furnace_fence_models
    .2byte  1585, 0, 1586, 0, 1587, 0, 1588, 0, 1585, 0, 1585, 0
    .2byte  1586, 0, 1587, 0, 1588, 0, 1585, 0, 1585, 0, 1586, 0
    .2byte  1587, 0, 1588, 0, 1585, 0, 1585, 0, 1586, 0, 1587, 0
    .2byte  1588, 0, 1585, 0, 1585, 0, 1586, 0, 1587, 0, 1588, 0
    .2byte  1585, 0, 1585, 0, 1586, 0, 1587, 0, 1588, 0, 1585, 0
    .2byte  1585, 0, 1586, 0

# STORE: models of the pieces the fence breaks into.
entry   store_fence_models
    .2byte  1532, 0, 1532, 0, 1531, 1, 1531, 1, 1531, 1, 1532, 0
    .2byte  1532, 0, 1531, 1, 1531, 1, 1531, 1, 1532, 0, 1532, 0
    .2byte  1531, 1, 1531, 1, 1531, 1, 1532, 0, 1532, 0, 1531, 1
    .2byte  1531, 1, 1531, 1, 1532, 0, 1532, 0, 1531, 1, 1531, 1
    .2byte  1531, 1, 1532, 0, 1532, 0, 1531, 1, 1531, 1, 1531, 1
    .2byte  1532, 0, 1532, 0

# HANGAR: models of the pieces the fence breaks into.
entry   hangar_fence_models
    .2byte  1652, 3, 1654, 1, 1654, 1, 1654, 1, 1653, 2, 1655, 0
    .2byte  1654, 1, 1654, 1, 1654, 1, 1654, 1, 1654, 1, 1652, 3
    .2byte  1653, 2, 1655, 0, 1654, 1, 1654, 1, 1654, 1, 1654, 1
    .2byte  1654, 1, 1652, 3, 1653, 2, 1655, 0, 1654, 1, 1654, 1
    .2byte  1654, 1, 1654, 1, 1654, 1, 1654, 1, 1653, 2, 1652, 3
    .2byte  1654, 1, 1655, 0

# CAPSULE: models of the pieces the fence breaks into.
entry   capsule_fence_models
    .2byte  1648, 0, 1645, 0, 1631, 0, 1632, 0, 1629, 0, 1630, 0
    .2byte  1627, 0, 1628, 0, 1643, 0, 1646, 0, 1648, 0, 1645, 0
    .2byte  1642, 0, 1641, 0, 1640, 0, 1639, 0, 1638, 0, 1637, 0
    .2byte  1636, 0, 1634, 0, 1647, 0, 1644, 0, 1648, 0, 1645, 0
    .2byte  1631, 0, 1632, 0, 1629, 0, 1630, 0, 1627, 0, 1628, 0
    .2byte  1643, 0, 1646, 0

# DAM: models of the pieces the fence breaks into.
entry   dam_fence_models
    .2byte  1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0
    .2byte  1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0
    .2byte  1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0
    .2byte  1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0
    .2byte  1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0, 1664, 0
    .2byte  1664, 0, 1664, 0

# TOWER: models of the pieces the fence breaks into.
entry   tower_fence_models
    .2byte  1678, 0, 1676, 0, 1675, 0, 1677, 0, 1675, 0, 1677, 0
    .2byte  1675, 0, 1677, 0, 1675, 0, 1677, 0, 1678, 0, 1676, 0
    .2byte  1675, 0, 1677, 0, 1675, 0, 1677, 0, 1675, 0, 1677, 0
    .2byte  1675, 0, 1677, 0, 1678, 0, 1676, 0, 1675, 0, 1677, 0
    .2byte  1675, 0, 1677, 0, 1675, 0, 1677, 0, 1675, 0, 1677, 0
    .2byte  1678, 0, 1676, 0

# BUILDING: models of the pieces the fence breaks into.
entry   building_fence_models
    .2byte  1689, 0, 1686, 0, 1684, 0, 1691, 0, 1684, 0, 1691, 0
    .2byte  1684, 0, 1691, 0, 1684, 0, 1691, 0, 1689, 0, 1686, 0
    .2byte  1684, 0, 1691, 0, 1684, 0, 1691, 0, 1684, 0, 1691, 0
    .2byte  1684, 0, 1691, 0, 1689, 0, 1686, 0, 1684, 0, 1691, 0
    .2byte  1684, 0, 1691, 0, 1684, 0, 1691, 0, 1684, 0, 1691, 0
    .2byte  1689, 0, 1686, 0

# MUSEUM: models of the pieces the fence breaks into.
entry   museum_fence_models
    .2byte  2083, 0, 2084, 1, 2082, 2, 2083, 0, 2084, 1, 2082, 2
    .2byte  2083, 0, 2084, 1, 2082, 2, 2082, 2, 2083, 0, 2084, 1
    .2byte  2082, 2, 2083, 0, 2084, 1, 2082, 2, 2083, 0, 2084, 1
    .2byte  2082, 2, 2082, 2, 2083, 0, 2084, 1, 2082, 2, 2083, 0
    .2byte  2084, 1, 2082, 2, 2083, 0, 2084, 1, 2082, 2, 2082, 2
    .2byte  2082, 2, 2082, 2

# FINISH05: models of the pieces the fence breaks into.
entry   finish05_fence_models
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0, 1518, 0
    .2byte  1518, 0, 1518, 0

# TEST: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor. TEST, FINISH00, FINISH01, FINISH02 and 10 more: models of the pieces
# the fence breaks into.
entry   test_stage_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, 0, 0
    .4byte  0, sd_DSPCC_DEF, 0

# WESTERN: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   western_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_Western, sd_Fire_16k
    .4byte  sd_Fire_16k_off, sd_DSPCC_DEF, 0

# AC_CARRIER: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   ac_carrier_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_Ravin, sd_Harrier_Idling16
    .4byte  sd_Harrier_Idling16_off, sd_DSPCC_DEF, 0

# GREAT_BM: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   great_bm_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_UFOdiner, 0
    .4byte  0, sd_DSPCC_ON, 0

# ROOM_00: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   room_00_sounds
    .4byte  sd_GtrHit02_22, sd_ChainFall00_16, sd_Glass1e_22, sd_TripBack, 0
    .4byte  0, sd_DSPCC_ON, 0

# FURNACE: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   furnace_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_NightCall, sd_volcano00_16k
    .4byte  sd_volcano00_16k_off, sd_DSPCC_DEF, 0

# STORE: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   store_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_3rdSignal, 0
    .4byte  0, sd_DSPCC_DEF, 0

# HANGAR: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   hangar_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_Inspire, sd_Harrier_Idling16
    .4byte  sd_Harrier_Idling16_off, sd_DSPCC_DEF, 0

# CAPSULE: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   capsule_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_LSD, 0
    .4byte  0, sd_DSPCC_ON, 0

# TOWER: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   tower_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_GoodNoise, sd_Heli_16
    .4byte  sd_Heli_16_off, sd_DSPCC_DEF, 0

# BUILDING: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   building_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_Deeper, sd_Heli_16
    .4byte  sd_Heli_16_off, sd_DSPCC_DEF, 0

# MUSEUM: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   museum_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_BrainCreanser, 0
    .4byte  0, sd_DSPCC_ON, 0

# DAM: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end, setting
# of the sound processor.
entry   dam_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, sd_UnderTheSun, sd_WaterFall00_22
    .4byte  sd_WaterFall00_22_off, sd_DSPCC_DEF, 0

# FINISH02: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   finish02_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, 0, sd_Gusts01
    .4byte  sd_Gusts01_off, sd_DSPCC_DEF, 0

# FINISH03: sounds of the stage: the fence hit, the fence falls, glass, music, background, its end,
# setting of the sound processor.
entry   finish03_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, 0, sd_Space01_22k
    .4byte  sd_Space01_22k_off, sd_DSPCC_DEF, 0

# FINISH00, FINISH01, FINISH04, FINISH05 and 8 more: sounds of the stage: the fence hit, the fence
# falls, glass, music, background, its end, setting of the sound processor.
entry   finish00_sounds
    .4byte  sd_Net1e_22, sd_FenceFall00, sd_Glass1e_22, 0, 0
    .4byte  0, sd_DSPCC_DEF, 0
