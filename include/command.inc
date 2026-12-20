# The language the fighters' commands are written in: what the player does with stick and
# buttons becomes a move. run_command_script (16BF8) carries it out, one routine for each
# operation (table D_110D1C). src/data/commands.s is written in it.
#
# The steps of a command are checked from the newest frame backwards: the record of a fighter
# keeps stick and buttons of the last 64 frames, and every step that fits goes on with the frame
# before. A step that does not fit goes back to the last open "try" and on at its address; with
# none left there is no move.
#
# Offsets are places in the fighter's record. Bits are counted from the left, bit 0 is the
# highest of a word.

# Stick and buttons. FORWARD and BACK go by the side the fighter looks to.
    .set    PUNCH,   0x001
    .set    KICK,    0x002
    .set    GUARD,   0x004
    .set    ESCAPE,  0x008
    .set    DOWN,    0x010
    .set    UP,      0x020
    .set    FORWARD, 0x100
    .set    BACK,    0x200

# The same as bits, for button_held and button_free.
    .set    BIT_BACK,    22
    .set    BIT_FORWARD, 23
    .set    BIT_UP,      26
    .set    BIT_DOWN,    27

    .macro  op1 code, b=0, h=0
    .byte   \code, \b
    .2byte  \h
    .endm

# ---- the end ----------------------------------------------------------------------------

# No move.
    .macro  no_move
    op1     0x00
    .endm

# Nothing yet: go on at \to in the next frame.
    .macro  look_again to
    op1     0x01
    .4byte  \to
    .endm

# Start move \n, \action in the upper half of the request.
    .macro  do_move n, action=0
    op1     0x02
    .2byte  \action, \n
    .endm

# The same, but keep waiting for what comes after it.
    .macro  do_move_keep n, action=0
    op1     0x03
    .2byte  \action, \n
    .endm

# The same for a move that has a left and a right form: the action is turned round with the fighter.
    .macro  do_move_side n, action=0
    op1     0x60
    .2byte  \action, \n
    .endm

# The same, and forget the follow-up (233C).
    .macro  do_move_forget n, action=0
    op1     0x61
    .2byte  \action, \n
    .endm

# In the air only, and only if there is time enough left before landing. \flags goes to 80.
    .macro  do_move_in_air n, action, flags
    op1     0x33
    .2byte  \action, \n
    .4byte  \flags
    .endm

# The same, but only if the hit comes before the fighter is back on the ground: the second number
# of the move's "frames" (the frame its hit ends) must not be above the time left in the air, the
# half word at 0xAC.
    .macro  do_move_on_landing n, action, flags
    op1     0x62
    .2byte  \action, \n
    .4byte  \flags
    .endm

# Start a move and set the word at 80.
    .macro  do_move_flags n, action, flags
    op1     0x69
    .2byte  \action, \n
    .4byte  \flags
    .endm

# A grip: move \n, the opponent's move \foe, and flags for 232C.
    .macro  do_grip n, action, foe, foe_action, flags
    op1     0x68
    .2byte  \action, \n
    .2byte  \foe_action, \foe
    .4byte  \flags
    .endm

# Only the second half of a grip (5DF4).
    .macro  do_grip_foe foe, foe_action=0
    op1     0x66
    .2byte  \foe_action, \foe
    .endm

# Action 45 with the rest of the request as it is.
    .macro  do_action_45
    op1     0x64
    .endm

# Answer the opponent's grip with the move asked for (1A44).
    .macro  do_answer
    op1     0x38
    .endm

# ---- stick and buttons --------------------------------------------------------------------

# Exactly these are held.
    .macro  held buttons
    op1     0x04, 0, \buttons
    .endm

# Others of these may be held between two steps, for \n changes.
    .macro  allow buttons, n=1
    op1     0x05, \n, \buttons
    .endm

    .macro  button_held bit
    op1     0x06, \bit
    .endm

    .macro  button_free bit
    op1     0x07, \bit
    .endm

# Exactly these are held, and went down in this frame.
    .macro  pressed buttons
    op1     0x08, 0, \buttons
    .endm

# The steps that follow lie within \n frames.
    .macro  within n
    op1     0x0A, \n
    .endm

# Go on by the stick: held forward, held back, neither.
    .macro  by_stick forward, back, neither
    op1     0x21
    .4byte  \forward, \back, \neither
    .endm

# Start from the frame noted in 231C (0) or 231D (1).
    .macro  from_frame which
    op1     0x22, \which
    .endm

