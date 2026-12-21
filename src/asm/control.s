/* FUNC 0x15A4C 0x23E0 */
/* DATA 0x110C68 */
# Control: from buttons to moves
#
# From stick and buttons to moves. Once a frame the task "control" takes the buttons of both
# fighters, which the input task or the computer player has left at 0x2318, writes them into a
# history of 64 frames in the fighter's record and counts how long each is held. Then it decides
# what the fighter does next and leaves the request at 0x48: guard, a command, a jump or a step.
# The commands are small programs, one for each fighter (src/data/commands.s), that look for their
# movements in the history, from the newest frame back; run_command_script carries them out.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Task "control": turns the buttons of both players into what their fighters do, once a frame.
func    control
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    lis     r3, 0x1000
    stw     r3, 0x2324(r14)
    stw     r3, 0x2324(r15)
    addr    r3, control_frame
    stw     r3, 4(r12)
entry   control_frame
    enter
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_15B28
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    getw    r3, main_mode_mask
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    bne     .L_15AC4
    getw    r3, entry1_ptr
    lwz     r4, 0(r3)
    btst    r4, 1
    beq     .L_15AD8
.L_15AC4:
    getw    r3, buttons_held
    rlwinm  r10, r3, 24, 0xFF
    rlwimi  r10, r3, 31, 0x8
    stb     r10, 0x2318(r14)
.L_15AD8:
    bl      control_step_player
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    getw    r3, main_mode_mask
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    bne     .L_15B10
    getw    r3, entry2_ptr
    lwz     r4, 0(r3)
    btst    r4, 1
    beq     .L_15B24
.L_15B10:
    getw    r3, buttons_held
    rlwinm  r10, r3, 16, 0xFF
    rlwimi  r10, r3, 30, 0x8
    stb     r10, 0x2318(r14)
.L_15B24:
    bl      control_step_player
.L_15B28:
    return

# One frame for the fighter r14, whose buttons stand at 0x2318: writes them into the history of 64
# frames (0x1B18, 32 bytes each) and counts how long they are held. Bit 28 of 0x2324 starts
# everything afresh; nothing counts as pressed while round_end is 3. r20 becomes the fighter's
# command script, or the place in it where a command under way goes on (0x2338). Shaking oneself
# free (GACHA) and getting up (RISE, with the way to roll) are settled here, the rest in
# control_player_step.
func    control_step_player
    enter
    pushm   16
    stw     r1, 0x44(r12)
    lwz     r22, 0x2324(r14)
    lbz     r30, 0x2318(r14)
    li      r20, 0
    getb    r3, round_end
    cmpwi   r3, 3
    bne     .L_15B70
    li      r30, 0
.L_15B70:
    btst    r22, 28
    beq     .L_15BF4
    li      r3, 0
    mr      r22, r3
    stw     r22, 0x2324(r14)
    stw     r3, 0x2338(r14)
    sth     r3, 0x2348(r14)
    stw     r3, 0x233C(r14)
    stw     r3, 0x2362(r14)
    sth     r3, 0x5E0A(r14)
    sth     r3, 0x2354(r14)
    sth     r3, 0x2356(r14)
    sth     r3, 0x2358(r14)
    sth     r3, 0x235A(r14)
    sth     r3, 0x235C(r14)
    sth     r3, 0x235E(r14)
    sth     r3, 0x2360(r14)
    stw     r3, 0x2328(r14)
    stw     r3, 0x1AFC(r14)
    stb     r30, 0x1B18(r14)
    stb     r30, 0x1B19(r14)
    stw     r3, 0x1B1C(r14)
    stb     r3, 0x1B20(r14)
    stb     r3, 0x1B22(r14)
    stb     r3, 0x1B24(r14)
    stb     r3, 0x1B26(r14)
    stb     r3, 0x1B28(r14)
    stb     r3, 0x1B2A(r14)
    stb     r3, 0x1B2C(r14)
    li      r3, 1
    stb     r3, 0x231A(r14)
    stb     r3, 0x231B(r14)
    b       control_reset_looks
.L_15BF4:
    getw    r3, main_mode_mask
    lis     r4, 0x100
    cmpw    r3, r4
    bne     .L_15C1C
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x60                    # READY_INT, READY_DSP
    beq     .L_15C1C
    andi.   r30, r30, 0xD4
.L_15C1C:
    rlwimi  r22, r22, 31, 0x20000000
    rlwinm  r22, r22, 0, ~0x40000000
    lwz     r3, 0x233C(r14)
    cmpwi   r3, 0
    beq     .L_15C4C
    lhz     r3, 0x234C(r14)
    cmpwi   r3, 0
    beq     .L_15C48
    addi    r3, r3, -1
    sth     r3, 0x234C(r14)
    b       .L_15C4C
.L_15C48:
    stw     r3, 0x233C(r14)
.L_15C4C:
    lhz     r3, 0x5E0A(r14)
    cmpwi   r3, 0
    beq     .L_15C60
    addi    r3, r3, -1
    sth     r3, 0x5E0A(r14)
.L_15C60:
    lwz     r21, 0(r14)
    lwz     r27, 0x6C(r14)
    btst    r21, 27                         # compel
    beq     .L_15C88
    li      r3, 0
    stw     r3, 0x2338(r14)
    sth     r3, 0x2348(r14)
    sth     r3, 0x5E0A(r14)
    oris    r22, r22, 0x4000
    b       .L_15CC0
.L_15C88:
    lwz     r20, 0x2338(r14)
    btst    r27, 31                         # change
    beq     .L_15CAC
    oris    r22, r22, 0x4000
    lwz     r3, 0x70(r14)
    btst    r3, 19                          # tsukami
    bne     .L_15CAC
    btst    r3, 18                          # tsukamare
    beq     .L_15CE0
.L_15CAC:
    cmpwi   r20, 0
    beq     .L_15CC0
    lhz     r3, 0x2348(r14)
    cmpwi   r3, 0
    bne     .L_15CE0
.L_15CC0:
    lbz     r3, 0xB8(r14)
    slwi    r2, r3, 2
    addis   r2, r2, command_scripts@ha
    addi    r2, r2, command_scripts@l
    lwz     r20, 0(r2)
    li      r3, 0
    stw     r3, 0x2338(r14)
    sth     r3, 0x5E0A(r14)
.L_15CE0:
    lbz     r8, 0x231A(r14)
    addi    r9, r8, -1
    slwi    r10, r8, 5
    add     r10, r10, r14
    rlwinm  r9, r9, 5, 0x7E0
    add     r9, r9, r14
    lbz     r7, 0x1B18(r9)
    lbz     r6, 0x1B19(r9)
    andc    r31, r30, r7
    stb     r30, 0x1B18(r10)
    stb     r31, 0x1B1A(r10)
    andc    r18, r7, r30
    stb     r18, 0x1B1B(r10)
    mr      r5, r30
    andi.   r0, r30, 0xC0
    bne     .L_15D28
    andi.   r2, r6, 0xC0
    or      r5, r5, r2
.L_15D28:
    andi.   r0, r5, 0x30
    bne     .L_15D38
    andi.   r2, r6, 0x30
    or      r5, r5, r2
.L_15D38:
    stb     r5, 0x1B19(r10)
    bl      update_button_hold_state
    lwz     r3, 0x2328(r14)
    stw     r3, 0x1B1C(r10)
    lhz     r3, 0x2354(r14)
    sth     r3, 0x1B20(r10)
    lhz     r3, 0x2356(r14)
    sth     r3, 0x1B22(r10)
    lhz     r3, 0x2358(r14)
    sth     r3, 0x1B24(r10)
    lhz     r3, 0x235A(r14)
    sth     r3, 0x1B26(r10)
    lhz     r3, 0x235C(r14)
    sth     r3, 0x1B28(r10)
    lhz     r3, 0x235E(r14)
    sth     r3, 0x1B2A(r10)
    lhz     r3, 0x2360(r14)
    sth     r3, 0x1B2C(r10)
    addi    r8, r8, 1
    andi.   r8, r8, 0x3F
    stb     r8, 0x231A(r14)
    addi    r7, r8, 1
    andi.   r7, r7, 0x3F
    lbz     r3, 0x231C(r14)
    cmpw    r3, r8
    bne     .L_15DA4
    stb     r7, 0x231C(r14)
.L_15DA4:
    lbz     r3, 0x231D(r14)
    cmpw    r3, r8
    bne     .L_15DB4
    stb     r7, 0x231D(r14)
.L_15DB4:
    lbz     r3, 0x231E(r14)
    cmpw    r3, r8
    bne     .L_15DC4
    stb     r7, 0x231E(r14)
.L_15DC4:
    lwz     r23, 0x74(r14)
    btst    r21, 30                         # left_look
    bne     .L_15DDC
    li      r29, 64
    li      r28, 128
    b       .L_15DE4
.L_15DDC:
    li      r29, 128
    li      r28, 64
.L_15DE4:
    lhz     r3, 0x1A5C(r14)
    cmpwi   r3, 0
    beq     .L_15E30
    li      r3, 0
    mtcrf   0xff, r27
    bge     .L_15E30
    beq     cr4, .L_15E04
    bns     cr4, .L_15E30
.L_15E04:
    cmplwi  r31, 0
    beq     .L_15E34
    lhz     r3, 0x1A5A(r14)
    cmplwi  r3, 0
    beq     .L_15E34
    addi    r3, r3, -1
    cmplwi  r3, 0
    bne     .L_15E30
    li      r2, 6
    stb     r2, 0x1BA(r14)
    sth     r3, 0x1A5A(r14)
.L_15E30:
    sth     r3, 0x1A5A(r14)
.L_15E34:
    mtcrf   0xff, r27
    bge     .L_15E78
    bge     cr6, .L_15E78
    cmplwi  r31, 0
    beq     .L_15E78
    btst    r27, 12                         # nagerare
    bne     .L_15E6C
    lhz     r3, 0x1A30(r14)
    lhz     r4, 0x5E(r14)
    subf    r3, r4, r3
    lhz     r4, 0xAE(r14)
    mulli   r4, r4, 2
    cmpw    r4, r3
    bgt     .L_15E78
.L_15E6C:
    lis     r26, 0x1B00
    stw     r26, 0x48(r14)
    b       control_see_inputs
