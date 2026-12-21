/* FUNC 0x7434 0x24C */
# Commands to the sound board
#
# Commands go through a queue: sound_queue puts them there, and the interrupt of the board's port
# sends them on byte by byte, three for each command. sound_play, sound_play_game and
# sound_play_demo differ in what they do in the attract mode, where the settings may forbid sound.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Resets the port of the sound board and empties the queue.
func    sound_reset
    li      r3, 0x7F01
    putw    r3, sound_queue_state
    li      r3, 255
    putw    r3, sound_queue_data+124
    li      r3, 0
    li      r4, 64
    li      r5, 78
    li      r6, 55
    addr    r7, SOUND_DATA
    stb     r3, 4(r7)
    li      r2, 96
.L_746C:
    addic.  r2, r2, -1
    bne     .L_746C
    stb     r3, 4(r7)
    li      r2, 96
.L_747C:
    addic.  r2, r2, -1
    bne     .L_747C
    stb     r3, 4(r7)
    li      r2, 96
.L_748C:
    addic.  r2, r2, -1
    bne     .L_748C
    stb     r4, 4(r7)
    li      r2, 96
.L_749C:
    addic.  r2, r2, -1
    bne     .L_749C
    stb     r5, 4(r7)
    li      r2, 96
.L_74AC:
    addic.  r2, r2, -1
    bne     .L_74AC
    stb     r6, 4(r7)
    li      r2, 96
.L_74BC:
    addic.  r2, r2, -1
    bne     .L_74BC
    lis     r2, 0x500
.L_74C8:
    addic.  r2, r2, -1
    bne     .L_74C8
    li      r3, 0
    putw    r3, sound_queue_state
    blr

# Queues a sound command, but not in the attract mode unless the settings allow sound there.
func    sound_play
    push    r4, r5, r6, r7
    push    r8
    getb    r5, main_mode
    cmpwi   r5, 3                           # ADV_DSP
    bne     sound_queue_body
    b       sound_play_demo

# Queues a sound command, but not while the attract mode runs.
func    sound_play_game
    push    r4, r5, r6, r7
    push    r8
    getb    r5, main_mode
    cmpwi   r5, 3                           # ADV_DSP
    beq     sound_queue_end
    b       sound_queue_body

# Queues a sound command if the settings allow sound in the attract mode.
func    sound_play_demo
    addr    r5, bookkeep_assignment
    push    r3
    lbz     r3, 0x2F(r5)
    cmpwi   r3, 0
    pop     r3
    beq     sound_queue_end
    b       sound_queue_body

# Queues the command r3 for the sound board, if it is not 0; its lower three bytes are what gets
# sent. If 32 are waiting, it waits too. The first one switches on the interrupt that sends them.
func    sound_queue
    push    r4, r5, r6, r7
    push    r8
entry   sound_queue_body
.L_7584:
    cmpwi   r3, 0
    beq     .L_75E8
    addr    r4, sound_queue_state
    lwarx   r5, 0, r4
    rlwinm  r6, r5, 0, 0xFF
    rlwinm  r7, r5, 16, 0xFF
    addi    r6, r6, 1
    cmpwi   r6, 32
    bgt     .L_7584
    addr    r8, sound_queue_data
    stwx    r3, r7, r8
    addi    r7, r7, 4
    andi.   r7, r7, 0x7F
    rlwimi  r5, r6, 0, 0xFF
    rlwimi  r5, r7, 16, 0xFF0000
    stwcx.  r5, 0, r4
    bne     .L_7584
    cmpwi   r6, 1
    bne     .L_75E8
    addr    r4, SOUND_DATA
    li      r5, 39
    stb     r5, 4(r4)
entry   sound_queue_end
.L_75E8:
    pop     r8
    pop     r4, r5, r6, r7
    blr

# Sends the next byte of the queue to the sound board, from its interrupt: the last three of each
# word. When the queue is empty, it switches the interrupt off.
func    sound_send_byte
    addr    r3, sound_queue_state
    lwzx    r4, 0, r3
    rlwinm  r5, r4, 0, 0xFF
    rlwinm  r6, r4, 24, 0xFF
    andi.   r7, r6, 0x3
    bne     .L_7628
    addi    r6, r6, 1
.L_7628:
    addr    r8, sound_queue_data
    lbzx    r8, r6, r8
    addr    r9, SOUND_DATA
    stb     r8, 0(r9)
    addi    r6, r6, 1
    andi.   r6, r6, 0x7F
    cmpwi   r7, 3
    bne     .L_7654
    addic.  r5, r5, -1
.L_7654:
    rlwimi  r4, r5, 0, 0xFF
    rlwimi  r4, r6, 8, 0xFF00
    stwx    r4, 0, r3
    stwcx.  r4, 0, r3
    cmpwi   r5, 0
    bgt     .L_767C
    addr    r9, SOUND_DATA
    li      r8, 6
    stb     r8, 4(r9)
.L_767C:
    blr
