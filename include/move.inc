# The language the moves are written in. A move is everything a fighter does from one standing
# position to the next: a step, an attack, a throw, being hit, getting up.
#
#   move      the head: status words, and the stance the move starts from and ends in
#   commands  carried out when the move starts (one routine for each kind, table motion_commands);
#             they fill fields of the fighter's record
#   events    things that happen at a frame of the move (table event_routines), in order of the frame
#
# start_move (431F4) reads the first two parts, run_events (416E4) the third. src/data/moves.s
# is written in it. The names say what the routines do with the numbers; where that is not
# known, the comment gives the field of the record (struct Player in player.h) the number goes to.
# Bits are counted from the left, bit 0 is the highest of a word. Angles: 0x10000 is a full turn.

# Head. \status goes to mot_kind, \more to mot_kind2. Stances: 0 standing, 1 walking
# forward, 2 walking back, 3 guarding, 4 lying; 0x80 is added when crouching; 0x7F is none of them.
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

# The move that follows by itself when the motion is over: 0x7FFF is the same again, and 0x7FFE, 0x7FFD,
# 0x7FFC and 0x7FFB are the fighter's own for standing, crouching, guarding and both of the last.
    .macro  next_move n
    .byte   1, 0
    .2byte  \n
    .endm

# The hit is out from frame \first to \last; the next move can start at \total.
    .macro  frames first, last, total
    .byte   2, 0
    .2byte  \first, \last, \total
    .endm

# A jump: takes off at frame \off, stays at frame \hold as long as it is in the air and goes on at
# \land; \height is where the centre of gravity stands on landing, \weight is added to the pull of
# the earth, \factor is how much of a blow's push upwards counts. \zero is never read; the last of
# the five numbers could be a frame from which the next move can start, but it is always 0.
    .macro  jump zero, off, hold, land, height, weight=0, factor=0, flag=0
    .byte   3, \flag
    .2byte  \zero, \off, \hold, \land, 0
    .float  \height, \weight, \factor
    .endm

# An attack: \unit is what strikes and picks the reaction (attk_unit), \point how it is guarded
# and where it hits (attk_point): 0 high punch, 7 high kick, 1 middle, 3 from a jump, 2 low, 5 low
# slide or sweep, 6 low jab, 4 at one who lies, 8 grip of a throw, 9 the same at one who crouches
# or lies. Then damage, \how bits for the time it holds the other one (stun), angle of the push,
# \mask for attk_bits, strength (a line of strength_effects). \sound is a list of sounds of its
# own (hit_sound_lists). The last three are frames the other one is held, if not worked out from
# the rest: by a blow that is guarded, one that hits, and one that hits a fighter who is
# attacking.
    .macro  attack unit, point, damage, how, angle, mask, strength=0, sound=0, guarded=0, hit=0, counter=0
    .byte   4, \unit, \point, \damage
    .2byte  \how, \angle
    .4byte  \mask
    .byte   \sound, \strength, \guarded, \hit, \counter, 0, 0, 0
    .endm

# A throw: damage, the opponent's move, the angle; a throw to one side takes both there between the
# frames \low and \high.
    .macro  throw damage, foe_move, angle=0, low=0, high=0
    .byte   5, \damage, \low, \high
    .2byte  \foe_move, \angle
    .endm

# The frame in which one who is thrown or knocked down hits the ground (jump_land); the damage of a
# throw is taken then. The motion turns the body by \angle. The third number is never read.
    .macro  lands_at frame, angle=0, unused=0
    .byte   6, 0
    .2byte  \frame, \angle, \unused
    .endm

# The body is turned by \angle against the way the fighter faces.
    .macro  turned angle
    .byte   7, 0
    .2byte  \angle
    .endm

# A leap at the opponent: where to come down, seen from them (\x on the line between the two, \y
# beside it), the weight as in jump, and the number of frames in the air.
    .macro  leap x, y, weight, frames=0, unused=0
    .byte   9, 0, \frames, \unused
    .float  \x, \y, \weight
    .endm

# A move that can follow on this one: what has to happen for it (\kind: 1 the blow hits, 2 it is guarded,
# 4 it hits as a counter, 3 the throw leaves the opponent without energy; find_follow_up looks for it),
# from which frame on, and the move. The record keeps the address of the first of these lines.
    .macro  choice kind, frame, move=0
    .byte   10, 0, 0, \kind
    .2byte  \frame, \move
    .endm