.L_15E78:
    li      r3, 0
    bl      control_join_buttons
    li      r3, 0
    stw     r3, 0x5DCC(r14)
    btst    r21, 26                         # lost
    bne     control_player_done
    lbz     r3, 0x4C(r14)
    cmpwi   r3, 47                          # NAGE_READY
    bne     .L_15EBC
    lwz     r3, 0x2338(r14)
    cmpwi   r3, 0
    bne     .L_15EBC
    lbz     r3, 0x231A(r14)
    addi    r3, r3, -8
    andi.   r3, r3, 0x3F
    stb     r3, 0x231B(r14)
    b       control_reset_looks
.L_15EBC:
    rlwinm  r21, r21, 0, ~0x10              # rise_cancel
    stw     r21, 0(r14)
    lbz     r3, 0x4C(r14)
    lwz     r4, 0x2338(r14)
    cmpwi   r3, 11                          # RISE
    cmpwi   cr1, r4, 0
    bne     .L_15FF8
    bne     cr1, .L_15FF8
    lwz     r3, 0x19E0(r14)
    btst    r3, 16                          # rise
    bne     .L_15FD8
    lbz     r3, 0xBA(r14)
    cmpwi   r3, 3
    cmpwi   cr1, r3, 5
    bgt     .L_15FF8
    bgt     cr1, control_player_done
    or.     r10, r31, r31
    beq     .L_15F08
    li      r10, 1
.L_15F08:
    addis   r7, r10, 0xB00
    mtcrf   0xff, r31
    bns     cr7, .L_15F24
    btst    r27, 8                          # back
    bne     .L_15F24
    ori     r7, r7, 0x2
    b       .L_15FD0
.L_15F24:
    lwz     r3, 0x4C(r14)
    rlwinm. r0, r3, 0, 0xFFFFFE
    beq     .L_15F3C
    andi.   r9, r31, 0xF0
    beq     .L_15FD0
    b       .L_15F44
.L_15F3C:
    andi.   r9, r30, 0xF0
    beq     .L_15FD0
.L_15F44:
    srwi    r9, r9, 3
    getw    r3, camera_ptr
    lha     r3, 0xC(r3)
    lha     r4, 0x1AE(r14)
    neg     r3, r3
    subf    r3, r4, r3
    addr    r8, stick_angles
    lhax    r9, r8, r9
    add     r3, r3, r9
    addi    r3, r3, 0x2000
    andi.   r3, r3, 0xFFFF
    srwi    r3, r3, 14
    slwi    r3, r3, 2
    addr    r4, stick_to_command
    lwz     r5, 0x6C(r14)
    btst    r5, 8                           # back
    beq     .L_15F9C
    addr    r4, stick_to_command_back
.L_15F9C:
    lwzx    r3, r3, r4
    mtctr   r3
    bctr
.L_15FA8:
    ori     r7, r7, 0x20
    ori     r7, r7, 0x10
    b       .L_15FD0
.L_15FB4:
    ori     r7, r7, 0x40
    ori     r7, r7, 0x10
    b       .L_15FD0
.L_15FC0:
    ori     r7, r7, 0x8
    b       .L_15FD0
.L_15FC8:
    ori     r7, r7, 0x4
    b       .L_15FD0
.L_15FD0:
    stw     r7, 0x48(r14)
    b       control_see_inputs
.L_15FD8:
    lhz     r3, 0x5E(r14)
    lhz     r4, 0x1A54(r14)
    cmpw    r3, r4
    blt     .L_15FF8
    andi.   r0, r30, 0x3
    beq     .L_15FF8
    ori     r21, r21, 0x10                  # rise_cancel
    stw     r21, 0(r14)
.L_15FF8:
    lbz     r3, 0x4C(r14)
    cmpwi   r3, 40                          # POWER_SAVING
    beq     control_script_goes_on
    btst    r31, 2
    beq     .L_160B4
    andi.   r0, r31, 0xB
    bne     control_script_goes_on_marked
    rlwinm  r22, r22, 0, 0x7FFFFFFF
    lbz     r3, 0x231A(r14)
    stb     r3, 0x231B(r14)
    lwz     r3, 0x2338(r14)
    cmpwi   r3, 0
    beq     .L_1603C
    lhz     r3, 0x2348(r14)
    cmpwi   r3, 0
    bne     .L_16054
    b       .L_1604C
.L_1603C:
    btst    r22, 30
    bne     .L_16054
    btst    r27, 27                         # air
    bne     .L_16054
.L_1604C:
    li      r19, 4
    bl      run_commands
.L_16054:
    lhz     r3, 0x5C(r14)
    cmpwi   r3, 0
    beq     .L_16090
    lhz     r3, 0x5E(r14)
    lbz     r4, 0x1A7F(r14)
    cmpw    r3, r4
    blt     .L_16090
    lbz     r4, 0x1A7D(r14)
    cmpw    r3, r4
    bgt     .L_16090
    cmpwi   r20, 0
    beq     .L_16090
    li      r19, 128
    bl      run_commands
    b       control_player_done
.L_16090:
    lbz     r3, 0x2366(r14)
    stb     r3, 0x231C(r14)
    stb     r3, 0x231D(r14)
    li      r3, 0
    stw     r3, 0x2338(r14)
    sth     r3, 0x2348(r14)
    sth     r3, 0x5E0A(r14)
    bl      control_player_step
    b       control_player_done
.L_160B4:
    bl      control_player_step
    b       control_script_goes_on

# Decides from stick and buttons what the fighter does next and writes the request to 0x48. Guard
# comes first. Then the frames of the history nobody has looked at yet (from 0x231B to 0x231A,
# eight or nine at most) go through the fighter's command script r20, each with the situation in
# the upper half of r19: on the ground, jumping, in a throw and so on. Up means a jump. If no
# command fits, the stick alone decides: walk, crouch or stand.
func    control_player_step
    li      r6, 0
    btst    r27, 18
    beq     .L_160D0
    ori     r6, r6, 0x1
    rlwimi  r6, r27, 5, 0x2
.L_160D0:
    stw     r6, 0x5DCC(r14)
    mtcrf   0xff, r27
    blt     cr7, .L_16280
    bso     cr3, .L_16280
    bgt     cr7, .L_16280
    lwz     r0, 0x70(r14)
    btst    r0, 21                          # guard_ok
    beq     .L_16104
    btst    r27, 27
    bne     .L_16104
    lwz     r0, 0x6C(r15)
    btst    r0, 23                          # attack
    bne     .L_1610C
.L_16104:
    btst    r22, 30
    bne     .L_16280
.L_1610C:
    btst    r30, 2
    beq     .L_161C4
    andi.   r0, r30, 0xB
    bne     .L_16120
    rlwinm  r22, r22, 0, 0x7FFFFFFF
.L_16120:
    btst    r22, 31
    bne     .L_16280
    lbz     r16, 0x231A(r14)
    addi    r8, r16, -1
    rlwinm  r8, r8, 5, 0x7E0
    add     r8, r8, r14
    lbz     r3, 0x1B1A(r8)
    btst    r3, 2
    beq     .L_16148
    stb     r16, 0x231B(r14)
.L_16148:
    lwz     r0, 0x70(r14)
    btst    r0, 21                          # guard_ok
    bne     .L_1617C
    btst    r27, 19
    beq     .L_1617C
    enter
    bl      control_note_stick
    leave
    b       control_player_done
.L_1617C:
    btst    r30, 4
    bne     .L_161B0
    lis     r7, 0x800
    and.    r0, r30, r29
    beq     .L_16194
    lis     r7, 0x3000
.L_16194:
    and.    r0, r30, r28
    beq     .L_161A0
    lis     r7, 0x3100
.L_161A0:
    stw     r7, 0x48(r14)
    li      r6, 1
    stw     r6, 0x5DCC(r14)
    b       .L_16318
.L_161B0:
    lis     r7, 0x900
    stw     r7, 0x48(r14)
    li      r6, 3
    stw     r6, 0x5DCC(r14)
    b       .L_16318
.L_161C4:
    btst    r27, 19
    bne     .L_16280
    lbz     r16, 0x231A(r14)
    addi    r16, r16, -1
    andi.   r16, r16, 0x3F
    lbz     r8, 0x231E(r14)
    cmpw    r16, r8
    beq     .L_16280
    addi    r16, r16, -1
    andi.   r16, r16, 0x3F
    slwi    r10, r16, 5
    add     r10, r10, r14
    lbz     r9, 0x1B18(r10)
    btst    r9, 2
    beq     .L_16280
    li      r0, 9
    mtctr   r0
.L_16208:
    lbz     r9, 0x1B18(r10)
    andi.   r9, r9, 0xF
    cmpwi   r9, 4
    bne     .L_16280
    lbz     r9, 0x1B1A(r10)
    btst    r9, 2
    bne     .L_16244
    cmpw    r16, r8
    beq     .L_16280
    addi    r16, r16, -1
    andi.   r16, r16, 0x3F
    slwi    r10, r16, 2
    add     r10, r10, r14
    bdnz    .L_16208
    b       .L_16280
.L_16244:
    lbz     r3, 0x231A(r14)
    lbz     r16, 0x231B(r14)
    stb     r3, 0x231B(r14)
    li32    r19, 0xFFFF
    enter
    bl      run_commands_after_guard
    leave
    stb     r16, 0x231B(r14)
    lbz     r3, 0x231A(r14)
    stb     r3, 0x231E(r14)
.L_16280:
    blr
    # Goes on with the command under way (script, script_time); the first way in sets the top bit of
    # control_flag before.
entry   control_script_goes_on_marked
    oris    r22, r22, 0x8000
entry   control_script_goes_on
    lwz     r3, 0x2338(r14)
    cmpwi   r3, 0
    beq     .L_162EC
    lhz     r10, 0x2348(r14)
    cmpwi   r10, 0
    beq     .L_162EC
    cmpwi   r10, 0x7FFF
    beq     .L_162E4
    cmpwi   r10, 0x7FFE
    bne     .L_162C0
    lbz     r3, 0x6057(r14)
    cmpwi   r3, 0
    ble     .L_162DC
    b       control_player_done
.L_162C0:
    lhz     r3, 0x5E(r14)
    lhz     r4, 0x1A28(r14)
    addi    r3, r3, 1
    cmpw    r3, r4
    bgt     .L_162DC
    cmpw    r3, r10
    blt     .L_16980
.L_162DC:
    li      r0, 0
    sth     r0, 0x2348(r14)
.L_162E4:
    bl      run_new_command
    b       control_reset_looks
.L_162EC:
    li      r0, 0
    stb     r0, 0x2363(r14)
    btst    r22, 30
    beq     .L_1635C
    lwz     r3, 0x233C(r14)
    cmpwi   r3, 0
    bne     .L_16368
    cmpwi   r20, 0
    bne     .L_163A8
    btst    r22, 27
    bne     .L_16980
