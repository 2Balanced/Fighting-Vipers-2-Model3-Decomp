# The debug windows: what each line of a window shows, and the windows themselves.
# src/data/menus.s is written with these macros. window_draw draws a window, window_draw_line a
# line and window_change_value changes the value of the line that is chosen.

# How a value is stored: its size, and where its place counts from.
    .set    BYTE, 0
    .set    HALF, 1
    .set    WORD, 2
    .set    REAL, 3
    .set    ZSTR, 5                 # a text
    .set    OBJ, 16                 # add it: the place counts from the window's object
    .set    THROUGH, 32             # add it: from the address the window's object holds

# How it is shown.
    .set    FLOAT4, 0               # %13.4f
    .set    FLOAT8, 1               # %13.8f
    .set    DECIMAL, 2              # %8d
    .set    HEX, 4                  # %8x
    .set    HEX8, 5                 # %08x
    .set    UPPER, 6                # %8X
    .set    UPPER8, 7               # %08X
    .set    TEXT, 8                 # the text at the place
    .set    TEXT_RIGHT, 9           # the same, set to the right
    .set    TEXT_LEFT, 10           # the same, from the window's left edge
    .set    TEXT_AT, 11             # the text whose address is at the place
    .set    BIT, 14                 # ON or OFF: one bit
    .set    NAME, 15                # a word of a list, picked by the value
    .set    PLAIN, 16               # the line's text only

# One line, 32 bytes. Keys change the value by "step", and no further than low and high when
# "bound" is 1; with 2, low and high are the addresses of the bounds.
    .macro  line text, window, routine, place, step, low, high, type, bound, shown, mode
    .4byte  \text, \window, \routine, \place, \step, \low, \high
    .byte   \type, \bound, \shown, \mode
    .endm

# Text only.
    .macro  words text
    line    \text, 0, 0, 0, 0, 0, 0, 0, 0, PLAIN, 0
    .endm

# Opens a window, by its number.
    .macro  opens text, window
    line    \text, \window, 0, 0, 0, 0, 0, 0, 0, PLAIN, 0
    .endm

# Calls a routine.
    .macro  calls text, routine
    line    \text, 0, \routine, 0, 0, 0, 0, 0, 0, PLAIN, 0
    .endm

# Shows a number. With a step it can be changed, with low and high only between the two.
    .macro  number text, place, type, shown, step=0
    line    \text, 0, 0, \place, \step, 0, 0, \type, 0, \shown, 0
    .endm
    .macro  ranged text, place, type, shown, step, low, high
    line    \text, 0, 0, \place, \step, \low, \high, \type, 1, \shown, 0
    .endm

# The same for a number with a fraction.
    .macro  real text, place, type, step=0.0
    .4byte  \text, 0, 0, \place
    .float  \step, 0.0, 0.0
    .byte   \type, 0, FLOAT4, 0
    .endm
    .macro  ranged_real text, place, type, step, low, high
    .4byte  \text, 0, 0, \place
    .float  \step, \low, \high
    .byte   \type, 1, FLOAT4, 0
    .endm

# Shows one bit of a word as ON or OFF; bit 0 is the highest. With a step it can be switched.
    .macro  flag text, place, type, bit, step=1
    line    \text, 0, 0, \place, \step, 0, 0, \type, \bit, BIT, 0
    .endm

# Shows a value as a word of a list. "mode" says how: 1 takes the list itself, 2 the address where
# the list's address is; add 8 to set the word to the right. 3 shows the names of all 32 bits of
# the value (window_draw_bits), 4 the tasks (window_draw_task_times, or window_draw_task_list when
# the type is not BYTE).
    .macro  named text, place, type, list, mode
    line    \text, 0, \list, \place, 0, 0, 0, \type, \mode, NAME, \mode
    .endm
    .macro  ranged_name text, place, type, list, mode, low, high
    line    \text, 0, \list, \place, 1, \low, \high, \type, 1, NAME, \mode
    .endm

# A window, 52 bytes. "object" is what the places of its lines count from, "lines_of" the number
# of the window whose lines it shows (0: its own). Four routines: called when it opens, while it
# is the front one, after it was drawn, and when it closes. "at" is the column of the values.
    .macro  window title, object, lines_of, opened, front, drawn, closed, lines, number, count, x, y, width, rows, at
9:  .4byte  \object, \lines_of, \opened, \front, \drawn, \closed, \title, \lines, 9b
    .2byte  \number, \count
    .byte   \x, \y, \width, \rows, 0, 0, 0, 0, 0, \at
    .2byte  0
    .endm
