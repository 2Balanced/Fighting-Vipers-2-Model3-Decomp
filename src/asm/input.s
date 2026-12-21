/* FUNC 0x41EC 0x268 */
# Buttons, switches and outputs
#
# Each reading of the buttons gives four words: held, just pressed, just released, and bits that
# change with every press. The interrupt of a frame reads a set of its own (irq_buttons), for
# coins and the test mode; the game's is buttons_held. The analog inputs are read too, though the
# game has no such controls.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Sets up the serial port and clears the outputs.
func    io_init
    li      r3, 78
    putb    r3, IO_SERIAL_MODE
    li      r3, 0
    putb    r3, IO_SERIAL_CONTROL
    putb    r3, board_outputs
    blr

# Writes the output byte board_outputs: lamps and coin counters.
func    write_outputs
    getb    r3, board_outputs
    putb    r3, IO_OUTPUT
    blr

# Reads the buttons of both players and the system: held, pressed, released and toggled
# (buttons_held).
func    read_buttons
    li      r7, 0
    putb    r7, IO_CONTROL
    sync
    getb    r3, IO_SYSTEM
    li      r7, 1
    putb    r7, IO_CONTROL
    sync
    getb    r4, IO_SYSTEM
    getb    r5, IO_PLAYER1
    getb    r6, IO_PLAYER2
    rlwinm  r4, r4, 24, 1, 0
    slwi    r6, r6, 16
    slwi    r5, r5, 8
    or      r3, r3, r4
    or      r4, r5, r6
    nor     r7, r3, r4
    getw    r3, buttons_held
    getw    r6, buttons_toggled
    andc    r4, r7, r3
    andc    r5, r3, r7
    xor     r6, r6, r4
    putw    r7, buttons_held
    putw    r4, buttons_pressed
    putw    r5, buttons_released
    putw    r6, buttons_toggled
    blr

# The same for the frame interrupt, to irq_buttons.
func    read_buttons_frame
    li      r7, 0
    putb    r7, IO_CONTROL
    sync
    getb    r3, IO_SYSTEM
    li      r7, 1
    putb    r7, IO_CONTROL
    sync
    getb    r4, IO_SYSTEM
    getb    r5, IO_PLAYER1
    getb    r6, IO_PLAYER2
    rlwinm  r4, r4, 24, 1, 0
    slwi    r6, r6, 16
    slwi    r5, r5, 8
    or      r3, r3, r4
    or      r4, r5, r6
    nor     r7, r3, r4
    getw    r3, irq_buttons
    getw    r6, irq_buttons_toggled
    andc    r4, r7, r3
    andc    r5, r3, r7
    xor     r6, r6, r4
    putw    r7, irq_buttons
    putw    r4, irq_buttons_pressed
    putw    r5, irq_buttons_released
    putw    r6, irq_buttons_toggled
    blr

# Reads the switches of the board: held, pressed, released and toggled (board_switches). Without
# the switch for debug displays only the upper two count.
func    read_switches
    getb    r3, IO_SWITCHES
    nor     r3, r3, r3
    getw    r2, debug_switches
    btst    r2, 22                          # debug displays
    bne     .L_4374
    andi.   r3, r3, 0xC0
.L_4374:
    getb    r4, board_switches
    getb    r5, switches_toggled
    andc    r6, r3, r4
    andc    r7, r4, r3
    xor     r5, r5, r6
    putb    r3, board_switches
    putb    r6, board_switches_on
    putb    r7, board_switches_off
    putb    r5, switches_toggled
    blr

# Reads the eight analog inputs into both tables at once. Left over: the game has no analog
# controls.
func    read_adc_once
    li      r8, 8
    addr    r10, adc_history-4
    addr    r9, vol0-4
    li      r3, 0
    putw    r3, IO_ADC
.L_43D4:
    getb    r3, IO_ADC
    rlwimi  r3, r3, 8, 0xFF00
    rlwimi  r3, r3, 16, 0xFFFF0000
    stwu    r3, 4(r10)
    rlwinm  r3, r3, 0, 0xFF
    stwu    r3, 4(r9)
    addic.  r8, r8, -1
    bne-    .L_43D4
    blr

# Reads the eight analog inputs and keeps the last values of each.
func    read_adc
    li      r8, 8
    addr    r10, adc_history
    addr    r9, vol0
    li      r3, 0
    putw    r3, IO_ADC
.L_441C:
    lwz     r4, 0(r10)
    getb    r3, IO_ADC
    srwi    r4, r4, 8
    slwi    r3, r3, 24
    or      r7, r3, r4
    stw     r7, 0(r10)
    srwi    r3, r7, 24
    stw     r3, 0(r9)
    addi    r9, r9, 4
    addi    r10, r10, 4
    addic.  r8, r8, -1
    bne-    .L_441C
    blr