.L_16318:
    lbz     r9, 0x231A(r14)
    lbz     r16, 0x231B(r14)
    subf.   r8, r16, r9
    bge     .L_1632C
    addi    r8, r8, 64
.L_1632C:
    lwz     r4, 0x70(r14)
    li      r3, 8
    btst    r4, 13                          # z_move
    beq     .L_16340
    li      r3, 9
.L_16340:
    cmpw    r8, r3
    ble     .L_1634C
    mr      r8, r3
.L_1634C:
    subf    r16, r8, r9
    andi.   r16, r16, 0x3F
    stb     r16, 0x231B(r14)
    b       control_player_done
.L_1635C:
    mtcrf   0xff, r22
    blt     cr1, .L_163A8
    bne     .L_163A8
.L_16368:
    lbz     r9, 0x231A(r14)
    lbz     r16, 0x231C(r14)
    subf.   r8, r16, r9
    bge     .L_1637C
    addi    r8, r8, 64
.L_1637C:
    lwz     r4, 0x70(r14)
    li      r3, 8
    btst    r4, 13
    beq     .L_16390
    li      r3, 9
.L_16390:
    cmpw    r8, r3
    ble     .L_1639C
    mr      r8, r3
.L_1639C:
    subf    r16, r8, r9
    andi.   r16, r16, 0x3F
    stb     r16, 0x231B(r14)
.L_163A8:
    lbz     r16, 0x231A(r14)
    lbz     r3, 0x231B(r14)
    addi    r3, r3, 1
    andi.   r3, r3, 0x3F
    cmpw    r3, r16
    beq     .L_163EC
.L_163C0:
    lbz     r9, 0x231B(r14)
    slwi    r9, r9, 5
    add     r9, r9, r14
    lbz     r30, 0x1B18(r9)
    lbz     r31, 0x1B1A(r9)
    lbz     r18, 0x1B1B(r9)
    li      r3, 1
    bl      control_join_buttons
    lbz     r16, 0x231B(r14)
    addi    r16, r16, 1
    andi.   r16, r16, 0x3F
.L_163EC:
    stb     r16, 0x231B(r14)
    lbz     r3, 0x231A(r14)
    subf.   r8, r16, r3
    bge     .L_16400
    addi    r8, r8, 63
.L_16400:
    lwz     r4, 0x70(r14)
    li      r3, 7
    btst    r4, 13
    beq     .L_16414
    li      r3, 8
.L_16414:
    cmpw    r8, r3
    bgt     .L_16420
    rlwinm  r22, r22, 0, ~0x8000000
.L_16420:
    li      r19, 0
    rlwimi  r19, r31, 0, 0x1
    rlwimi  r19, r31, 0, 0x2
    rlwimi  r19, r31, 0, 0x8
    mtcrf   0xff, r27
    bgt     cr7, .L_16444
    bgt     cr6, .L_16444
    cmplwi  r19, 0
    beq     .L_1644C
.L_16444:
    rlwimi  r19, r31, 0, 0x4
    rlwimi  r19, r31, 22, 0x20
.L_1644C:
    lwz     r3, 0x1B1C(r9)
    lbz     r4, 0x4C(r14)
    cmpwi   r4, 40
    beq     .L_16460
    b       .L_16470
.L_16460:
    cmpwi   r3, 0
    beq     .L_167D0
    li      r19, 64
    b       .L_16728
.L_16470:
    lwz     r3, 0x70(r14)
    btst    r27, 27
    beq     .L_16484
    btst    r3, 12
    bne     .L_16634
.L_16484:
    mtcrf   0xff, r27
    blt     cr3, .L_16528
    bgt     cr6, .L_166AC
    btst    r22, 30
    bne     .L_166AC
    btst    r30, 5
    beq     .L_166AC
    andi.   r0, r30, 0x4
    bne     .L_166AC
    btst    r27, 2
    bne     .L_166AC
    li      r2, 0
    stw     r2, 0xEFC(r14)
    li      r2, 0
    stb     r2, 0xF28(r14)
    lis     r7, 0x700
    li      r3, 0
    li      r5, 0
    and.    r0, r30, r29
    beq     .L_164E4
    oris    r7, r7, 0x1
    oris    r5, r5, 0x8000
    ori     r3, r3, 0x200
    ori     r3, r3, 0x2000
.L_164E4:
    and.    r0, r30, r28
    beq     .L_164FC
    oris    r7, r7, 0x2
    oris    r5, r5, 0x4000
    ori     r3, r3, 0x400
    ori     r3, r3, 0x4000
.L_164FC:
    li      r24, 0
    lwz     r0, 0x1AA0(r14)
    btst    r0, 3
    beq     .L_1651C
    oris    r7, r7, 0x20
    oris    r5, r5, 0x400
    oris    r24, r24, 0x20
    ori     r3, r3, 0x800
.L_1651C:
    stw     r3, 0xEFC(r14)
    mr      r25, r7
    b       .L_165AC
.L_16528:
    li      r7, 0
    lwz     r3, 0x2338(r14)
    cmpwi   r3, 0
    beq     .L_16540
    bl      run_command_script
    b       .L_167D0
.L_16540:
    btst    r22, 30
    bne     .L_16980
    lwz     r25, 0x84(r14)
    lwz     r24, 0x2320(r14)
    lbz     r3, 0xBA(r14)
    cmpwi   r3, 1
    beq     .L_165EC
    btst    r24, 6
    bne     .L_16694
    lhz     r3, 0x5E(r14)
    addi    r3, r3, 1
    lhz     r4, 0x1A32(r14)
    cmpw    r3, r4
    blt     .L_1657C
    ori     r24, r24, 0x80
.L_1657C:
    btst    r30, 5
    bne     .L_165AC
    btst    r25, 29
    bne     .L_165AC
    lis     r7, 0x704
    lis     r5, 0x2000
    btst    r25, 26
    beq     .L_165A4
    lis     r7, 0x724
    lis     r5, 0x2400
.L_165A4:
    mr      r25, r5
    ori     r24, r24, 0x80
.L_165AC:
    andi.   r0, r24, 0x7
    bne     .L_165B8
    rlwimi  r24, r19, 0, 0xF
.L_165B8:
    andi.   r19, r24, 0xF
    beq     .L_16694
    btst    r24, 7
    beq     .L_16694
    btst    r25, 29
    bne     .L_165D8
    addis   r19, r19, 0x1
    b       .L_165DC
.L_165D8:
    addis   r19, r19, 0x2
.L_165DC:
    ori     r24, r24, 0x40
    stw     r24, 0x2320(r14)
    bl      run_commands
    b       control_reset_looks
.L_165EC:
    enter
    bl      control_note_stick
    leave
    andi.   r0, r19, 0xF
    beq     .L_16694
    btst    r27, 27
    beq     .L_16694
    btst    r25, 29
    bne     .L_16628
    addis   r19, r19, 0x3
    b       .L_1662C
.L_16628:
    addis   r19, r19, 0x4
.L_1662C:
    bl      run_commands
    b       control_reset_looks
.L_16634:
    lwz     r3, 0x1AA4(r14)
    btst    r3, 12
    bne     .L_16660
    li      r3, 0
    and.    r0, r30, r29
    beq     .L_16650
    ori     r3, r3, 0x2000
.L_16650:
    and.    r0, r30, r28
    beq     .L_1665C
    ori     r3, r3, 0x4000
.L_1665C:
    stw     r3, 0xEFC(r14)
.L_16660:
    enter
    bl      control_note_stick
    leave
    addis   r19, r19, 0x3
    bl      run_commands
    lwz     r3, 0x48(r14)
    cmpwi   r3, 0
    bne     .L_1696C
    b       .L_167D0
.L_16694:
    cmpwi   r7, 0
    stw     r24, 0x2320(r14)
    beq     .L_167D0
    stw     r7, 0x48(r14)
    stw     r5, 0x80(r14)
    b       control_reset_looks
.L_166AC:
    cmpwi   r19, 0
    beq     .L_16730
    lwz     r3, 0(r14)
    btst    r3, 22
    beq     .L_166C8
    addis   r19, r19, 0x9
    b       .L_16718
.L_166C8:
    btst    r27, 2
    beq     .L_166D8
    addi    r19, r19, 256
    b       .L_16718
.L_166D8:
    btst    r21, 27
    beq     .L_16718
    lwz     r3, 0x70(r14)
    lbz     r0, 0x6057(r14)
    cmpwi   r0, 0
    bgt     .L_16700
    btst    r3, 19
    beq     .L_16700
    addis   r19, r19, 0x6
    b       .L_16718
.L_16700:
    btst    r3, 18
    beq     .L_16710
    addis   r19, r19, 0x7
    b       .L_16718
.L_16710:
    addis   r19, r19, 0x5
    b       .L_16718
.L_16718:
    bl      run_commands
    btst    r17, 31
    bne     .L_16730
    b       control_player_done
.L_16728:
    bl      run_command_script
    b       control_reset_looks
.L_16730:
    li      r19, 0
    lwz     r3, 0x70(r14)
    lbz     r0, 0x6057(r14)
    cmpwi   r0, 0
    bgt     .L_16754
    btst    r3, 19
    beq     .L_16754
    addis   r19, r19, 0x6
    b       .L_167C8
.L_16754:
    btst    r3, 18
    beq     .L_16764
    addis   r19, r19, 0x7
    b       .L_167C8
.L_16764:
    lbz     r3, 0x4C(r14)
    cmpwi   r3, 29
    bne     .L_16798
    lwz     r3, 0x4C(r14)
    btst    r3, 22
    beq     .L_16798
    lhz     r3, 0xAC(r14)
    cmpwi   r3, 1
    bne     .L_16798
    andi.   r0, r30, 0xF0
    beq     .L_167D0
    addis   r19, r19, 0xA
    b       .L_167CC
.L_16798:
    andi.   r0, r30, 0xF0
    beq     .L_167D0
    or      r0, r31, r18
    andi.   r0, r0, 0xF0
    beq     .L_167D0
    btst    r27, 2
    beq     .L_167BC
    addi    r19, r19, 256
    b       .L_167C8
.L_167BC:
    mtcrf   0xff, r22
    bgt     .L_167D0
    blt     cr1, .L_167D0
.L_167C8:
    addi    r19, r19, 0
.L_167CC:
    bl      run_commands_of_stick
