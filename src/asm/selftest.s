/* FUNC 0x1540 0x8D8 */
/* DATA 0x110000 */
# Tests of the memories
#
# The tests of the test mode: the ROMs by their sums, the RAM with patterns, the memories of the
# graphics board through C functions, and the boundary scan of its chips. Others are left over
# from an earlier state: they still work out what to write, but nothing is written any more.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Checks the sum of every ROM in the list rom_tests against the right ones at 0xFFFFFF80 and keeps
# the sums it found, halfwords, after rom_sums_found.
func    test_roms
    enter
    push    r16, r17, r18, r19
    addr    r19, rom_sums_found
    bl      map_crom_all
    getw    r16, rom_test_count
    addr    r17, rom_tests
    li32    r18, -130
.L_1584:
    mr      r3, r17
    lhzu    r4, 2(r18)
    bl      test_rom
    sthu    r3, 2(r19)
    addi    r17, r17, 20
    addic.  r16, r16, -1
    bne-    .L_1584
    bl      map_crom
    pop     r16, r17, r18, r19
    return

# Checks the ROM of the record r3: writes its name at the record's column and row, works out the
# sum (crc_rom) and writes GOOD or BAD behind it, by whether the sum is r4. Returns the sum. A ROM
# in one of the banks 0 to 3 goes on in the bank 4 further up, and so does the sum; bank 255: not
# in a bank.
func    test_rom
    enter
    push    r16, r17, r18, r19
    mr      r16, r3
    mr      r17, r4
    lbz     r3, 0(r16)
    lbz     r4, 1(r16)
    lwz     r5, 4(r16)
    bl      test_print
    lbz     r18, 2(r16)
    cmpwi   r18, 255
    beq     .L_1614
    mr      r3, r18
    bl      crom_bank
.L_1614:
    li      r3, 0
.L_1618:
    lwz     r4, 8(r16)
    lwz     r5, 0xC(r16)
    lbz     r6, 3(r16)
    add     r4, r4, r6
    bl      crc_rom
    mr      r19, r3
    cmpwi   r18, 255
    beq     .L_1654
    cmpwi   r18, 4
    bge     .L_1654
    ori     r18, r18, 0x4
    mr      r3, r18
    bl      crom_bank
    mr      r3, r19
    beq-    .L_1618
.L_1654:
    cmpw    r17, r3
    beq     .L_1668
    getw    r4, bad_text
    b       .L_1670
.L_1668:
    getw    r4, good_text
.L_1670:
    mr      r19, r3
    li      r5, 28
    lbz     r6, 1(r16)
    bl      test_print_sum
    mr      r3, r19
    pop     r16, r17, r18, r19
    return

# Maps 0xFF000000 and up with DBAT2, for the test of the ROMs.
func    map_crom_all
    sync
    li32o   r7, 0xFF0001FF
    li32o   r8, 0xFF000039
    isync
    mtspr   DBAT2U, r7
    mtspr   DBAT2L, r8
    isync
    blr

# Maps 0xFF800000 and up with DBAT2, as the game has it.
func    map_crom
    isync
    li32o   r7, 0xFF8000FF
    li32o   r8, 0xFF800019
    isync
    mtspr   DBAT2U, r7
    mtspr   DBAT2L, r8
    isync
    blr

# CRC-16 over every fourth halfword, since four ROMs lie side by side. r3: the sum so far; r4:
# start; r5: count. Table: crc_table.
func    crc_rom
    addr    r9, crc_table
.L_1700:
    lhz     r8, 0(r4)
    rlwinm  r7, r8, 0, 0xFF
    srwi    r6, r3, 8
    slwi    r3, r3, 8
    xor     r6, r6, r7
    rlwinm  r6, r6, 1, 0x1FE
    lhzx    r6, r6, r9
    xor     r3, r3, r6
    rlwinm  r7, r8, 24, 0xFF
    srwi    r6, r3, 8
    slwi    r3, r3, 8
    xor     r6, r6, r7
    rlwinm  r6, r6, 1, 0x1FE
    lhzx    r6, r6, r9
    xor     r3, r3, r6
    addi    r4, r4, 8
    addic.  r5, r5, -1
    bne-    .L_1700
    andi.   r3, r3, 0xFFFF
    blr