# What kind of blow it is, by bits: 0xA00000 a punch, 0x100000 a low one, 0x84000 an elbow, 0x440000
# and 0x28000 kicks, 0x10000 and 0x1000 low ones, 0xC00 a knee; 0x80000000 from the right side of
# the body. set_foe_blow_kind hands them to the opponent, but no command script asks for them. With
# 0x40000000 a hit becomes a throw, and \more is what the opponent does then. With 0x4000000 the
# fighter can be thrown all through the attack.
    .macro  blow_kind bits, more=0, n=0
    .byte   11, 0
    .2byte  \n
    .4byte  \bits, \more
    .endm

# The move can be broken off with another from frame \first to \last; its motion is played back to
# frame \back for that.
    .macro  cancel last, back, first
    .byte   12, \last, \back, \first
    .endm

# Damage by the distance to the opponent: the attack's own at the distance \from, \damage at \to, and
# a straight line between the two, over \middle_damage at \middle if there is one.
    .macro  damage_by_distance damage, from, to, middle_damage=0, middle=0
    .byte   14, 0, \damage, \middle_damage
    .float  \from, \to, \middle
    .endm

# The opponent can answer the throw with move \n, which begins in frame \frame; \until is the last frame
# to ask for it (\frame, if that is earlier). \flags says how (answer_flags).
    .macro  answer n, frame, until, flags=0
    .byte   18, 0
    .2byte  \n
    .4byte  \flags
    .2byte  \frame, \until
    .endm

# The fighter can break the fall: after frame \from, and more than \least frames before the ground;
# still in the air if at least \in_air frames are left, else on the ground. It costs \damage.
    .macro  break_fall from, least, in_air, damage=0
    .byte   20, \damage
    .2byte  \from, \least, \in_air
    .endm

# Getting up can be broken off with a punch or a kick from frame \n on.
    .macro  rise_cancel n
    .byte   21, 0
    .2byte  \n
    .endm

# Goes on with \move between the frames \first and \last once the buttons have been pressed \presses
# times.
    .macro  mash first, last, move, presses
    .byte   24, 0, 0, 0
    .2byte  \first, \last, \move, \presses
    .endm

# How much larger the balls of the part that strikes are: 1.0, 1.2, 1.5, 0.8 or 0.5 times.
    .macro  attack_size n
    .byte   26, \n, 0, 0
    .endm

# Damage by how long the buttons \mask were held: \least at \from frames, \most at \to.
    .macro  damage_by_hold mask, from, least, to, most
    .byte   27, 0, 0, \mask
    .2byte  \from, \least, \to, \most
    .endm

# The fighter's weapon is moved by a motion of its own.
    .macro  weapon_motion n
    .byte   28, 0
    .2byte  \n
    .endm

# The next three do nothing when the move starts; other routines look for them with
# find_move_command.
# In the move of a fighter who has been hit: the angle they fly off at, and a factor for how far.
    .macro  thrown_off angle, factor
    .byte   17, 0
    .2byte  \angle
    .float  \factor
    .endm

# In the move of a fighter who is thrown: where they stand, seen from the one who throws.
    .macro  throw_offset x, y, z
    .byte   19, 0, 0, 0
    .float  \x, \y, \z
    .endm

# In an attack: the throw that follows if it hits.
    .macro  throw_on_hit n
    .byte   22, 0
    .2byte  \n
    .endm

# Kinds nothing looks at.
    .macro  unused15 a
    .byte   15, 0, 0, \a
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

# Status bits (mot_kind).
    .macro  at_status at, bit
    ev      \at, 5, \bit
    .endm

    .macro  at_no_status at, bit
    ev      \at, 6, \bit
    .endm

# Turns the motion over, left for right.
    .macro  at_flip_mirror at
    ev      \at, 1
    .endm

# Bits of the second status word (mot_kind2).
    .macro  at_state at, bit
    ev      \at, 25, \bit
    .endm

    .macro  at_no_state at, bit
    ev      \at, 26, \bit
    .endm

# The fighter can jump off the wall, or no longer.
    .macro  at_wall_jump at, on
    ev      \at, 41, \on
    .endm