.L_167D0:
    lbz     r3, 0x231B(r14)
    lbz     r4, 0x231A(r14)
    cmpw    r3, r4
    bne-    .L_163C0
    lbz     r3, 0x2363(r14)
    cmpwi   r3, 0
    beq     .L_167F4
    lbz     r3, 0x2367(r14)
    stb     r3, 0x231B(r14)
.L_167F4:
    btst    r22, 30
    bne     .L_16980
    btst    r27, 19
    bne     .L_16980
    li      r0, 240
    and.    r0, r0, r30
    beq     .L_16810
.L_16810:
    lbz     r10, 0x4C(r14)
    lbz     r3, 0x4D(r14)
    andi.   r3, r3, 0xF
    lwz     r4, 0x4C(r14)
    btst    r27, 2
    bne     .L_16830
    btst    r30, 4
    bne     .L_168DC
.L_16830:
    and.    r0, r30, r29
    beq     .L_16860
    cmpwi   r10, 3
    beq     .L_16980
    cmpwi   r10, 50
    bne     .L_16858
    btst    r4, 20
    beq     .L_16858
    cmpwi   r3, 1
    beq     .L_16980
.L_16858:
    lis     r7, 0x3281
    b       .L_1695C
.L_16860:
    and.    r0, r30, r28
    beq     .L_168B0
    cmpwi   r10, 50
    bne     .L_16880
    btst    r4, 20
    beq     .L_16880
    cmpwi   r3, 3
    beq     .L_16980
.L_16880:
    btst    r23, 31
    beq     .L_168A0
.L_16888:
    lwz     r3, 0x8C(r14)
    lhz     r7, 0x46(r3)
    btst    r27, 2
    beq     .L_1695C
    lhz     r7, 0xF0(r3)
    b       .L_1695C
.L_168A0:
    cmpwi   r10, 4
    beq     .L_16980
    lis     r7, 0x3283
    b       .L_1695C
.L_168B0:
    lis     r7, 0x100
    cmpwi   r10, 50
    bne     .L_1695C
    btst    r4, 20
    bne     .L_1695C
    btst    r4, 21
    bne     .L_168D4
    btst    r4, 22
    beq     .L_1695C
.L_168D4:
    rlwinm  r7, r4, 0, ~0x800000
    b       .L_1695C
.L_168DC:
    and.    r0, r30, r29
    beq     .L_1690C
    cmpwi   r10, 18
    beq     .L_16980
    cmpwi   r10, 50
    bne     .L_16904
    btst    r4, 20
    beq     .L_16904
    cmpwi   r3, 1
    beq     .L_16980
.L_16904:
    lis     r7, 0x500
    b       .L_1695C
.L_1690C:
    and.    r0, r30, r28
    beq     .L_16948
    cmpwi   r10, 19
    beq     .L_16980
    cmpwi   r10, 50
    bne     .L_16934
    btst    r4, 20
    beq     .L_16934
    cmpwi   r3, 3
    beq     .L_16980
.L_16934:
    btst    r23, 31
    bne     .L_16944
    lis     r7, 0x600
    b       .L_1695C
.L_16944:
    b       .L_16888
.L_16948:
    cmpwi   r10, 50
    bne     .L_16958
    btst    r4, 20
    bne     .L_16980
.L_16958:
    lis     r7, 0x200
.L_1695C:
    stw     r7, 0x48(r14)
    b       control_player_done
    # All inputs count as seen: input_no goes to input_seen.
entry   control_see_inputs
    lbz     r3, 0x231A(r14)
    stb     r3, 0x231B(r14)
    # The commands look back no further than that: input_seen goes to look_buttons, look_stick and
    # look_guard.
entry   control_reset_looks
.L_1696C:
    lbz     r3, 0x231B(r14)
    stb     r3, 0x231C(r14)
entry   control_reset_look_stick
    lbz     r3, 0x231B(r14)
    stb     r3, 0x231D(r14)
    stb     r3, 0x231E(r14)
    # Keeps control_flag and returns.
entry   control_player_done
.L_16980:
    stw     r22, 0x2324(r14)
    lwz     r1, 0x44(r12)
    popm    16
    return

# Writes into 0xEFC what the stick does, where the scripts of the moves look for it: FRONT, BACK,
# UP and DOWN, and ATTACK for a new punch. IREF and IREB go out when the stick is let go. Forward
# and back change places if bit 31 of 0x74 is set.
func    control_note_stick
    push    r3, r4, r5, r6
    push    r28, r29
    btst    r23, 31
    beq     .L_169D4
    mr      r0, r29
    mr      r29, r28
    mr      r28, r0
.L_169D4:
    lwz     r3, 0xEFC(r14)
    btst    r3, 13                          # IREF
    beq     .L_169EC
    and.    r0, r30, r29
    bne     .L_169EC
    rlwinm  r3, r3, 0, ~0x2000              # IREF
.L_169EC:
    btst    r3, 14                          # IREB
    beq     .L_16A00
    and.    r0, r30, r28
    bne     .L_16A00
    rlwinm  r3, r3, 0, ~0x4000              # IREB
.L_16A00:
    btst    r31, 0
    beq     .L_16A0C
    ori     r3, r3, 0x1000                  # ATTACK
.L_16A0C:
    li      r0, -16
    and     r3, r3, r0
    lwz     r4, 0x74(r14)
    and.    r0, r30, r29
    beq     .L_16A24
    ori     r3, r3, 0x1                     # FRONT
.L_16A24:
    and.    r0, r30, r28
    beq     .L_16A30
    ori     r3, r3, 0x2                     # BACK
.L_16A30:
    btst    r30, 5
    beq     .L_16A3C
    ori     r3, r3, 0x4                     # UP
.L_16A3C:
    btst    r30, 4
    beq     .L_16A48
    ori     r3, r3, 0x8                     # DOWN
.L_16A48:
    stw     r3, 0xEFC(r14)
    pop     r28, r29
    pop     r3, r4, r5, r6
    blr

# Makes buttons that are pressed one frame apart count as pressed together. New ones (the low four
# bits of r31) are held back for a frame, at 0x2364 of the record with r3 added, and come out with
# those of the next frame; all four at once pass directly. Guard, if it is already let go when
# punch comes, is dropped. Of kick and guard, if only kick is still held, bit 15 of r31 is set.
# 0x2366, again with r3 added, and 0x2368 keep the byte 0x231B of that moment.
func    control_join_buttons
    add     r3, r3, r14
    li      r4, 15
    and     r7, r31, r4
    lbz     r5, 0x2362(r3)
    cmplwi  r5, 0
    bne     .L_16AB8
    cmplwi  r7, 0
    beq     .L_16AA8
    cmplw   r7, r4
    beq     .L_16AA8
    li      r0, 1
    stb     r0, 0x2362(r3)
    stb     r7, 0x2364(r3)
    andc    r31, r31, r4
.L_16AA8:
    lbz     r0, 0x231B(r14)
    stb     r0, 0x2366(r3)
    stb     r0, 0x2368(r14)
    b       .L_16B38
.L_16AB8:
    lbz     r6, 0x2364(r3)
    btst    r22, 30
    bne     .L_16AEC
    cmplwi  r6, 4
    bne     .L_16AEC
    btst    r30, 2
    bne     .L_16AEC
    cmplwi  r7, 1
    bne     .L_16AEC
    lbz     r0, 0x231B(r14)
    stb     r0, 0x2366(r3)
    stb     r0, 0x2368(r14)
    b       .L_16B2C
.L_16AEC:
    cmplwi  r6, 6
    bne     .L_16B04
    and     r0, r30, r4
    cmplwi  r0, 2
    bne     .L_16B04
    ori     r31, r31, 0x8000
.L_16B04:
    or      r7, r7, r6
    cmplw   r7, r4
    beq     .L_16B2C
    addi    r5, r5, -1
    cmplwi  r5, 0
    beq     .L_16B2C
    stb     r5, 0x2362(r3)
    stb     r7, 0x2364(r3)
    andc    r31, r31, r4
    b       .L_16B38
.L_16B2C:
    li      r0, 0
    stb     r0, 0x2362(r3)
    or      r31, r31, r7
.L_16B38:
    blr

# Runs the command script r20 after a guard that was only tapped. The search may go back to the
# frame 0x231E of the history; a new punch, kick or escape in an earlier frame ends it, guard
# doesn't show (the masks 0x236A and 0x236B).
func    run_commands_after_guard
    lbz     r3, 0x231E(r14)
    stb     r3, 0x2369(r14)
    li      r2, 240
    stb     r2, 0x236A(r14)
    li      r2, 251
    stb     r2, 0x236B(r14)
    b       run_command_script_body

# Runs the command script r20 for the stick alone. The search may go back to the frame 0x231D of
# the history; a new punch, kick or escape in an earlier frame ends it.
func    run_commands_of_stick
    lbz     r3, 0x231D(r14)
    stb     r3, 0x2369(r14)
    li      r3, 244
    stb     r3, 0x236A(r14)
    li      r3, 255
    stb     r3, 0x236B(r14)
    b       run_command_script_body

# Runs a short command script of its own, fixed_command. Nothing calls it.
func    run_fixed_command
    enter
    stw     r20, 4(r1)
    addr    r20, fixed_command
    bl      run_command_script
    lwz     r20, 4(r1)
    return

# Runs the commands for a button: first the script at 0x233C, if a move has set one, then the
# fighter's own, r20, if it isn't 0. A new punch, kick or escape in an earlier frame ends the
# search (the masks 0x236A and 0x236B).
func    run_commands
    li      r3, 244
    stb     r3, 0x236A(r14)
    li      r3, 255
    stb     r3, 0x236B(r14)
    lwz     r3, 0x233C(r14)
    cmpwi   r3, 0
    beq     run_new_command
    enter
    stw     r20, 4(r1)
    mr      r20, r3
    bl      run_command_script
    lwz     r20, 4(r1)
    leave
    cmpwi   r20, 0
    beqlr

# Forgets the place where a command was under way (0x2338) and runs the script r20:
# run_command_script follows.
func    run_new_command
    li      r3, 0
    stw     r3, 0x2338(r14)

# Runs a fighter's command script (src/data/commands.s) on the last 64 frames of stick and
# buttons: the first command that fits becomes the request for a move or an action.
func    run_command_script
    lbz     r3, 0x231C(r14)
    stb     r3, 0x2369(r14)
    # Saves script pointer, sets up slot index and button masks.