# Tests every RAM area of the list ram_tests, or of ram_tests_mpc106 on boards with the PCI bridge
# MPC106.
func    test_rams
    push    r16, r17, r18, r19
    push    r20
    enter
    mfctr   r0
    stw     r0, 4(r1)
    bl      wait_vblank
    bl      irq_off
    bl      ram_cache_off
    lwz     r3, 0x84(0)
    srwi    r3, r3, 16
    cmplwi  r3, 2
    getw    r17, ram_test_count
    addr    r18, ram_tests
    bne     .L_17BC
    getw    r17, ram_test_count_mpc106
    addr    r18, ram_tests_mpc106
.L_17BC:
    addi    r3, r18, 0
    bl      test_ram
    addi    r18, r18, 20
    addic.  r17, r17, -1
    bne-    .L_17BC
    bl      ram_cache_on
    bl      irq_on
    lwz     r0, 4(r1)
    mtctr   r0
    leave
    pop     r20
    pop     r16, r17, r18, r19
    blr

# Takes main memory out of the cache (DBAT0), for the test of the RAM.
func    ram_cache_off
    isync
    sync
    li32o   r3, 31
    mtspr   DBAT0U, r3
    li32o   r3, 26
    mtspr   DBAT0L, r3
    isync
    blr

# Puts main memory back into the cache.
func    ram_cache_on
    li      r3, 0
    li      r4, 0
    li32    r5, 0x8000
.L_1844:
    dcbi    r4, r3
    addi    r4, r4, 32
    addic.  r5, r5, -1
    bne-    .L_1844
    isync
    li32o   r3, 15
    mtspr   DBAT0U, r3
    li32o   r3, 25
    mtspr   DBAT0L, r3
    isync
    blr

# Tests the RAM area of the record r3, whose name it writes: every word, through a mask, with
# 0x55555555 and 0xAAAAAAAA, each written out of the cache before it is read again. A word that is
# right gets its old value back; the first wrong one ends the test. Writes GOOD or BAD in column
# 50.
func    test_ram
    enter
    push    r16
    mr      r16, r3
    lbz     r3, 0(r16)
    lbz     r4, 1(r16)
    lwz     r5, 4(r16)
    bl      test_print
    lwz     r3, 8(r16)
    lwz     r4, 0xC(r16)
    lwz     r5, 0x10(r16)
    li      r6, 0
.L_18B0:
    lwzx    r7, r6, r3
    li32    r8, 0x55555555
    and     r8, r8, r5
    stwx    r8, r6, r3
    dcbf    r6, r3
    lwzx    r9, r6, r3
    and     r9, r9, r5
    cmpw    r9, r8
    bne     .L_1910
    li32    r8, 0xAAAAAAAA
    and     r8, r8, r5
    stwx    r8, r6, r3
    dcbf    r6, r3
    lwzx    r9, r6, r3
    and     r9, r9, r5
    cmpw    r9, r8
    bne     .L_1910
    stwx    r7, r6, r3
    addi    r6, r6, 4
    addic.  r4, r4, -1
    bne-    .L_18B0
    b       .L_191C
.L_1910:
    getw    r5, bad_text
    b       .L_1924
.L_191C:
    getw    r5, good_text
.L_1924:
    li      r3, 50
    lbz     r4, 1(r16)
    bl      test_print
    pop     r16
    return

# What is left of an older input test: picks a text for every button and switch but draws nothing.
func    input_test_old
    enter
    push    r16, r17, r18, r19
    bl      read_adc
    bl      read_switches
    getw    r16, volume_line_count_old
    addr    r17, volume_lines_old
.L_1980:
    lbz     r3, 0(r17)
    lbz     r4, 1(r17)
    lwz     r7, 4(r17)
    lwz     r8, 8(r17)
    addi    r17, r17, 12
    addic.  r16, r16, -1
    bne-    .L_1980
    getw    r16, switch_line_count_old
    addr    r17, switch_lines_old
    getw    r18, irq_buttons
    getb    r19, board_switches
.L_19BC:
    lbz     r3, 0(r17)
    lbz     r4, 1(r17)
    lbz     r5, 2(r17)
    lbz     r6, 3(r17)
    lwz     r7, 4(r17)
    cmpwi   r6, 1
    beq     .L_19E4
    rlwnm.  r2, r18, r5, 0x80000000
    beq     .L_19F8
    b       .L_19EC
