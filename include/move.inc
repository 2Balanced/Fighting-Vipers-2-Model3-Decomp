# The language the moves are written in. A move is everything a fighter does from one standing
# position to the next: a step, an attack, a throw, being hit, getting up.
#
#   move      the head: status words, and the stance the move starts from and ends in
#   commands  carried out when the move starts (one routine for each kind, table D_274750);
#             they fill fields of the fighter's record
#   events    things that happen at a frame of the move (table D_2747C4), in order of the frame
#
# start_move (431F4) reads the first two parts, run_events (416E4) the third. src/data/moves.s
# is written in it. The names say what the routines do with the numbers; where that is not
# known, the comment gives the place in the record (offset in hex) the number goes to.
# Bits are counted from the left, bit 0 is the highest of a word. Angles: 0x10000 is a full turn.

# Head. \status goes to 6C, \more to 70. Stances: 0 standing, 3 crouching, 4 lying, 0x80 is
# added for the other foot in front, 0x7F is none of them.
    .macro  move status, from, to, more=0
    .4byte  \status
    .2byte  \from, \to
    .4byte  \more
    .endm

# ---- commands ---------------------------------------------------------------------------

# The last command of a move without events.
    .macro  stop
    .4byte  0
    .endm

# The last command: the events follow.
    .macro  events
    .byte   8, 0, 0, 0
    .endm

# Motion \n of the list in the data ROM; 0x7FFB to 0x7FFE: one of four the fighter's record holds.
    .macro  motion n
    .byte   1, 0
    .2byte  \n
    .endm

# The hit is out from frame \first to \last; the next move can start at \total.
    .macro  frames first, last, total
    .byte   2, 0
    .2byte  \first, \last, \total
    .endm

# A jump: takes off at frame \up, lands from \down on, goes on at frame \after once landed, and
# needs at least \least frames in the air; height, extra weight, and a factor for being hit.
    .macro  jump up, down, after, least, height, weight=0, factor=0, flag=0
    .byte   3, \flag
    .2byte  \up, \down, \after, \least, 0
    .float  \height, \weight, \factor
    .endm

# An attack: \kind picks the reaction (1A74), \type how it is guarded and what it does (1A75),
# damage, \stun the frames the hit gives both (1A5E), angle of the push, \mask 19E8, strength
# class (1A76); \a to \d go to 1A71, 1A80, 1A81 and 1A82.
    .macro  attack kind, type, damage, stun, angle, mask, strength=0, a=0, b=0, c=0, d=0
    .byte   4, \kind, \type, \damage
    .2byte  \stun, \angle
    .4byte  \mask
    .byte   \a, \strength, \b, \c, \d, 0, 0, 0
    .endm

# A throw: damage, the opponent's move, the angle; \low and \high go to 1A89 and 1A88.
    .macro  throw damage, foe_move, angle=0, low=0, high=0
    .byte   5, \damage, \low, \high
    .2byte  \foe_move, \angle
    .endm

# The motion begins at frame \frame, the body turned by \angle; the third number is never read.
    .macro  start_at frame, angle=0, unused=0
    .byte   6, 0
    .2byte  \frame, \angle, \unused
    .endm

# The body is turned by \angle against the way the fighter faces.
    .macro  turned angle
    .byte   7, 0
    .2byte  \angle
    .endm

# Move by itself: speeds, weight as in jump.
    .macro  carry x, y, weight, flag=0, unused=0
    .byte   9, 0, \flag, \unused
    .float  \x, \y, \weight
    .endm

# A choice between moves: the record only keeps the address of the first of them.
    .macro  choice a, b, c=0
    .byte   10, 0, 0, \a
    .2byte  \b, \c
    .endm

# Status bits that are set while the move runs (19EC), a second word (19F4) and a number (1A40).
    .macro  state bits, more=0, n=0
    .byte   11, 0
    .2byte  \n
    .4byte  \bits, \more
    .endm

    .macro  parts a, b, c
    .byte   12, \a, \b, \c
    .endm

# Damage by the distance to the opponent: \at_far from \far on, \at_near up to \near, and \at_middle
# at \middle if there is one.
    .macro  damage_by_distance at_far, far, near, at_middle=0, middle=0
    .byte   14, 0, \at_far, \at_middle
    .float  \far, \near, \middle
    .endm

# The opponent can answer with move \n up to frame \until; \flags says how (1A00).
    .macro  answer n, until, b, flags=0
    .byte   18, 0
    .2byte  \n
    .4byte  \flags
    .2byte  \until, \b
    .endm

    .macro  landing a, b, c, n=0
    .byte   20, \n
    .2byte  \a, \b, \c
    .endm

    .macro  score n
    .byte   21, 0
    .2byte  \n
    .endm

# 1A56, 1A58, 1A5C and 1A5A, each used once and then cleared.
    .macro  limits a, b, c, d
    .byte   24, 0, 0, 0
    .2byte  \a, \b, \c, \d
    .endm

    .macro  pace n
    .byte   26, \n, 0, 0
    .endm

# Damage by how long the buttons \mask were held: \least at \from frames, \most at \to.
    .macro  damage_by_hold mask, from, least, to, most
    .byte   27, 0, 0, \mask
    .2byte  \from, \least, \to, \most
    .endm