# The fighter has come to lie on the ground; action 11 (RISE) takes over.
    .macro  at_lie_down at
    ev      \at, 2
    .endm

# Lose \n, or get \n back.
    .macro  at_hurt at, n
    ev      \at, 8, \n
    .endm

    .macro  at_recover at, n
    ev      \at, 52, \n
    .endm

# How long the fighter has to lie on the ground when the attack has missed.
    .macro  at_down_time at, n
    ev      \at, 18
    .2byte  \n, 0
    .endm

# Thrown off: angle, speed over the floor, and for how many frames they rise.
    .macro  at_push at, angle, speed, up
    ev      \at, 3
    .2byte  0, \angle
    .float  \speed, \up
    .endm

# From here on the motion turns the body by \angle, like turned.
    .macro  at_turn at, angle
    ev      \at, 21
    .2byte  \angle, 0
    .endm

# The face: 0 as it is, 1 to 4.
    .macro  at_face at, n
    ev      \at, 16, \n
    .endm

# A hand (1 the one, 0 the other) takes shape \shape. Nothing reads \frames.
    .macro  at_hand at, hand, shape, frames
    ev      \at, 17
    .byte   \hand, \shape
    .2byte  \frames
    .4byte  0
    .endm

# Effects for the running move (effect_bits), by bits: 2 a cloud of dust from a hard fall, 3 and 4 a
# row of them behind a slide, 5 the films of SANMAN's armour, 6 and 7 those of EMI's, 8 the laser of
# EMI's bear; 16 and 17 the feet, 18 and 19 the hands leave flashes behind, for \n frames. Bit 0
# starts the dust anew; nothing asks for bit 1.
    .macro  at_effect at, bits, n=0
    ev      \at, 35, (\bits) >> 16
    .2byte  (\bits) & 0xFFFF
    .byte   \n, 0
    .endm

# A burst at part \part of the body, for a blow inside a throw (effect 13).
    .macro  at_part_effect at, part
    ev      \at, 37, \part
    .endm

# The same by bits: 1 the glow on a hand or foot (effect 4), 2 the burst. All five have 1.
    .macro  at_part_effects at, bits, part
    ev      \at, 45, \bits
    .byte   \part, 0, 0, 0
    .endm

# The trail of weapon or limb \n, for a number of frames, and the places of its two edges on their
# bones. \unread is always 255.
    .macro  at_trail at, n, unread, frames, x=0, y=0, z=0, x2=0, y2=0, z2=0
    ev      \at, 49, \n
    .byte   \unread, 0
    .2byte  \frames
    .float  \x, \y, \z, \x2, \y2, \z2
    .endm

# The fighter takes up the weapon, or puts it back. \where: the part of the motion it moves with from
# then on, 18 or 16 for the weapon's own bones (the first two, the other two), else 8 for a hand or 4
# for a foot, and 2 more for the right one.
    .macro  at_weapon at, on, where=0
    ev      \at, 39, \on
    .byte   \where, 0, 0, 0
    .endm

# Whether the wall stops the fighter, and what happens then: the move, the damage and the sound.
    .macro  at_wall_hit at, on, move, damage, sound=0
    ev      \at, 40, \on
    .2byte  \move, \damage
    .4byte  \sound
    .endm

# The camera of a throw: its number, frames (0: up to 15 before the end), flags.
    .macro  at_throw_camera at, n, frames, flags
    ev      \at, 46, \n
    .2byte  \frames, \flags
    .endm

# Shakes the camera up and down.
    .macro  at_shake at, value
    ev      \at, 15
    .float  \value
    .endm

# Whether the fighter keeps turning towards the opponent, and the bits of turn_flag one by one: 31 no
# turning, 30 not moved sideways by coli_sidestep.
    .macro  at_turning at, on
    ev      \at, 14, \on
    .endm

    .macro  at_turn_flag at, bit
    ev      \at, 47, \bit
    .endm

    .macro  at_no_turn_flag at, bit
    ev      \at, 48, \bit
    .endm

# The wheels: four bits for each of the two (tire_flag).
    .macro  at_wheels at, bit
    ev      \at, 50, \bit
    .endm

    .macro  at_no_wheels at, bit
    ev      \at, 51, \bit
    .endm

# Kinds the game goes over without doing anything.
    .macro  at_unused at, kind, n=0
    ev      \at, \kind, \n
    .endm