.L_19E4:
    rlwnm.  r2, r19, r5, 0x80000000
    beq     .L_19F8
.L_19EC:
    getw    r8, on_text_old
    b       .L_1A00
.L_19F8:
    getw    r8, off_text_old
.L_1A00:
    addi    r17, r17, 8
    addic.  r16, r16, -1
    bne-    .L_19BC
    getb    r3, dma_unit_flags
    btst    r3, 4
    beq     .L_1A28
    getw    r7, eeprom_bad_text_old
    b       .L_1A30
.L_1A28:
    getw    r7, eeprom_good_text_old
.L_1A30:
    pop     r16, r17, r18, r19
    return

# Checks the video ROMs (test_rom_checksums): their sums against the right ones at 0xFFFFFFC0,
# with the names vrom_names. Where the test once asked what to do it takes the answers from the
# start of test_menu_answers.
func    test_vroms
    enter
    li      r3, 0
    putw    r3, test_list_pos
    li32    r3, -64
    addr    r4, vrom_names
    ccall   test_rom_checksums
    return

# Tests the memories of the graphics board one after another: the culling memory, polygons, depth
# buffers, video memory, textures (memory_test_menu). What was a menu takes its answers from
# test_menu_answers now, from the third on.
func    test_memories
    enter
    li      r3, 2
    putw    r3, test_list_pos
    ccall   memory_test_menu
    return

# The boundary scan test: works the test port of the graphics chips (jtag_self_test) and writes
# the headings (draw_scan_errors_head), then a line for each difference found (draw_scan_error;
# scan_error_count has their number, the list begins at dma_buffer), and after the last one clears
# row 44.
func    show_board_test
    enter
    li      r3, 0
    putw    r3, test_list_pos
    bl      wait_vblank
    ccall   jtag_self_test
    bl      draw_scan_errors_head
    getw    r16, scan_error_count
    cmpwi   r16, 0
    beq     .L_1B54
    addr    r17, dma_buffer-4
.L_1B10:
    lwzu    r3, 4(r17)
    lwzu    r4, 4(r17)
    lwzu    r5, 4(r17)
    bl      draw_scan_error
    addic.  r16, r16, -1
    bne-    .L_1B10
    print   D_874E0, 19, 44                 # "                             "
.L_1B54:
    return

# What is left of turning to a new page of results: looks at scan_error_count and does nothing.
func    selftest_new_page
    enter
    getw    r3, scan_error_count
    cmpwi   r3, 0
    beq     .L_1B80
.L_1B80:
    return

# Goes to the next line of a long list. After 29 lines it waits for a button and starts at the top
# again. Nothing calls it.
func    next_list_line
    enter
    li      r6, 14
    li      r7, 11
    getw    r8, test_list_pos
    add     r7, r7, r8
    getw    r8, test_list_pos
    addi    r8, r8, 1
    cmpwi   r8, 29
    blt     .L_1BEC
.L_1BC4:
    getw    r6, irq_buttons_pressed
    btst    r6, 2
    bne     .L_1BE0
    btst    r6, 31
    bne     .L_1BE0
    b       .L_1BC4
.L_1BE0:
    bl      wait_vblank
    bl      selftest_new_page
    li      r8, 0
.L_1BEC:
    putw    r8, test_list_pos
    return

# What is left of an older test of the sound ROMs: compares the sums the sound board sent with the
# right ones at 0xFFFFFFE0 but draws nothing.
func    sound_rom_test_old
    enter
    push    r16, r17, r18, r19
    bl      sound_rom_sums
    getw    r16, sound_rom_count
    addr    r17, sound_rom_lines_old
    li32    r18, -34
    addr    r19, sound_queue_data-2
.L_1C48:
    lbz     r3, 0(r17)
    lbz     r4, 1(r17)
    lwz     r5, 4(r17)
    lhzu    r3, 2(r18)
    lhzu    r4, 2(r19)
    cmpw    r4, r3
    beq     .L_1C70
    getw    r5, sound_rom_bad_text
    b       .L_1C78
.L_1C70:
    getw    r5, sound_rom_good_text