# Entry \n of the fighter's list of fixed poses.
    .macro  pose n
    .byte   28, 0
    .2byte  \n
    .endm

# Kinds the game goes over without doing anything.
    .macro  unused15 a
    .byte   15, 0, 0, \a
    .endm

    .macro  unused17 a, b
    .byte   17, 0, \a, 0
    .4byte  \b
    .endm

    .macro  unused19 a
    .byte   19, 0, 0, 0
    .4byte  0, 0, \a
    .endm

    .macro  unused22 a
    .byte   22, 0
    .2byte  \a
    .endm

    .macro  unused23 a, b
    .byte   23, 0, 0, \a, \b, 0, 0, 0
    .endm

    .macro  unused25
    .byte   25, 0, 0, 0, 0, 0, 0, 0
    .endm

# ---- events: at frame \at ------------------------------------------------------------------

    .macro  ev at, kind, n=0
    .2byte  \at
    .byte   \kind, \n
    .endm

    .macro  at_end at=0
    ev      \at, 0
    .endm

# Sound \code of the list in sounds.s.
    .macro  at_sound at, code
    ev      \at, 4
    .4byte  \code
    .endm

# Voice \n of the fighter.
    .macro  at_voice at, n
    ev      \at, 9, \n
    .endm

# Status bits (6C).
    .macro  at_status at, bit
    ev      \at, 5, \bit
    .endm

    .macro  at_no_status at, bit
    ev      \at, 6, \bit
    .endm

    .macro  at_flip_status21 at
    ev      \at, 1
    .endm

# Bits of the second status word (70).
    .macro  at_state at, bit
    ev      \at, 25, \bit
    .endm

    .macro  at_no_state at, bit
    ev      \at, 26, \bit
    .endm

    .macro  at_state27 at, on
    ev      \at, 41, \on
    .endm

# Down for good: no energy left, action 11 is asked for.
    .macro  at_defeat at
    ev      \at, 2
    .endm

# Lose \n, or get \n back.
    .macro  at_hurt at, n
    ev      \at, 8, \n
    .endm

    .macro  at_recover at, n
    ev      \at, 52, \n
    .endm

    .macro  at_energy at, n
    ev      \at, 18
    .2byte  \n, 0
    .endm

# Thrown off: angle, speed over the floor, speed upwards.
    .macro  at_push at, angle, speed, up
    ev      \at, 3
    .2byte  0, \angle
    .float  \speed, \up
    .endm

    .macro  at_turn at, angle
    ev      \at, 21
    .2byte  \angle, 0
    .endm

# The face: 0 as it is, 1 to 4.
    .macro  at_face at, n
    ev      \at, 16, \n
    .endm

# A hand (1 the one, 0 the other) goes over to shape \shape in \frames frames.
    .macro  at_hand at, hand, shape, frames
    ev      \at, 17
    .byte   \hand, \shape
    .2byte  \frames
    .4byte  0
    .endm

# Bits for the effects of the fighter and the stage (5E3C), and a number for them (5E40).
    .macro  at_effect at, bits, n=0
    ev      \at, 35, (\bits) >> 16
    .2byte  (\bits) & 0xFFFF
    .byte   \n, 0
    .endm

# An effect at part \part of the body.
    .macro  at_part_effect at, part
    ev      \at, 37, \part
    .endm

    .macro  at_part_effects at, bits, part
    ev      \at, 45, \bits
    .byte   \part, 0, 0, 0
    .endm

# A spark (56D78): its kind, the part of the body, a number, and two places.
    .macro  at_spark at, kind, part, n, x=0, y=0, z=0, x2=0, y2=0, z2=0
    ev      \at, 49, \kind
    .byte   \part, 0
    .2byte  \n
    .float  \x, \y, \z, \x2, \y2, \z2
    .endm

# Part of the body moves by another motion: on or off, \kind which.
    .macro  at_blend at, on, kind=0
    ev      \at, 39, \on
    .byte   \kind, 0, 0, 0
    .endm

    .macro  at_follow at, on, a, b, c=0
    ev      \at, 40, \on
    .2byte  \a, \b
    .4byte  \c
    .endm

# Slow motion: \n, frames (0: up to 15 before the end), flags.
    .macro  at_slow at, n, frames, flags
    ev      \at, 46, \n
    .2byte  \frames, \flags
    .endm

    .macro  at_light at, value
    ev      \at, 15
    .float  \value
    .endm

    .macro  at_no_shadow at, off
    ev      \at, 14, \off
    .endm

# Bits of 5DF8 and of 6060.
    .macro  at_5df8 at, bit
    ev      \at, 47, \bit
    .endm

    .macro  at_no_5df8 at, bit
    ev      \at, 48, \bit
    .endm

    .macro  at_6060 at, bit
    ev      \at, 50, \bit
    .endm

    .macro  at_no_6060 at, bit
    ev      \at, 51, \bit
    .endm

# Kinds the game goes over without doing anything.
    .macro  at_unused at, kind, n=0
    ev      \at, \kind, \n
    .endm