entry   run_command_script_body
    stw     r20, 0x4C(r12)
    stw     r19, 0x54(r12)
    enter
    addi    r1, r1, -32
    mflr    r3
    stw     r3, 0(r1)
    stw     r30, 4(r1)
    stw     r31, 8(r1)
    stw     r10, 0xC(r1)
    stw     r16, 0x10(r1)
    stw     r20, 0x14(r1)
    stw     r19, 0x18(r1)
    stw     r1, 0x48(r12)
    lbz     r16, 0x231B(r14)
    addi    r16, r16, -1
    andi.   r16, r16, 0x3F
    andi.   r30, r30, 0xF0
    andi.   r31, r31, 0xF0
    lbz     r9, 0x2368(r14)
    subf    r9, r9, r16
    andi.   r9, r9, 0x3F
    mr      r10, r30
.L_16C60:
    li      r7, 0
    li      r8, 0
.L_16C68:
    lbz     r3, 0(r20)
    putb    r3, last_script_command
    stw     r20, 0x50(r12)
    li      r0, 113
    cmpw    r3, r0
    bge     .L_17B34
    stw     r3, 0x58(r12)
    slwi    r3, r3, 2
    addis   r3, r3, script_commands@ha
    addi    r3, r3, script_commands@l
    lwz     r3, 0(r3)
    mtctr   r3
    bctr
.L_16CA0:
    lwz     r3, 4(r20)
    stw     r3, 0x2338(r14)
    li      r17, -1
    b       .L_17B38
.L_16CB0:
    lwz     r7, 4(r20)
    stw     r7, 0x48(r14)
.L_16CB8:
    li      r3, 0
    stw     r3, 0x2348(r14)
    b       control_reset_looks
.L_16CC4:
    lwz     r7, 4(r20)
    stw     r7, 0x48(r14)
    b       control_reset_look_stick
.L_16CD0:
    lhz     r5, 2(r20)
    andi.   r6, r5, 0xFF
    btst    r5, 8
    beq     .L_16CE4
    or      r6, r6, r29
.L_16CE4:
    btst    r5, 9
    beq     .L_16CF0
    or      r6, r6, r28
.L_16CF0:
    cmpw    r30, r6
    bne     .L_16D04
    mr      r10, r30
    addi    r20, r20, 4
    b       .L_16C60
.L_16D04:
    cmpw    r30, r10
    beq     .L_17A68
    b       .L_17A0C
.L_16D10:
    lhz     r5, 2(r20)
    andi.   r8, r5, 0xFF
    btst    r5, 8
    beq     .L_16D24
    or      r8, r8, r29
.L_16D24:
    btst    r5, 9
    beq     .L_16D30
    or      r8, r8, r28
.L_16D30:
    lbz     r7, 1(r20)
    cmpw    r30, r10
    addi    r20, r20, 4
    beq-    .L_16C68
    andc.   r0, r30, r8
    bne     .L_17AF4
    b       .L_16C68
.L_16D4C:
    lbz     r5, 1(r20)
    cmpwi   r5, 23
    mr      r6, r29
    beq     .L_16D70
    cmpwi   r5, 22
    mr      r6, r28
    beq     .L_16D70
    lis     r2, 0x8000
    srw     r6, r2, r5
.L_16D70:
    and.    r0, r30, r6
    beq     .L_16D84
    mr      r10, r30
    addi    r20, r20, 4
    b       .L_16C60
.L_16D84:
    cmpw    r30, r10
    beq     .L_17A68
    b       .L_17A0C
.L_16D90:
    lbz     r5, 1(r20)
    cmpwi   r5, 23
    mr      r6, r29
    beq     .L_16DB4
    cmpwi   r5, 22
    mr      r6, r28
    beq     .L_16DB4
    lis     r2, 0x8000
    srw     r6, r2, r5
.L_16DB4:
    and.    r0, r30, r6
    bne     .L_16DC8
    mr      r10, r30
    addi    r20, r20, 4
    b       .L_16C60
.L_16DC8:
    cmpw    r30, r10
    beq     .L_17A68
    b       .L_17A0C
.L_16DD4:
    cmpwi   r31, 0
    beq     .L_17A68
    lhz     r5, 2(r20)
    andi.   r6, r5, 0xFF
    btst    r5, 8
    beq     .L_16DF0
    or      r6, r6, r29
.L_16DF0:
    btst    r5, 9
    beq     .L_16DFC
    or      r6, r6, r28
.L_16DFC:
    cmpw    r31, r6
    bne     .L_17AF4
    cmpw    r30, r6
    bne     .L_17AF4
    mr      r10, r30
    addi    r20, r20, 4
    b       .L_16C60
.L_16E18:
    lbz     r5, 1(r20)
    cmpwi   r5, 23
    mr      r6, r29
    beq     .L_16E3C
    cmpwi   r5, 22
    mr      r6, r28
    beq     .L_16E3C
    lis     r2, 0x8000
    srw     r6, r2, r5
.L_16E3C:
    and.    r0, r31, r6
    beq     .L_16E50
    mr      r10, r30
    addi    r20, r20, 4
    b       .L_16C60
.L_16E50:
    b       .L_17A68
.L_16E54:
    lbz     r9, 1(r20)
    addi    r20, r20, 4
    b       .L_16C68
.L_16E60:
    addi    r1, r1, -32
    stw     r30, 4(r1)
    stw     r31, 0(r1)
    stw     r10, 8(r1)
    stw     r16, 0xC(r1)
    stw     r8, 0x10(r1)
    stw     r7, 0x14(r1)
    lwz     r0, 4(r20)
    stw     r0, 0x18(r1)
    stw     r9, 0x1C(r1)
    addi    r20, r20, 8
    b       .L_16C68
.L_16E90:
    stw     r30, 4(r1)
    stw     r31, 0(r1)
    stw     r10, 8(r1)
    stw     r16, 0xC(r1)
    stw     r8, 0x10(r1)
    stw     r7, 0x14(r1)
    stw     r9, 0x1C(r1)
    addi    r20, r20, 4
    b       .L_16C68
.L_16EB4:
    addi    r1, r1, -32
    lwz     r0, 4(r20)
    stw     r0, 0x18(r1)
    li      r2, 1
    sth     r2, 0x1C(r1)
    addi    r20, r20, 8
    b       .L_16C68
.L_16ED0:
    lwz     r0, 4(r20)
    stw     r0, 0x2338(r14)
    addi    r20, r20, 8
    b       .L_16C68
.L_16EE0:
    lhz     r2, 4(r20)
    lhzx    r5, r14, r2
    lha     r3, 6(r20)
    add     r5, r5, r3
    lhz     r3, 0x5E(r14)
    addi    r6, r3, 1
    cmpw    r6, r5
    addi    r20, r20, 8
    bge     .L_16F10
    sth     r5, 0x2348(r14)
    stw     r20, 0x2338(r14)
    b       control_reset_looks
.L_16F10:
    li      r3, 0
    stw     r3, 0x2338(r14)
    b       .L_16C68
.L_16F1C:
    lhz     r2, 4(r20)
    lhzx    r5, r14, r2
    lha     r3, 6(r20)
    add     r5, r5, r3
    lhz     r3, 0x5E(r14)
    addi    r6, r3, 1
    lwz     r4, 8(r20)
    cmpw    r6, r5
    addi    r20, r20, 12
    beq-    .L_16C68
    bgt     .L_16F54
    sth     r5, 0x2348(r14)
    stw     r20, 0x2338(r14)
    b       control_reset_looks
.L_16F54:
    mr      r20, r4
    b       .L_16C68
.L_16F5C:
    stw     r20, 0x2338(r14)
    li      r3, 0x7FFF
    sth     r3, 0x2348(r14)
    addi    r20, r20, 4
    b       .L_16C68
.L_16F70:
    li      r3, 0
    sth     r3, 0x2348(r14)
    stw     r3, 0x2338(r14)
    addi    r20, r20, 4
    b       .L_16C68
.L_16F84:
    li      r3, 0
    stw     r3, 0x233C(r14)
    addi    r20, r20, 4
    b       .L_16C68
.L_16F94:
    lwz     r20, 4(r20)
    b       .L_16C68
.L_16F9C:
    lwz     r3, 4(r20)
    cmpw    r19, r3
    bne     .L_17AF4
    lbz     r3, 0x236C(r14)
    cmpwi   r3, 0
    bne     .L_17AF4
    addi    r20, r20, 8
    b       .L_16C68
.L_16FBC:
    lwz     r3, 4(r20)
    cmpw    r19, r3
    beq     .L_16FDC
    lbz     r3, 0x236C(r14)
    cmpwi   r3, 0
    bne     .L_17AF4
    addi    r20, r20, 12
    b       .L_16C68
.L_16FDC:
    lwz     r20, 8(r20)
    b       .L_16C68
.L_16FE4:
    lwz     r3, 4(r20)
    cmpw    r19, r3
    blt     .L_17AF4
    lbz     r3, 0x236C(r14)
    cmpwi   r3, 0
    bne     .L_17AF4
    addi    r20, r20, 8
    b       .L_16C68
.L_17004:
    lwz     r3, 4(r20)
    cmpw    r19, r3
    bgt     .L_17AF4
    lbz     r3, 0x236C(r14)
    cmpwi   r3, 0
    bne     .L_17AF4
    addi    r20, r20, 8
    b       .L_16C68
.L_17024:
    lhz     r3, 2(r20)
    lwzx    r19, r14, r3
    addi    r20, r20, 4
    b       .L_16C68
.L_17034:
    lhz     r3, 2(r20)
    lhzx    r19, r14, r3
    addi    r20, r20, 4
    b       .L_16C68
.L_17044:
    lhz     r3, 2(r20)
    lbzx    r19, r14, r3
    addi    r20, r20, 4
    b       .L_16C68
.L_17054:
    lhz     r3, 2(r20)
    stwx    r19, r14, r3
    addi    r20, r20, 4
    b       .L_16C68
.L_17064:
    lhz     r3, 2(r20)
    sthx    r19, r14, r3
    addi    r20, r20, 4
    b       .L_16C68
.L_17074:
    lhz     r3, 2(r20)
    stbx    r19, r14, r3
    addi    r20, r20, 4
    b       .L_16C68
.L_17084:
    lha     r19, 2(r20)
    addi    r20, r20, 4
    b       .L_16C68
.L_17090:
    lha     r3, 2(r20)
    add     r19, r19, r3
    addi    r20, r20, 4
    b       .L_16C68