.L_1C78:
    addi    r17, r17, 8
    addic.  r16, r16, -1
    bne-    .L_1C48
    pop     r16, r17, r18, r19
    return

# Returns where the sums of the sound ROMs arrive.
func    sound_rom_sums
    addr    r3, sound_queue_data
    blr

# What is left of a routine that showed an error. With r3 not 0 it clears the text layer, waits
# for the service or the test button and clears it again; the two texts it is given are never
# drawn.
func    show_error
    enter
    push    r16, r17, r18
    mr      r16, r3
    mr      r17, r4
    mr      r18, r5
    cmpwi   r16, 0
    beq     .L_1CFC
    bl      clear_text_layer
    cmpwi   r16, 1
    bne     .L_1CF4
    b       .L_1CF4
.L_1CF4:
    bl      wait_button
    bl      clear_text_layer
.L_1CFC:
    pop     r16, r17, r18
    return

# Clears the text layer (clear_text_layer). Nothing calls it.
func    selftest_clear_text
    enter
    bl      clear_text_layer
    return

# Puts r5 and a 0 at selftest_byte, which nothing reads.
func    selftest_set_byte
    enter
    addr    r6, selftest_byte
    li      r7, 0
    stb     r5, 0(r6)
    stb     r7, 1(r6)
    return

# Does nothing.
func    selftest_empty1
    enter
    return

# Does nothing.
func    selftest_empty2
    enter
    return

# Does nothing.
func    selftest_empty3
    enter
    return

# Does nothing.
func    selftest_empty4
    enter
    return

# Does nothing.
func    selftest_empty5
    enter
    return

# What is left of a routine that wrote the number r4 as text to r3: does nothing.
func    old_number_text
    enter
    mr      r10, r3
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# Used by test_roms.
entry   rom_sums_found
    .space  80

# Used by test_roms.
entry   rom_tests
    .2byte  2569, 6; .4byte  D_874FE, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2570, 4; .4byte  D_87514, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2571, 2; .4byte  D_8752C, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2572, 0; .4byte  D_87544, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2573, 262; .4byte  D_8755C, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2574, 260; .4byte  D_87574, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2575, 258; .4byte  D_8758C, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2576, 256; .4byte  D_875A4, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2577, 518; .4byte  D_875BC, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2578, 516; .4byte  D_875D4, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2579, 514; .4byte  D_875EC, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2580, 512; .4byte  D_87604, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2581, 774; .4byte  D_8761C, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2582, 772; .4byte  D_87634, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2583, 770; .4byte  D_8764C, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2584, 768; .4byte  D_87664, 0xFF000000, 0x00100000, 0x00000000
    .2byte  2585, -250; .4byte  D_8767C, 0xFF800000, 0x0007FFF0, 0x00000000
    .2byte  2586, -252; .4byte  D_87694, 0xFF800000, 0x0007FFF0, 0x00000000
    .2byte  2587, -254; .4byte  D_876AC, 0xFF800000, 0x0007FFF0, 0x00000000
    .2byte  2588, -256; .4byte  D_876C4, 0xFF800000, 0x0007FFF0, 0x00000000

entry   rom_test_count
    .4byte  20

# Used by test_rams.
entry   ram_tests
    .2byte  2569, 0; .4byte  D_876DC; .2byte  0, 0, 7, -16384, -1, -1
    .2byte  2570, 0; .4byte  D_876F8; .2byte  -500, 0, 0, -32768, -1, 0
    .2byte  2571, 0; .4byte  D_87714; .2byte  -3840, 0, 4, 0, -1, -1
    .2byte  2572, 0; .4byte  D_87738; .2byte  -3824, 0, 0, -32768, -1, 0

entry   ram_test_count
    .4byte  4

# Used by test_rams.
entry   ram_tests_mpc106
    .2byte  2569, 0; .4byte  D_87754; .2byte  0, 0, 29, 0, -1, -1
    .2byte  2570, 0; .4byte  D_8777C; .2byte  -500, 0, 0, -32768, -1, 0
    .2byte  2571, 0; .4byte  D_87798; .2byte  -3840, 0, 4, 0, -1, -1
    .2byte  2572, 0; .4byte  D_877BC; .2byte  -3824, 0, 0, -32768, -1, 0