# What was held when the running move was started (2318).
    .macro  held_at_start buttons
    op1     0x6F, 0, \buttons
    .endm

# A field of the history entry itself: at least \n, or with bit \bit set.
    .macro  history_least offset, n
    op1     0x5E
    .2byte  \n, \offset
    .endm

    .macro  history_bit bit
    op1     0x5F, \bit
    .endm

# ---- where to go on -------------------------------------------------------------------------

# If a step from here on does not fit, go on at \to with everything as it was here.
    .macro  try to
    op1     0x0B
    .4byte  \to
    .endm

    .macro  try57 to
    op1     0x57
    .4byte  \to
    .endm

# The same without going back in the frames.
    .macro  or_else to
    op1     0x0D
    .4byte  \to
    .endm

# Go on at \to once the wait is over.
    .macro  then to
    op1     0x0E
    .4byte  \to
    .endm

    .macro  goto to
    op1     0x14
    .4byte  \to
    .endm

# Wait for frame (half word at \offset) + \n of the move, then go on behind this.
    .macro  wait_frame offset, n=0
    op1     0x0F
    .2byte  \offset, \n
    .endm

# Fails once the move is past that frame.
    .macro  before_frame offset, n=0
    op1     0x2F
    .2byte  \n, \offset
    .endm

    .macro  forget_follow
    op1     0x13
    .endm

# What follows move \n ... : script \to from frame \frame on.
    .macro  follow n, frame, to
    op1     0x23
    .2byte  \n, \frame
    .4byte  \to
    .endm

    .macro  follow_grip n, flags
    op1     0x5C
    .4byte  \n, \flags
    .endm

# ---- a value ----------------------------------------------------------------------------------

    .macro  load_w offset
    op1     0x19, 0, \offset
    .endm

    .macro  load_b offset
    op1     0x1B, 0, \offset
    .endm

    .macro  load n
    op1     0x1F, 0, \n
    .endm

    .macro  load_foe_w offset
    op1     0x46, 0, \offset
    .endm

    .macro  store_h offset
    op1     0x1D, 0, \offset
    .endm

    .macro  store_b offset
    op1     0x1E, 0, \offset
    .endm

# Goes on only if the value is \n ...
    .macro  is n
    op1     0x15
    .4byte  \n
    .endm

# ... or at least \n.
    .macro  is_least n
    op1     0x17
    .4byte  \n
    .endm

    .macro  case n, to
    op1     0x16
    .4byte  \n, \to
    .endm

# One of the bits of \mask is set in the value: go on at \to.
    .macro  case_bits mask, to
    op1     0x3B
    .4byte  \mask, \to
    .endm

# One more in the byte at \offset; half of the damage is added to 6074 (a row of hits).
    .macro  count_hit offset
    op1     0x6C, 0, \offset
    .endm

# ---- conditions ---------------------------------------------------------------------------------

# Bits of the fighter's words: flags (0), mode (74), status (6C), the running action (4C), ...
    .macro  if_flag bit
    op1     0x24, \bit
    .endm

    .macro  if_no_flag bit
    op1     0x25, \bit
    .endm

    .macro  if_mode bit
    op1     0x26, \bit
    .endm

    .macro  if_no_mode bit
    op1     0x27, \bit
    .endm

    .macro  if_status bit
    op1     0x28, \bit
    .endm

    .macro  if_foe_status bit
    op1     0x2A, \bit
    .endm

    .macro  if_no_foe_status bit
    op1     0x2B, \bit
    .endm

    .macro  if_action_bit bit
    op1     0x2E, \bit
    .endm

    .macro  if_124 bit
    op1     0x35, \bit
    .endm

    .macro  if_no_124 bit
    op1     0x36, \bit
    .endm

    .macro  if_78 bit
    op1     0x55, \bit
    .endm

    .macro  if_84 bit
    op1     0x6A, \bit
    .endm

    .macro  if_no_84 bit
    op1     0x6B, \bit
    .endm

    .macro  if_noted bit
    op1     0x58, \bit
    .endm

    .macro  if_not_noted bit
    op1     0x5A, \bit
    .endm

    .macro  note bit
    op1     0x5B, \bit
    .endm

    .macro  if_no_f44 mask
    op1     0x6E
    .4byte  \mask
    .endm

# Bit 29 of the word at 124 becomes bit 0.
    .macro  take_124
    op1     0x37
    .endm

# Distance to the opponent.
    .macro  farther_than distance
    op1     0x30
    .float  \distance
    .endm

    .macro  nearer_than distance
    op1     0x31
    .float  \distance
    .endm