.L_170A0:
    slwi    r6, r16, 5
    add     r6, r6, r14
    lbz     r5, 0x1B19(r6)
    and.    r0, r5, r29
    bne     .L_170C4
    and.    r0, r5, r28
    bne     .L_170CC
    lwz     r20, 0xC(r20)
    b       .L_16C68
.L_170C4:
    lwz     r20, 4(r20)
    b       .L_16C68
.L_170CC:
    lwz     r20, 8(r20)
    b       .L_16C68
.L_170D4:
    lbz     r6, 0x231C(r14)
    lbz     r3, 1(r20)
    cmpwi   r3, 0
    beq     .L_170E8
    lbz     r6, 0x231D(r14)
.L_170E8:
    stb     r6, 0x2369(r14)
    addi    r20, r20, 4
    b       .L_16C68
.L_170F4:
    lhz     r3, 4(r20)
    cmpwi   r3, 0
    lhz     r4, 6(r20)
    lwz     r5, 8(r20)
    beq     .L_1711C
    sth     r3, 0x2350(r14)
    sth     r4, 0x234E(r14)
    stw     r5, 0x2344(r14)
    addi    r20, r20, 12
    b       .L_16C68
.L_1711C:
    sth     r4, 0x234C(r14)
    stw     r5, 0x233C(r14)
    addi    r20, r20, 12
    b       .L_16C68
.L_1712C:
    lbz     r6, 1(r20)
    rlwnm.  r2, r21, r6, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17140:
    lbz     r6, 1(r20)
    rlwnm.  r2, r21, r6, 0x80000000
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17154:
    lbz     r6, 1(r20)
    rlwnm.  r2, r23, r6, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17168:
    lbz     r6, 1(r20)
    rlwnm.  r2, r23, r6, 0x80000000
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_1717C:
    lbz     r6, 1(r20)
    rlwnm.  r2, r27, r6, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17190:
    lbz     r6, 1(r20)
    rlwnm.  r2, r27, r6, 0x80000000
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_171A4:
    lbz     r6, 1(r20)
    lwz     r5, 0x6C(r15)
    rlwnm.  r2, r5, r6, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_171BC:
    lbz     r6, 1(r20)
    lwz     r5, 0x6C(r15)
    rlwnm.  r2, r5, r6, 0x80000000
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_171D4:
    lbz     r6, 1(r20)
    lwz     r5, 0xE4(r14)
    rlwnm.  r2, r5, r6, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_171EC:
    lwz     r5, 0x4C(r14)
    lbz     r6, 1(r20)
    rlwnm.  r2, r5, r6, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17204:
    lbz     r6, 1(r20)
    lwz     r5, 0x84(r14)
    rlwnm.  r2, r5, r6, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_1721C:
    lbz     r6, 1(r20)
    lwz     r5, 0x84(r14)
    rlwnm.  r2, r5, r6, 0x80000000
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17234:
    lhz     r3, 2(r20)
    lwz     r4, 0xE4(r14)
    andi.   r4, r4, 0xFF
    cmpw    r3, r4
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17250:
    lhz     r2, 6(r20)
    lhzx    r5, r14, r2
    lha     r3, 4(r20)
    add     r5, r5, r3
    lhz     r3, 0x5E(r14)
    addi    r6, r3, 1
    cmpw    r6, r5
    addi    r20, r20, 8
    bgt     .L_17AF4
    b       .L_16C68
.L_17278:
    lfs     f1, 0x90(r14)
    lfs     f2, 4(r20)
    fcmpu   cr0, f1, f2
    blt     .L_17AF4
    addi    r20, r20, 8
    b       .L_16C68
.L_17290:
    lfs     f1, 0x90(r14)
    lfs     f2, 4(r20)
    fcmpu   cr0, f1, f2
    bgt     .L_17AF4
    addi    r20, r20, 8
    b       .L_16C68
.L_172A8:
    lbz     r3, 1(r20)
    lis     r2, 0x8000
    srw     r2, r2, r3
    or      r22, r22, r2
    addi    r20, r20, 4
    b       .L_16C68
.L_172C0:
    btst    r27, 27
    beq     .L_17AF4
    lwz     r3, 4(r20)
    li      r4, 3
    bl      find_move_command
    lhz     r5, 8(r3)
    lhz     r3, 0xAC(r14)
    cmpw    r5, r3
    bgt     .L_17AF4
    lwz     r3, 4(r20)
    stw     r3, 0x48(r14)
    lwz     r3, 8(r20)
    stw     r3, 0x80(r14)
    b       .L_16CB8
.L_172F8:
    lbz     r3, 0x6057(r14)
    cmplwi  r3, 0
    bne     .L_17AF4
    btst    r27, 31
    bne     .L_17AF4
    btst    r23, 30
    bne     .L_17AF4
    lwz     r3, 0x6C(r15)
    lis     r4, 0x988A
    and.    r0, r3, r4
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_1732C:
    lbz     r6, 1(r20)
    lwz     r5, 0x124(r14)
    rlwnm.  r2, r5, r6, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17344:
    lbz     r6, 1(r20)
    lwz     r5, 0x124(r14)
    rlwnm.  r2, r5, r6, 0x80000000
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_1735C:
    lwz     r5, 0x124(r14)
    btst    r5, 29
    beq     .L_17370
    oris    r5, r5, 0x8000
    stw     r5, 0x124(r14)
.L_17370:
    addi    r20, r20, 4
    b       .L_16C68
.L_17378:
    li32    r7, 0x17004000
    lhz     r4, 0x1A44(r15)
    or      r7, r7, r4
    stw     r7, 0x48(r14)
    lhz     r4, 0x1A46(r15)
    sth     r4, 0x1A46(r14)
    b       .L_16CB8
.L_17398:
    lbz     r3, 1(r20)
    rlwnm.  r2, r19, r3, 0x80000000
    bne     .L_173AC
    addi    r20, r20, 8
    b       .L_16C68
.L_173AC:
    lwz     r20, 4(r20)
    b       .L_16C68
.L_173B4:
    lbz     r3, 1(r20)
    rlwnm.  r2, r19, r3, 0x80000000
    beq     .L_173C8
    addi    r20, r20, 8
    b       .L_16C68
.L_173C8:
    lwz     r20, 4(r20)
    b       .L_16C68
.L_173D0:
    lwz     r3, 4(r20)
    and.    r0, r19, r3
    bne     .L_173E4
    addi    r20, r20, 12
    b       .L_16C68
.L_173E4:
    lwz     r20, 8(r20)
    b       .L_16C68
.L_173EC:
    lwz     r3, 4(r20)
    and.    r0, r19, r3
    beq     .L_17400
    addi    r20, r20, 12
    b       .L_16C68
.L_17400:
    lwz     r20, 8(r20)
    b       .L_16C68
.L_17408:
    lbz     r3, 1(r20)
    lbz     r4, 0xB8(r15)
    cmplw   r3, r4
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17420:
    lbz     r3, 1(r20)
    lbz     r4, 0xB8(r15)
    cmplw   r3, r4
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17438:
    lhz     r4, 0xC(r14)
    subf    r4, r3, r4
    lhz     r3, 2(r20)
    cmpwi   r3, 368
    beq     .L_17460
    addi    r4, r4, -0x6000
    andi.   r4, r4, 0xFFFF
    cmpwi   cr1, r4, 0x4000
    bgt     cr1, .L_17AF4
    b       .L_17470
.L_17460:
    addi    r4, r4, 0x2000
    andi.   r4, r4, 0xFFFF
    cmpwi   cr1, r4, 0x4000
    bgt     cr1, .L_17AF4
.L_17470:
    addi    r20, r20, 8
    b       .L_16C68
.L_17478:
    lhz     r3, 2(r20)
    lfsx    f1, r3, r14
    lwz     r3, 4(r20)
    push    r3
    popf    f2
    fcmpu   cr0, f1, f2
    blt     .L_17AF4
    addi    r20, r20, 8
    b       .L_16C68
.L_174A4:
    lhz     r4, 0x1AE(r15)
    subf    r4, r3, r4
    lhz     r3, 2(r20)
    cmpwi   r3, 368
    beq     .L_174CC
    addi    r4, r4, -0x6000
    andi.   r4, r4, 0xFFFF
    cmpwi   cr1, r4, 0x4000
    bgt     cr1, .L_17AF4
    b       .L_174DC
.L_174CC:
    addi    r4, r4, 0x2000
    andi.   r4, r4, 0xFFFF
    cmpwi   cr1, r4, 0x4000
    bgt     cr1, .L_17AF4
.L_174DC:
    addi    r20, r20, 8
    b       .L_16C68
.L_174E4:
    lhz     r3, 2(r20)
    lfsx    f1, r3, r15
    lwz     r3, 4(r20)
    push    r3
    popf    f2
    fcmpu   cr0, f1, f2
    blt     .L_17AF4
    addi    r20, r20, 8
    b       .L_16C68
.L_17510:
    getw    r3, stage_flags
    andi.   r0, r3, 0xE
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17528:
    lbz     r3, 1(r20)
    addi    r3, r3, 240
    lbzx    r4, r3, r14
    addi    r4, r4, 24
    getw    r3, stage_flags
    rlwnm.  r2, r3, r4, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17550:
    addi    r20, r20, 4
    b       .L_16C68
.L_17558:
    lhz     r3, 2(r20)
    lwzx    r19, r15, r3
    addi    r20, r20, 4
    b       .L_16C68
.L_17568:
    lbz     r6, 1(r20)
    lwz     r5, 0x70(r14)
    rlwnm.  r2, r5, r6, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17580:
    lbz     r6, 1(r20)
    lwz     r5, 0x70(r14)
    rlwnm.  r2, r5, r6, 0x80000000
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17598:
    lbz     r6, 1(r20)
    lwz     r5, 0x70(r15)
    rlwnm.  r2, r5, r6, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_175B0:
    lbz     r6, 1(r20)
    lwz     r5, 0x70(r15)
    rlwnm.  r2, r5, r6, 0x80000000
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_175C8:
    lfs     f1, 0x98(r15)
    lfs     f2, 0x98(r14)
    fsubs   f1, f1, f2
    lwz     r3, 4(r20)
    push    r3
    popf    f2
    fcmpu   cr0, f1, f2
    blt     .L_17AF4
    addi    r20, r20, 8
    b       .L_16C68
.L_175F8:
    addi    r20, r20, 8
    b       .L_16C68