# Used by test_rams.
entry   ram_test_count_mpc106
    .4byte  4, 0x1234567

# Used by input_test_old.
entry   volume_lines_old
    .byte   44, 3, 0, 0; .4byte  D_877D8, vol0
    .byte   44, 5, 0, 0; .4byte  D_877E4, vol1
    .byte   44, 7, 0, 0; .4byte  D_877F0, vol2
    .byte   44, 9, 0, 0; .4byte  D_877FC, vol3
    .byte   44, 11, 0, 0; .4byte  D_87808, vol4
    .byte   44, 13, 0, 0; .4byte  D_87814, vol5
    .byte   44, 15, 0, 0; .4byte  D_87820, vol6
    .byte   44, 17, 0, 0; .4byte  D_8782C, vol7

entry   volume_line_count_old
    .4byte  8

# Used by input_test_old.
entry   switch_lines_old
    .byte   4, 3, 31, 0; .4byte  D_87838; .byte   4, 5, 30, 0; .4byte  D_87848
    .byte   4, 7, 29, 0; .4byte  D_87858; .byte   4, 9, 28, 0; .4byte  D_87868
    .byte   4, 11, 27, 0; .4byte  D_87878; .byte   4, 13, 26, 0; .4byte  D_87888
    .byte   4, 15, 25, 0; .4byte  D_87898; .byte   4, 17, 24, 0; .4byte  D_878A8
    .byte   4, 19, 0, 0; .4byte  D_878B8; .byte   4, 21, 1, 0; .4byte  D_878C8
    .byte   4, 25, 23, 0; .4byte  D_878D8; .byte   4, 27, 22, 0; .4byte  D_878E8
    .byte   4, 29, 21, 0; .4byte  D_878F8; .byte   4, 31, 20, 0; .4byte  D_87908
    .byte   4, 33, 19, 0; .4byte  D_87918; .byte   4, 35, 18, 0; .4byte  D_87928
    .byte   4, 37, 17, 0; .4byte  D_87938; .byte   4, 39, 16, 0; .4byte  D_87948
    .byte   24, 25, 15, 0; .4byte  D_87958; .byte   24, 27, 14, 0; .4byte  D_87968
    .byte   24, 29, 13, 0; .4byte  D_87978; .byte   24, 31, 12, 0; .4byte  D_87988
    .byte   24, 33, 11, 0; .4byte  D_87998; .byte   24, 35, 10, 0; .4byte  D_879A8
    .byte   24, 37, 9, 0; .4byte  D_879B8; .byte   24, 39, 8, 0; .4byte  D_879C8
    .byte   24, 3, 24, 1; .4byte  D_879D8; .byte   24, 5, 25, 1; .4byte  D_879E8
    .byte   24, 7, 26, 1; .4byte  D_879F8; .byte   24, 9, 27, 1; .4byte  D_87A08
    .byte   24, 11, 28, 1; .4byte  D_87A18; .byte   24, 13, 29, 1; .4byte  D_87A28
    .byte   24, 15, 30, 1; .4byte  D_87A38; .byte   24, 17, 31, 1; .4byte  D_87A48

entry   switch_line_count_old
    .4byte  34

# Used by sound_rom_test_old.
entry   sound_rom_lines_old
    .byte   20, 3, 0, 0; .4byte  D_87A58
    .byte   20, 5, 0, 0; .4byte  D_87A70
    .byte   20, 7, 0, 0; .4byte  D_87A88
    .byte   20, 9, 0, 0; .4byte  D_87AA0
    .byte   20, 11, 0, 0; .4byte  D_87AB8

entry   sound_rom_count
    .4byte  5

# Used by test_vroms.
entry   vrom_names
    .4byte  D_87AD0, D_87AE8, D_87B00, D_87B18, D_87B30, D_87B48
    .4byte  D_87B60, D_87B78, D_87B90, D_87BA8, D_87BC0, D_87BD8
    .4byte  D_87BF0, D_87C08, D_87C20, D_87C38

entry   sound_rom_good_text
    .4byte  D_87C50

entry   sound_rom_bad_text
    .4byte  D_87C58

entry   good_text
    .4byte  D_87C60

entry   bad_text
    .4byte  D_87C68

entry   on_text_old
    .4byte  D_87C70

entry   off_text_old
    .4byte  D_87C74

entry   eeprom_good_text_old
    .4byte  D_87C78

# Used by input_test_old.
entry   eeprom_bad_text_old
    .4byte  D_87C84, D_87C90

entry   culling_chips_text
    .4byte  D_87C9C

entry   polygon_chips_text
    .4byte  D_87CC0

entry   polygon_fifo_chips_text
    .4byte  D_87CDC

entry   depth_chips_text
    .4byte  D_87CF4

entry   video_chips_text
    .4byte  D_87D14

entry   texture_00_chips_text
    .4byte  D_87D30

entry   texture_01_chips_text
    .4byte  D_87D70

entry   texture_10_chips_text
    .4byte  D_87DAC

entry   texture_11_chips_text
    .4byte  D_87DEC

# Used by next_test_value.
entry   test_menu_answers
    .4byte  0, 17, 0, 0, 0, 3, 3, 1
    .4byte  0, 3, 2, 0, 3, 3, 0, 3
    .4byte  4, 0, 3, 5, 0, 3, 6, 0
    .4byte  3, 7, 0, 3, 8, 0, 3, 9
    .4byte  0, 3, 10, 0, 3, 11

# Used by crc_rom.
entry   crc_table
    .2byte  0, 4129, 8258, 12387, 16516, 20645, 24774, 28903, -32504, -28375, -24246, -20117
    .2byte  -15988, -11859, -7730, -3601, 4657, 528, 12915, 8786, 21173, 17044, 29431, 25302
    .2byte  -27847, -31976, -19589, -23718, -11331, -15460, -3073, -7202, 9314, 13379, 1056, 5121
    .2byte  25830, 29895, 17572, 21637, -23190, -19125, -31448, -27383, -6674, -2609, -14932, -10867
    .2byte  13907, 9842, 5649, 1584, 30423, 26358, 22165, 18100, -18597, -22662, -26855, -30920
    .2byte  -2081, -6146, -10339, -14404, 18628, 22757, 26758, 30887, 2112, 6241, 10242, 14371
    .2byte  -13876, -9747, -5746, -1617, -30392, -26263, -22262, -18133, 23285, 19156, 31415, 27286
    .2byte  6769, 2640, 14899, 10770, -9219, -13348, -1089, -5218, -25735, -29864, -17605, -21734
    .2byte  27814, 31879, 19684, 23749, 11298, 15363, 3168, 7233, -4690, -625, -12820, -8755
    .2byte  -21206, -17141, -29336, -25271, 32407, 28342, 24277, 20212, 15891, 11826, 7761, 3696
    .2byte  -97, -4162, -8227, -12292, -16613, -20678, -24743, -28808, -28280, -32343, -20022
        .2byte  -24085
    .2byte  -12020, -16083, -3762, -7825, 4224, 161, 12482, 8419, 20484, 16421, 28742, 24679
    .2byte  -31815, -27752, -23557, -19494, -15555, -11492, -7297, -3234, 689, 4752, 8947, 13010
    .2byte  16949, 21012, 25207, 29270, -18966, -23093, -27224, -31351, -2706, -6833, -10964, -15091
    .2byte  13538, 9411, 5280, 1153, 29798, 25671, 21540, 17413, -22565, -18438, -30823, -26696
    .2byte  -6305, -2178, -14563, -10436, 9939, 14066, 1681, 5808, 26199, 30326, 17941, 22068
    .2byte  -9908, -13971, -1778, -5841, -26168, -30231, -18038, -22101, 22596, 18533, 30726, 26663
    .2byte  6336, 2273, 14466, 10403, -13443, -9380, -5313, -1250, -29703, -25640, -21573, -17510
    .2byte  19061, 23124, 27191, 31254, 2801, 6864, 10931, 14994, -722, -4849, -8852, -12979
    .2byte  -16982, -21109, -25112, -29239, 31782, 27655, 23652, 19525, 15522, 11395, 7392, 3265
    .2byte  -4321, -194, -12451, -8324, -20581, -16454, -28711, -24584, 28183, 32310, 20053, 24180
    .2byte  11923, 16050, 3793, 7920, 0, 0, 0, 0, 0, 0