.L_17600:
    lwz     r3, 4(r20)
    lbz     r4, 0xB8(r15)
    rlwnm.  r2, r3, r4, 0x80000000
    beq     .L_17624
    lwz     r7, 8(r20)
    stw     r7, 0x48(r14)
    li      r3, 0
    stw     r3, 0x2348(r14)
    b       control_reset_looks
.L_17624:
    addi    r20, r20, 12
    b       .L_16C68
.L_1762C:
    lhz     r3, 2(r20)
    lhz     r4, 0x603C(r14)
    cmpw    r3, r4
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17644:
    lbz     r3, 0x1A70(r15)
    lhz     r4, 0x66(r14)
    cmpw    r3, r4
    bge     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_1765C:
    lbz     r3, 0x6057(r14)
    lbz     r4, 1(r20)
    cmplw   r3, r4
    bgt     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17674:
    btst    r27, 27
    beq     .L_17AF4
    lwz     r3, 4(r20)
    li      r4, 3
    bl      find_move_command
    lhz     r5, 8(r3)
    lhz     r3, 0xAC(r14)
    cmpw    r5, r3
    bgt     .L_17AF4
    addi    r20, r20, 8
    b       .L_16C68
.L_176A0:
    lwz     r3, 4(r20)
    lbz     r4, 0xB8(r14)
    rlwnm.  r2, r3, r4, 0x80000000
    beq     .L_176C4
    lwz     r7, 8(r20)
    stw     r7, 0x48(r14)
    li      r3, 0
    stw     r3, 0x2348(r14)
    b       control_reset_looks
.L_176C4:
    addi    r20, r20, 12
    b       .L_16C68
.L_176CC:
    lhz     r3, 2(r20)
    getw    r4, game_timer
    cmpw    r3, r4
    bgt     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_176E8:
    lbz     r3, 0x6057(r14)
    cmpwi   r3, 0
    addi    r20, r20, 4
    ble-    .L_16C68
    li      r0, 0x7FFE
    sth     r0, 0x2348(r14)
    stw     r20, 0x2338(r14)
    b       control_reset_looks
.L_17708:
    lbz     r6, 1(r20)
    lwz     r5, 0x78(r14)
    rlwnm.  r2, r5, r6, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17720:
    lbz     r6, 1(r20)
    lwz     r5, 0xEFC(r14)
    rlwnm.  r2, r5, r6, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17738:
    lbz     r6, 1(r20)
    lwz     r5, 0xEFC(r14)
    rlwnm.  r2, r5, r6, 0x80000000
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17750:
    lbz     r6, 1(r20)
    lwz     r5, 0xEFC(r14)
    lis     r2, 0x8000
    srw     r2, r2, r6
    or      r5, r5, r2
    stw     r5, 0xEFC(r14)
    addi    r20, r20, 4
    b       .L_16C68
.L_17770:
    lhz     r3, 6(r20)
    slwi    r6, r16, 5
    add     r6, r6, r14
    add     r6, r6, r3
    lhz     r3, 0x1B18(r6)
    lhz     r0, 4(r20)
    cmpw    r3, r0
    blt     .L_17AF4
    addi    r20, r20, 8
    b       .L_16C68
.L_17798:
    lbz     r3, 1(r20)
    slwi    r6, r16, 5
    add     r6, r6, r14
    lwz     r4, 0x1B1C(r6)
    rlwnm.  r2, r4, r3, 0x80000000
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_177B8:
    lwz     r3, 0(r14)
    rlwinm  r3, r3, 0, ~0x8000000
    stw     r3, 0(r14)
    lwz     r7, 4(r20)
    btst    r23, 31
    beq     .L_177E4
    lis     r3, 0x3
    and.    r4, r7, r3
    bne     .L_177E0
    b       .L_177E4
.L_177E0:
    xor     r7, r7, r3
.L_177E4:
    stw     r7, 0x48(r14)
    b       .L_16CB8
.L_177EC:
    lwz     r3, 4(r20)
    stw     r3, 0x48(r14)
    li      r3, 0
    stw     r3, 0x233C(r14)
    b       control_reset_looks
.L_17800:
    btst    r27, 27
    beq     .L_17AF4
    lwz     r3, 4(r20)
    li      r4, 2
    bl      find_move_command
    lhz     r5, 4(r3)
    lhz     r3, 0xAC(r14)
    cmpw    r5, r3
    bgt     .L_17AF4
    lwz     r3, 4(r20)
    stw     r3, 0x48(r14)
    lwz     r3, 8(r20)
    stw     r3, 0x80(r14)
    b       .L_16CB8
.L_17838:
    lhz     r2, 2(r20)
    lwz     r4, 4(r20)
    lwz     r3, 0x8C(r14)
    lhzx    r3, r3, r2
    add     r3, r3, r4
    stw     r3, 0x48(r14)
    b       .L_16CB8
.L_17854:
    li      r3, 45
    stb     r3, 0x48(r14)
    b       .L_16CB8
.L_17860:
    lwz     r3, 4(r20)
    stw     r3, 0x48(r14)
    lwz     r3, 8(r20)
    stw     r3, 0x5DF4(r14)
    b       .L_16CB8
.L_17874:
    lwz     r3, 4(r20)
    stw     r3, 0x48(r14)
    lwz     r3, 8(r20)
    stw     r3, 0x5DF4(r14)
    lwz     r3, 0xC(r20)
    stw     r3, 0x232C(r14)
    b       .L_16CB8
.L_17890:
    lwz     r3, 4(r20)
    stw     r3, 0x48(r14)
    lwz     r3, 8(r20)
    stw     r3, 0x80(r14)
    b       .L_16CB8
.L_178A4:
    lwz     r3, 4(r20)
    stw     r3, 0x5DF4(r14)
    b       .L_16CB8
.L_178B0:
    lwz     r0, 0x5DF4(r14)
    cmpwi   r0, 0
    bne     .L_178F8
    lwz     r0, 0x48(r14)
    cmpwi   r0, 0
    bne     .L_178F8
    lhz     r2, 4(r20)
    lhzx    r3, r14, r2
    lhz     r0, 6(r20)
    add     r3, r3, r0
    lhz     r4, 0x5E(r14)
    addi    r4, r4, 1
    cmpw    r4, r3
    addi    r20, r20, 8
    bge-    .L_16C68
    sth     r3, 0x2348(r14)
    stw     r20, 0x2338(r14)
    b       control_reset_looks
.L_178F8:
    li      r3, 0x7FFF
    sth     r3, 0x2348(r14)
    stw     r20, 0x2338(r14)
    b       control_reset_looks
.L_17908:
    lwz     r3, 4(r20)
    lwz     r4, 8(r20)
    cmpwi   r3, 0
    beq     .L_17928
    stw     r3, 0x5E00(r14)
    stw     r4, 0x5E08(r14)
    addi    r20, r20, 12
    b       .L_16C68
.L_17928:
    sth     r4, 0x5E0A(r14)
    addi    r20, r20, 12
    b       .L_16C68
.L_17934:
    lhz     r3, 2(r20)
    lbzx    r4, r14, r3
    addi    r4, r4, 1
    stbx    r4, r14, r3
    lha     r3, 0x6074(r14)
    lbz     r4, 0x1A70(r14)
    srwi    r4, r4, 1
    add     r3, r3, r4
    sth     r3, 0x6074(r14)
    addi    r20, r20, 4
    b       .L_16C68
.L_17960:
    lwz     r3, 4(r20)
    lwz     r4, 0xF44(r14)
    and.    r0, r3, r4
    beq     .L_17AF4
    addi    r20, r20, 8
    b       .L_16C68
.L_17978:
    lwz     r3, 4(r20)
    lwz     r4, 0xF44(r14)
    and.    r0, r3, r4
    bne     .L_17AF4
    addi    r20, r20, 8
    b       .L_16C68
.L_17990:
    lhz     r3, 2(r20)
    lbz     r4, 0x2318(r14)
    andi.   r3, r3, 0x3F0
    andi.   r4, r4, 0x3F0
    btst    r3, 8
    beq     .L_179AC
    or      r4, r4, r29
.L_179AC:
    btst    r3, 9
    beq     .L_179B8
    or      r4, r4, r28
.L_179B8:
    cmpw    r3, r4
    bne     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_179C8:
    lhz     r3, 2(r20)
    lbz     r4, 0x2318(r14)
    andi.   r3, r3, 0x3F0
    andi.   r4, r4, 0x3F0
    btst    r3, 8
    beq     .L_179E4
    or      r4, r4, r29
.L_179E4:
    btst    r3, 9
    beq     .L_179F0
    or      r4, r4, r28
.L_179F0:
    cmpw    r3, r4
    beq     .L_17AF4
    addi    r20, r20, 4
    b       .L_16C68
.L_17A00:
    b       .L_17AF4
.L_17A04:
    addi    r20, r20, 8
    b       .L_16C68
.L_17A0C:
    cmpwi   r8, 0
    cmpw    cr1, r8, r10
    cmpw    cr2, r30, r10
    cmpwi   cr3, r30, 0
    and     r0, r8, r30
    cmpw    cr4, r0, r30
    cmpwi   cr5, r7, 0
    beq     .L_17A64
    beq     cr1, .L_17A4C
    beq     cr2, .L_17A68
    beq     cr3, .L_17A44
    bne     cr4, .L_17AF4
    mr      r8, r30
    addi    r7, r7, -1
.L_17A44:
    mr      r10, r30
    b       .L_17A68
.L_17A4C:
    addi    r7, r7, -1
    ble     cr5, .L_17AF4
    bne     cr4, .L_17AF4
    mr      r8, r30
    mr      r10, r30
    b       .L_17A68
.L_17A64:
    bne     cr2, .L_17AF4
.L_17A68:
    cmpwi   r9, 0
    addi    r9, r9, -1
    ble     .L_17AF4
    lbz     r3, 0x2369(r14)
    cmplw   r16, r3
    beq     .L_17AF4
    addi    r16, r16, -1
    andi.   r16, r16, 0x3F
    slwi    r4, r16, 5
    add     r4, r4, r14
    lbz     r30, 0x1B18(r4)
    andi.   r30, r30, 0xF0
    lbz     r5, 0x1B1A(r4)
    lbz     r25, 0x2368(r14)
    li      r26, 0
    cmplw   r25, r16
    bgt     .L_17AB0
    addi    r26, r26, 1
.L_17AB0:
    cmplw   r25, r3
    blt     .L_17ABC
    addi    r26, r26, 1
.L_17ABC:
    cmplw   r3, r16
    bgt     .L_17AC8
    addi    r26, r26, -1
.L_17AC8:
    cmpwi   r26, 1
    blt     .L_17AD8
    andi.   r31, r5, 0xF0
    b       .L_16C68
.L_17AD8:
    lbz     r0, 0x236A(r14)
    and     r31, r5, r0
    lbz     r0, 0x236B(r14)
    and     r0, r5, r0
    cmpw    r0, r31
    bne     .L_17AF4
    b       .L_16C68
.L_17AF4:
    lwz     r0, 0x48(r12)
    cmpw    r1, r0
    bge     .L_17B34
    lhz     r0, 0x1C(r1)
    cmpwi   r0, 0
    bne     .L_17B28
    lwz     r30, 4(r1)
    lwz     r31, 0(r1)
    lwz     r10, 8(r1)
    lwz     r16, 0xC(r1)
    lwz     r8, 0x10(r1)
    lwz     r7, 0x14(r1)
    lwz     r9, 0x1C(r1)
.L_17B28:
    lwz     r20, 0x18(r1)
    addi    r1, r1, 32
    b       .L_16C68
.L_17B34:
    li      r17, 0
.L_17B38:
    lwz     r1, 0x48(r12)
    lwz     r3, 0(r1)
    mtlr    r3
    lwz     r30, 4(r1)
    lwz     r31, 8(r1)
    lwz     r10, 0xC(r1)
    lwz     r16, 0x10(r1)
    lwz     r20, 0x14(r1)
    lwz     r19, 0x18(r1)
    addi    r1, r1, 32
    return

# Counts for how long punch, kick, guard and their four combinations are held (halfwords 0x2354 to
# 0x2360) and sets a bit of 0x2328 for each that is let go (control_hold_state). r30 = the buttons
# held now, 0x2319 = those of the frame before. 0x1AFC gets the bits as they were before.
func    update_button_hold_state
    enter
    stw     r3, 4(r1)
    stw     r4, 8(r1)
    stw     r5, 0xC(r1)
    push    r6, r7, r8, r9
    lwz     r3, 0x2328(r14)
    push    r3
    lbz     r8, 0x2319(r14)
    and     r9, r30, r8
    addi    r4, r14, 0x2354
    li      r5, 1
    li      r6, 1
    li      r7, 0
    bl      control_hold_state
    addi    r4, r14, 0x2356
    li      r5, 2
    li      r6, 2
    li      r7, 0
    bl      control_hold_state
    addi    r4, r14, 0x2358
    li      r5, 4
    li      r6, 4
    li      r7, 0
    bl      control_hold_state
    addi    r4, r14, 0x235A
    li      r5, 3
    li      r6, 8
    li      r7, 1
    bl      control_hold_state
    addi    r4, r14, 0x235C
    li      r5, 5
    li      r6, 16
    li      r7, 1
    bl      control_hold_state
    addi    r4, r14, 0x235E
    li      r5, 6
    li      r6, 32
    li      r7, 1
    bl      control_hold_state
    addi    r4, r14, 0x2360
    li      r5, 7
    li      r6, 64
    li      r7, 1
    bl      control_hold_state
    pop     r3
    stw     r3, 0x1AFC(r14)
    pop     r6, r7, r8, r9
    lwz     r5, 0xC(r1)
    lwz     r4, 8(r1)
    lwz     r3, 4(r1)
    return

# Counts one button or one combination, r5: while all of it is held the count at r4 goes up, to
# 0x7FFF at most. When it is let go after that, its bit r6 in 0x2328 is set; as soon as 0x1AFC,
# the bits of the frame before, has it too, both are cleared. A combination (r7 is 1) of which
# only a part is let go waits for the rest.
func    control_hold_state
    lwz     r0, 0x1AFC(r14)
    and.    r0, r0, r6
    bne     .L_17CE8
    and     r0, r30, r5
    cmpw    r0, r5
    bne     .L_17CB0
    lhz     r3, 0(r4)
    addi    r3, r3, 1
    li      r0, 0x7FFF
    cmpw    r3, r0
    ble     .L_17CA8
    mr      r3, r0
.L_17CA8:
    sth     r3, 0(r4)
    b       .L_17D18
.L_17CB0:
    cmpwi   r7, 0
    bne     .L_17CC4
    and.    r0, r8, r5
    beq     .L_17D18
    b       .L_17D00
.L_17CC4:
    and     r0, r8, r5
    cmpw    r0, r5
    beq     .L_17CDC
    and.    r0, r9, r5
    beq     .L_17D00
    b       .L_17CE8
.L_17CDC:
    and.    r0, r30, r5
    beq     .L_17D00
    b       .L_17D18
.L_17CE8:
    li      r0, 0
    sth     r0, 0(r4)
    lwz     r0, 0x2328(r14)
    andc    r0, r0, r6
    stw     r0, 0x2328(r14)
    b       .L_17D18
.L_17D00:
    lhz     r3, 0(r4)
    cmpwi   r3, 0
    beq     .L_17D18
    lwz     r0, 0x2328(r14)
    or      r0, r0, r6
    stw     r0, 0x2328(r14)
.L_17D18:
    blr

# Clears the input history of one fighter, the 96 bytes at input_history + 96 times its number:
# player 1 if last_player is 1, otherwise player 2.
func    clear_input_history
    push    r14, r15
    getb    r3, last_player
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    cmplwi  r3, 1
    beq     .L_17D54
    mr      r0, r14
    mr      r14, r15
    mr      r15, r0
.L_17D54:
    addr    r3, debug_switches
    lbz     r4, 8(r14)
    mulli   r4, r4, 96
    add     r3, r3, r4
    li      r4, 0
    li      r0, 24
    mtctr   r0
.L_17D74:
    stwu    r4, 4(r3)
    bdnz    .L_17D74
    pop     r14, r15
    blr

# Notes the stick and buttons (0x2318) of one fighter, player 1 if last_player is 1, otherwise
# player 2, in its history at input_history: 32 values, then for how many frames each was held.
# 0x604C is the newest entry, 0x6042 the one of the frame before.
func    record_input_history
    push    r14, r15
    getb    r3, last_player
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    cmplwi  r3, 1
    beq     .L_17DC4
    mr      r0, r14
    mr      r14, r15
    mr      r15, r0
.L_17DC4:
    addr    r16, input_history
    lbz     r3, 8(r14)
    mulli   r3, r3, 96
    add     r16, r16, r3
    addi    r17, r16, 32
    lhz     r18, 0x604C(r14)
    sth     r18, 0x6042(r14)
    slwi    r19, r18, 1
    lbz     r20, 0x2318(r14)
    lbzx    r21, r16, r18
    lhzx    r22, r17, r19
    cmplw   r20, r21
    addi    r22, r22, 1
    beq     .L_17E18
    addi    r18, r18, 1
    andi.   r18, r18, 0x1F
    sth     r18, 0x604C(r14)
    slwi    r19, r18, 1
    li      r22, 1
    stbx    r20, r16, r18
.L_17E18:
    sthx    r22, r17, r19
    pop     r14, r15
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

# Used by control_step_player.
entry   stick_to_command
    .4byte  .L_15FC8, .L_15FB4, .L_15FC0, .L_15FA8

# Used by control_step_player.
entry   stick_to_command_back
    .4byte  .L_15FC8, .L_15FA8, .L_15FC0, .L_15FB4

# Used by control_step_player.
entry   stick_angles
    .2byte  0, -32768, 0, 0, 16384, 24576, 8192, 0, -16384, -24576, -8192, 0
    .2byte  0, 0, 0, 0

# Used by control_step_player.
entry   command_scripts
    .4byte  grace_command_script, bahn_command_script, raxel_command_script, tokio_command_script
    .4byte  sanman_command_script, jane_command_script, honey_command_script, picky_command_script
    .4byte  mahler_command_script, bm_command_script, charlie_command_script, emi_command_script
    .4byte  kuhn12_command_script, kuhn13_command_script, delsol_command_script, bahn_command_script

# A short command script of its own, used only by run_fixed_command.
# Used by run_fixed_command.
entry   fixed_command
    .2byte  2816, 0, 17, 3352, 5376, 0, 0, 3, 9502, 0, 2580, 0
    .2byte  1024, 512, 1535, 256, 1024, 256, 1024, 0, 512, 0, 0, 338
    .2byte  0, 0

# The commands of the scripts, 113 of them, by number.
# Used by run_command_script.
entry   script_commands
    .4byte  .L_17B34, .L_16CA0, .L_16CB0, .L_16CC4, .L_16CD0, .L_16D10
    .4byte  .L_16D4C, .L_16D90, .L_16DD4, .L_16E18, .L_16E54, .L_16E60
    .4byte  .L_16E90, .L_16EB4, .L_16ED0, .L_16EE0, .L_16F1C, .L_16F5C
    .4byte  .L_16F70, .L_16F84, .L_16F94, .L_16F9C, .L_16FBC, .L_16FE4
    .4byte  .L_17004, .L_17024, .L_17034, .L_17044, .L_17054, .L_17064
    .4byte  .L_17074, .L_17084, .L_17090, .L_170A0, .L_170D4, .L_170F4
    .4byte  .L_1712C, .L_17140, .L_17154, .L_17168, .L_1717C, .L_17190
    .4byte  .L_171A4, .L_171BC, .L_171D4, .L_17234, .L_171EC, .L_17250
    .4byte  .L_17278, .L_17290, .L_172A8, .L_172C0, .L_172F8, .L_1732C
    .4byte  .L_17344, .L_1735C, .L_17378, .L_17398, .L_173B4, .L_173D0
    .4byte  .L_173EC, .L_17408, .L_17420, .L_17438, .L_17478, .L_174A4
    .4byte  .L_174E4, .L_17510, .L_17528, .L_17550, .L_17558, .L_17568
    .4byte  .L_17580, .L_17598, .L_175B0, .L_175C8, .L_175F8, .L_17600
    .4byte  .L_1762C, .L_17644, .L_1765C, .L_17674, .L_176A0, .L_176CC
    .4byte  .L_176E8, .L_17708, .L_16E60, .L_16E60, .L_17720, .L_17A00
    .4byte  .L_17738, .L_17750, .L_17908, .L_17A04, .L_17770, .L_17798
    .4byte  .L_177B8, .L_177EC, .L_17800, .L_17838, .L_17854, .L_17860
    .4byte  .L_178A4, .L_178B0, .L_17874, .L_17890, .L_17204, .L_1721C
    .4byte  .L_17934, .L_17960, .L_17978, .L_17990, .L_179C8

entry   last_script_command
    .space  4
