/* FUNC 0x2013C 0xB94 */
/* DATA 0x1154B0 */
# Tile maps and text
#
# The two-dimensional layers: texts and tile maps in front of and behind the fight. The routines
# write texts into a layer, unpack tile maps, and load tile sets with their colours out of CROM
# into the tile generator. Helpers copy and fill blocks, with the bytes of each word turned round
# where the hardware wants that. At the end are the pads for the debug windows, the switches for
# debugging and the reading of the inputs.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Writes all letters of the narrow font, codes 1 to 95, into row 10 of the text layer from column
# 9 on. Nothing calls it.
func    write_font_test
    enter
    addr    r3, font_test_text
    addr    r4, text_layer
    li      r5, 9
    li      r6, 10
    li      r7, 0
    li      r8, 0
    bl      draw_text_line
    return

# Writes the first values of the tile generator's registers, taken from tile_reg_08 to
# layer_3_place, with the bytes of each word turned round.
func    init_tile_map_regs
    addr    r3, TILE_REGS+0x8
    addr    r4, tile_reg_08
    lwz     r4, 0(r4)
    stwbrx  r4, 0, r3
    addr    r3, TILE_IRQ_ACK+0x10
    addr    r4, layer_priority
    lwz     r4, 0(r4)
    stwbrx  r4, 0, r3
    addr    r3, TILE_IRQ_ACK+0x30
    addr    r4, layer_brightness_0
    lwz     r4, 0(r4)
    stwbrx  r4, 0, r3
    addr    r3, TILE_IRQ_ACK+0x34
    addr    r4, layer_brightness_1
    lwz     r4, 0(r4)
    stwbrx  r4, 0, r3
    li32    r3, 0xF1180060
    addr    r4, layer_0_place
    lwz     r4, 0(r4)
    stwbrx  r4, 0, r3
    li32    r3, 0xF1180064
    addr    r4, layer_1_place
    lwz     r4, 0(r4)
    stwbrx  r4, 0, r3
    li32    r3, 0xF1180068
    addr    r4, layer_2_place
    lwz     r4, 0(r4)
    stwbrx  r4, 0, r3
    li32    r3, 0xF118006C
    addr    r4, layer_3_place
    lwz     r4, 0(r4)
    stwbrx  r4, 0, r3
    blr

# Copies r5 words from r4 to r3.
func    copy_word_block
    mfctr   r6
    li      r0, -4
    and     r3, r3, r0
    and     r4, r4, r0
    addi    r3, r3, -4
    addi    r4, r4, -4
    lis     r0, 0x10
    addic   r0, r0, -1
    and     r5, r5, r0
    mtctr   r5
.L_20268:
    lwzu    r0, 4(r4)
    stwu    r0, 4(r3)
    bdnz    .L_20268
    mtctr   r6
    blr

# Like copy_word_block, but turns the bytes of each word round.
func    copy_word_block_bswap
    mfctr   r6
    li      r0, -4
    and     r3, r3, r0
    and     r4, r4, r0
    subf    r3, r4, r3
    addi    r4, r4, -4
    lis     r0, 0x10
    addic   r0, r0, -1
    and     r5, r5, r0
    mtctr   r5
.L_202A4:
    lwzu    r0, 4(r4)
    stwbrx  r0, r4, r3
    bdnz    .L_202A4
    mtctr   r6
    blr

# Copies r5 halfwords from r4 to r3, where each gets a word for itself with the bytes turned
# round. The battery RAM holds them like that.
func    copy_halves_to_words
    mfctr   r6
    li      r0, -4
    and     r3, r3, r0
    li      r0, -2
    and     r4, r4, r0
    addi    r4, r4, -2
    addi    r3, r3, -4
    lis     r0, 0x10
    addic   r0, r0, -1
    and     r5, r5, r0
    mtctr   r5
.L_202E4:
    lhzu    r0, 2(r4)
    addi    r3, r3, 4
    stwbrx  r0, 0, r3
    bdnz    .L_202E4
    mtctr   r6
    blr

# The way back from copy_halves_to_words: copies r5 words from r4 to r3, where each is a halfword.
func    copy_words_to_halves
    mfctr   r6
    li      r0, -2
    and     r3, r3, r0
    addi    r3, r3, -2
    li      r0, -4
    and     r4, r4, r0
    lis     r0, 0x10
    addic   r0, r0, -1
    and     r5, r5, r0
    mtctr   r5
.L_20324:
    lwbrx   r0, 0, r4
    addi    r4, r4, 4
    sthu    r0, 2(r3)
    bdnz    .L_20324
    mtctr   r6
    blr

# Like fill_word_block, into which it runs on, but turns the bytes of r5 round first.
func    fill_word_block_bswap
    push    r5
    lwbrx   r5, 0, r1
    addi    r1, r1, 16

# Writes r5 into r4 words from r3 on.
func    fill_word_block
    mfctr   r6
    li      r0, -4
    and     r3, r3, r0
    addi    r3, r3, -4
    lis     r0, 0x10
    addic   r0, r0, -1
    and     r4, r4, r0
    mtctr   r4
.L_2036C:
    stwu    r5, 4(r3)
    bdnz    .L_2036C
    mtctr   r6
    blr

# Turns the bytes of r4 words from r3 on round, where they are. Nothing calls it.
func    swap_word_block
    mfctr   r6
    li      r0, -4
    and     r3, r3, r0
    addi    r3, r3, -4
    lis     r0, 0x10
    addic   r0, r0, -1
    and     r4, r4, r0
    mtctr   r4
.L_2039C:
    lwzu    r0, 4(r3)
    stwbrx  r0, 0, r3
    bdnz    .L_2039C
    mtctr   r6
    blr

# Writes a text into a tile map at column r5 and row r6 with narrow letters: the lowest bit of a
# letter's tile number goes to bit 15, which picks the half of the tile. r7 holds the attributes,
# r8 is added to each letter.
func    draw_text_line
    mr      r10, r4
    mulli   r0, r6, 128
    add     r4, r4, r0
    add     r4, r4, r5
    add     r4, r4, r5
    slwi    r7, r7, 4
    addi    r3, r3, -1
.L_203CC:
    lbzu    r9, 1(r3)
    cmpwi   r9, 0
    beq     .L_203FC
    add     r9, r9, r8
    andi.   r0, r9, 0x1
    srwi    r9, r9, 1
    beq     .L_203EC
    ori     r9, r9, 0x8000
.L_203EC:
    or      r9, r9, r7
    sth     r9, 0(r4)
    addi    r4, r4, 2
    b       .L_203CC
.L_203FC:
    srwi    r7, r7, 4
    mr      r4, r10
    blr

# Writes a text into the tile map at r4, at column r5 and row r6. r7 is the upper byte of each
# entry (the attributes), r8 is added to each letter. A line feed goes on in the next row, below
# the first letter. Leaves r4 at the start of the last line.
func    draw_text
    mulli   r0, r6, 128
    add     r4, r4, r0
    add     r4, r4, r5
    add     r4, r4, r5
    mr      r10, r4
    slwi    r7, r7, 8
    addi    r3, r3, -1
.L_20424:
    lbzu    r9, 1(r3)
    cmpwi   r9, 0
    beq     .L_20458
    cmpwi   r9, 10
    bne     .L_20444
    addi    r10, r10, 128
    mr      r4, r10
    b       .L_20424
.L_20444:
    add     r9, r9, r8
    or      r9, r9, r7
    sth     r9, 0(r4)
    addi    r4, r4, 2
    b       .L_20424
.L_20458:
    srwi    r7, r7, 8
    mr      r4, r10
    blr

# Writes a picture made of tiles into the layer at r4, from column r5 and row r6 on. r3 begins
# with its columns and rows, and eight bytes in come the numbers of its tiles. r8 is added to
# them; they are halved, with the lowest bit going to bit 15, and get r7, the colours, from bit 4
# on. Nothing calls it.
func    put_picture_small_tiles
    push    r16, r17, r18, r19
    mr      r10, r4
    mulli   r0, r6, 128
    add     r4, r4, r0
    add     r4, r4, r5
    add     r4, r4, r5
    slwi    r7, r7, 4
    lhz     r16, 0(r3)
    lhz     r17, 2(r3)
    addi    r3, r3, 6
    li      r19, 0
.L_204A0:
    li      r18, 0
.L_204A4:
    lhzu    r9, 2(r3)
    add     r9, r9, r8
    andi.   r0, r9, 0x1
    srwi    r9, r9, 1
    beq     .L_204BC
    ori     r9, r9, 0x8000
.L_204BC:
    or      r9, r9, r7
    mr      r0, r18
    slwi    r0, r0, 1
    sthx    r9, r4, r0
    addi    r18, r18, 1
    cmpw    r18, r16
    blt     .L_204A4
    addi    r4, r4, 128
    addi    r19, r19, 1
    cmpw    r19, r17
    blt     .L_204A0
    srwi    r7, r7, 4
    mr      r4, r10
    pop     r16, r17, r18, r19
    blr

# The same for tiles with twice the number: the lowest bit of the sum is lost, r7 goes to the bits
# from 8 on, and the numbers begin ten bytes in. Nothing calls it.
func    put_picture_large_tiles
    push    r16, r17, r18, r19
    mr      r10, r4
    mulli   r0, r6, 128
    add     r4, r4, r0
    add     r4, r4, r5
    add     r4, r4, r5
    slwi    r7, r7, 8
    lhz     r16, 0(r3)
    lhz     r17, 2(r3)
    addi    r3, r3, 8
    li      r19, 0
.L_20544:
    li      r18, 0
.L_20548:
    lhzu    r9, 2(r3)
    add     r9, r9, r8
    srwi    r9, r9, 1
    or      r9, r9, r7
    mr      r0, r18
    slwi    r0, r0, 1
    sthx    r9, r4, r0
    addi    r18, r18, 1
    cmpw    r18, r16
    blt     .L_20548
    addi    r4, r4, 128
    addi    r19, r19, 1
    cmpw    r19, r17
    blt     .L_20544
    srwi    r7, r7, 8
    mr      r4, r10
    pop     r16, r17, r18, r19
    blr

# Fetches the address of the list of motion names from the data ROM into motion_names, for the
# debug windows.
func    store_motion_names
    addr    r3, motion_names
    li32    r4, CROM_MOTION_NAMES
    lwz     r0, 0(r4)
    stw     r0, 0(r3)
    blr

# Fills the two pad records the debug windows read: player_pads for player 1 and player_pads+16
# for player 2.
func    read_pads
    enter
    addr    r3, pad_masks_1
    addr    r4, player_pads
    bl      fill_pad_record
    addr    r3, pad_masks_2
    addr    r4, player_pads+16
    bl      fill_pad_record
    return

# Fills the pad record r4 with the buttons held, just pressed and just let go of one player. The
# player's bits in those words, listed at r3, go to the same places for both players (pad_bits).
func    fill_pad_record
    push    r16, r17
    mr      r16, r3
    mr      r17, r4
    addr    r8, pad_words
    addr    r9, pad_fields
    addr    r10, pad_bits
.L_2062C:
    lwz     r3, 0(r8)
    cmpwi   r3, 0
    beq     .L_20684
    lwz     r3, 0(r3)
    li      r5, 0
    mr      r7, r10
    mr      r6, r16
.L_20648:
    lwz     r4, 0(r6)
    cmpwi   r4, 0
    beq     .L_20670
    and.    r0, r4, r3
    beq     .L_20664
    lwz     r4, 0(r7)
    or      r5, r5, r4
.L_20664:
    addi    r6, r6, 4
    addi    r7, r7, 4
    b       .L_20648
.L_20670:
    lwz     r4, 0(r9)
    stwx    r5, r4, r17
    addi    r8, r8, 4
    addi    r9, r9, 4
    b       .L_2062C
.L_20684:
    pop     r16, r17
    blr

# Loads tile set r3, tiles and colours, to place r4 of the tile memory.
func    load_tileset_at
    enter
    slwi    r4, r4, 4
    bl      load_tileset
    return

# Loads only the tiles of tile set r3, to place r4 of the tile memory, and notes the place in
# tileset_places. A place has room for 256 tiles and a palette of 256 colours.
func    load_tileset_tiles
    enter
    push    r16, r17
    slwi    r4, r4, 4
    mr      r16, r3
    mr      r17, r4
    li      r3, 0
    bl      crom_bank
    addr    r6, tileset_places
    add     r0, r16, r16
    sthx    r17, r6, r0
    li32    r5, 0xFF300004
    cmpwi   r16, 66
    blt     .L_20714
    addr    r5, own_tilesets
    addi    r5, r5, 4
    addi    r16, r16, -66
.L_20714:
    slwi    r16, r16, 3
    add     r16, r16, r5
    lwz     r3, 0(r16)
    mr      r4, r17
    bl      copy_tiles_to_tile_ram
    li      r3, 3
    bl      crom_bank
    pop     r16, r17
    return

# Loads only the colours of tile set r3, for place r4, and notes the place in tileset_places.
func    load_tileset_colors
    enter
    push    r16, r17
    slwi    r4, r4, 4
    mr      r16, r3
    mr      r17, r4
    li      r3, 0
    bl      crom_bank
    addr    r6, tileset_places
    add     r0, r16, r16
    sthx    r17, r6, r0
    li32    r5, 0xFF300004
    cmpwi   r16, 66
    blt     .L_207A8
    addr    r5, own_tilesets
    addi    r5, r5, 4
    addi    r16, r16, -66
.L_207A8:
    slwi    r16, r16, 3
    add     r16, r16, r5
    lwz     r3, 4(r16)
    mr      r4, r17
    bl      copy_tileset_colors
    li      r3, 3
    bl      crom_bank
    pop     r16, r17
    return

# Loads tile set r3, tiles and colours; r4 is the place in the tile memory times 16, which is
# noted in tileset_places. The list of the sets, with two addresses for each, is in CROM bank 0 at
# 0xFF300004, from number 66 on at own_tilesets. Bank 3 is selected again at the end.
func    load_tileset
    enter
    push    r16, r17, r18
    mr      r16, r3
    mr      r17, r4
    li      r3, 0
    bl      crom_bank
    addr    r6, tileset_places
    add     r0, r16, r16
    sthx    r17, r6, r0
    li32    r5, 0xFF300004
    cmpwi   r16, 66
    blt     .L_2083C
    addr    r5, own_tilesets
    addi    r5, r5, 4
    addi    r16, r16, -66
.L_2083C:
    slwi    r16, r16, 3
    add     r16, r16, r5
    lwz     r3, 0(r16)
    mr      r4, r17
    bl      copy_tiles_to_tile_ram
    lwz     r3, 4(r16)
    mr      r4, r17
    bl      copy_tileset_colors
    li      r3, 3
    bl      crom_bank
    pop     r16, r17, r18
    return

# Copies the tiles of a set into the tile RAM and turns the bytes of each word round. r3 leads to
# pieces, each with its number of tiles and its first tile in front; a number of 0 ends them. r4
# is the place times 16.
func    copy_tiles_to_tile_ram
    addr    r10, TILE_RAM
    slwi    r0, r4, 10
    add     r10, r10, r0
.L_20894:
    lhz     r6, 0(r3)
    lhz     r7, 2(r3)
    addi    r3, r3, 4
    or.     r6, r6, r6
    beq     .L_208D0
    slwi    r7, r7, 6
    add     r5, r10, r7
    addi    r5, r5, -4
    slwi    r6, r6, 4
    mtctr   r6
.L_208BC:
    lwbrx   r0, 0, r3
    stwu    r0, 4(r5)
    addi    r3, r3, 4
    bdnz    .L_208BC
    b       .L_20894
.L_208D0:
    blr

# Copies the colours of a tile set into the colour table of the tile generator. r3 leads to
# pieces, each with its number of palettes of 256 colours in front; 0 ends them. r4 is the place
# times 16.
func    copy_tileset_colors
    slwi    r4, r4, 6
    addr    r10, TILE_COLORS
    add     r10, r10, r4
    addi    r10, r10, -4
.L_208E8:
    lhz     r8, 0(r3)
    addi    r3, r3, 2
    or.     r8, r8, r8
    beq     .L_20928
.L_208F8:
    mr      r4, r3
    li      r0, 256
    mtctr   r0
.L_20904:
    lhbrx   r0, 0, r4
    slwi    r0, r0, 16
    stwu    r0, 4(r10)
    addi    r4, r4, 2
    bdnz    .L_20904
    addic.  r8, r8, -1
    bne     .L_208F8
    addi    r3, r3, 512
    b       .L_208E8
.L_20928:
    blr

# Like copy_tiles_to_tile_ram, but r4 is the place itself. Nothing calls it.
func    copy_tiles_to_place
    slwi    r4, r4, 4
    addr    r10, TILE_RAM
    slwi    r0, r4, 10
    add     r10, r10, r0
.L_20940:
    lhz     r6, 0(r3)
    lhz     r7, 2(r3)
    addi    r3, r3, 4
    or.     r6, r6, r6
    beq     .L_2097C
    slwi    r7, r7, 6
    add     r5, r10, r7
    addi    r5, r5, -4
    slwi    r6, r6, 4
    mtctr   r6
.L_20968:
    lwbrx   r0, 0, r3
    stwu    r0, 4(r5)
    addi    r3, r3, 4
    bdnz    .L_20968
    b       .L_20940
.L_2097C:
    blr

# Loads the 256 colours at r3 into the colours of the tile generator (TILE_COLORS), as palette r4.
# Each is 16 bits; its two bytes change places and go into the upper half of a word.
func    load_tile_colors
    slwi    r4, r4, 10
    addr    r10, TILE_COLORS
    add     r10, r10, r4
    addi    r10, r10, -4
    mr      r4, r3
    li      r0, 256
    mtctr   r0
.L_209A0:
    lhbrx   r0, 0, r4
    slwi    r0, r0, 16
    stwu    r0, 4(r10)
    addi    r4, r4, 2
    bdnz    .L_209A0
    blr

# Loads the r6 colours at r3 in the same way into palette r4, from colour 0 on, or from 128 if r5
# isn't 0.
func    copy_tile_colors
    slwi    r4, r4, 10
    cmpwi   r5, 0
    beq     .L_209C8
    addi    r4, r4, 512
.L_209C8:
    addr    r10, TILE_COLORS
    add     r10, r10, r4
    addi    r10, r10, -4
    mr      r4, r3
    mtctr   r6
.L_209E0:
    lhbrx   r0, 0, r4
    slwi    r0, r0, 16
    stwu    r0, 4(r10)
    addi    r4, r4, 2
    bdnz    .L_209E0
    blr

# Copies picture r3 of the list in the CROM (0xFFDE0004) into the layer at r4, in rows of 128
# bytes. The list gives the place of its tile numbers, with columns and rows in front, and the
# number of its tile set; where that set lies (tileset_places) is added to every number. Nothing
# calls it.
func    put_crom_picture
    li32    r5, 0xFFDE0004
    slwi    r0, r3, 3
    add     r5, r5, r0
    lwz     r7, 0(r5)
    lwz     r8, 4(r5)
    addr    r6, tileset_places
    slwi    r0, r8, 1
    lhzx    r8, r6, r0
    slwi    r8, r8, 4
    addi    r4, r4, -2
    addi    r7, r7, -2
    lhzu    r9, 2(r7)
    lhzu    r10, 2(r7)
.L_20A34:
    mr      r6, r4
    mtctr   r9
.L_20A3C:
    lhzu    r0, 2(r7)
    add     r0, r0, r8
    sthu    r0, 2(r6)
    bdnz    .L_20A3C
    addi    r4, r4, 128
    addic.  r10, r10, -1
    bne-    .L_20A34
    blr

# Works out the switches for debugging, debug_switches, in each frame. Switches 6 and 7 of the
# board (board_switches) together show the debug displays. With switch 7 on, start turns the debug
# mode on while guard is held, and the game stops; with switch 6 as well "DEBUG MODE" is shown.
# From then on start lets the game run for one frame, and guard, while start is held, ends the
# debug mode and wipes the words. While a player holds punch, kick, guard and start together the
# mode can't be turned on.
func    update_debug_switches
    enter
    stw     r29, 4(r1)
    stw     r30, 8(r1)
    stw     r31, 0xC(r1)
    getw    r31, debug_switches
    getw    r30, buttons_held
    getw    r29, buttons_pressed
    li32    r3, 0xF4BFFFFF
    and     r31, r31, r3
    getb    r3, board_switches
    btst    r3, 7
    beq     .L_20AB4
    btst    r3, 6
    beq     .L_20AB4
    oris    r31, r31, 0x40                  # debug displays
.L_20AB4:
    btst    r31, 29
    bne     .L_20B60
    li      r3, 0x710
    and     r4, r30, r3
    cmplw   r4, r3
    beq     .L_20BEC
    li32    r3, 0x70020
    and     r4, r30, r3
    cmplw   r4, r3
    beq     .L_20BEC
    btst    r30, 10
    beq     .L_20AF0
    btst    r29, 4
    bne     .L_20B04
.L_20AF0:
    btst    r30, 18
    beq     .L_20BEC
    btst    r29, 5
    bne     .L_20B04
    b       .L_20BEC
.L_20B04:
    getb    r3, board_switches
    btst    r3, 7
    beq     .L_20BEC
    btst    r3, 6
    beq     .L_20B54
    lis     r3, 0x6500
    or      r31, r31, r3
    print   debug_mode_text, 50, 0          # "DEBUG MODE"
    b       .L_20BEC
.L_20B54:
    lis     r3, 0x6500
    or      r31, r31, r3
    b       .L_20BEC
.L_20B60:
    oris    r31, r31, 0x400                 # game stopped
    btst    r31, 23
    bne     .L_20BA8
    btst    r30, 4
    beq     .L_20B7C
    btst    r29, 10
    bne     .L_20BA8
.L_20B7C:
    btst    r30, 5
    beq     .L_20B8C
    btst    r29, 18
    bne     .L_20BA8
.L_20B8C:
    btst    r29, 4
    bne     .L_20B9C
    btst    r29, 5
    beq     .L_20BEC
.L_20B9C:
    rlwinm  r31, r31, 0, ~0x4000000         # game stopped
    oris    r31, r31, 0x200
    b       .L_20BEC
.L_20BA8:
    rlwinm  r31, r31, 0, ~0x800000
    rlwinm  r31, r31, 0, ~0x20000000
    oris    r31, r31, 0x800
    rlwinm  r31, r31, 0, ~0x4000000         # game stopped
    oris    r31, r31, 0x200
    print   spaces_10_text, 50, 0           # "          "
    b       .L_20BEC
.L_20BEC:
    putw    r31, debug_switches
    lwz     r31, 0xC(r1)
    lwz     r30, 8(r1)
    lwz     r29, 4(r1)
    return

# Reads the switches on the board, the buttons and the analogue inputs, and gives each of the two
# "entry" objects the buttons of its player, held and just pressed. If the test button was
# pressed, goes to the test mode, or back from its debug screens (32 and up) to the attract mode.
func    read_inputs
    enter
    bl      read_switches
    bl      read_buttons
    bl      read_adc
    getw    r3, entry1_ptr
    getw    r4, entry2_ptr
    getw    r5, buttons_held
    getw    r6, buttons_pressed
    rlwinm  r0, r5, 24, 0xFF
    stb     r0, 0x54(r3)
    rlwinm  r0, r6, 24, 0xFF
    stb     r0, 0x55(r3)
    rlwinm  r0, r5, 16, 0xFF
    stb     r0, 0x54(r4)
    rlwinm  r0, r6, 16, 0xFF
    stb     r0, 0x55(r4)
    getw    r3, game_flags
    btst    r3, 1
    beq     .L_20CC0
    getw    r10, main_mode_mask
    andi.   r0, r10, 0xC00                  # TEST_INT, TEST_DSP
    bne     .L_20C98
    setb    mode_request, 20                # TEST_INT
    b       .L_20CB4
.L_20C98:
    getb    r10, sub_mode_request
    cmpwi   r10, 32
    blt     .L_20CB4
    setb    mode_request, 2                 # ADV_INT
.L_20CB4:
    rlwinm  r3, r3, 0, ~0x2
    putw    r3, game_flags
.L_20CC0:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# WESTERN: effects of the stage, ended by 0; each number is the effect's plus 1.
# Used by find_effect_list.
entry   western_effects
    .byte   9, 8, 6, 5, 4, 1, 2, 3, 7, 11, 13, 14, 16, 18, 19, 20
    .byte   21, 28, 29, 30, 31, 32, 42, 43, 0

# ROOM_00: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   room_00_effects
    .byte   9, 8, 6, 5, 4, 1, 2, 3, 11, 12, 13, 14, 16, 18, 19, 20
    .byte   21, 28, 29, 30, 31, 32, 43, 0

# FURNACE: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   furnace_effects
    .byte   9, 8, 6, 5, 4, 1, 2, 3, 10, 11, 13, 14, 16, 18, 19, 21
    .byte   23, 28, 29, 30, 31, 32, 43, 0

# STORE: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   store_effects
    .byte   9, 8, 6, 5, 4, 1, 2, 3, 11, 13, 14, 16, 18, 19, 20, 22
    .byte   21, 27, 28, 29, 30, 31, 32, 43, 0

# DAM: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   dam_effects
    .byte   9, 8, 6, 5, 4, 1, 2, 3, 11, 13, 14, 16, 18, 19, 21, 24
    .byte   26, 28, 29, 30, 31, 32, 43, 0

# AC_CARRIER: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   ac_carrier_effects
    .byte   9, 8, 6, 5, 4, 1, 2, 3, 11, 13, 14, 16, 18, 19, 20, 21
    .byte   27, 28, 29, 30, 31, 32, 43, 0

# GREAT_BM: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   great_bm_effects
    .byte   9, 8, 6, 5, 4, 1, 2, 3, 11, 13, 14, 16, 18, 19, 20, 21
    .byte   28, 29, 30, 31, 32, 33, 43, 44, 0

# MUSEUM: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   museum_effects
    .byte   9, 8, 6, 5, 4, 1, 2, 3, 11, 13, 14, 16, 18, 19, 20, 21
    .byte   28, 29, 30, 31, 32, 36, 43, 0

# HANGAR: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   hangar_effects
    .byte   9, 8, 6, 5, 4, 1, 2, 3, 11, 13, 14, 16, 18, 19, 20, 21
    .byte   28, 29, 30, 31, 32, 27, 43, 0

# CAPSULE: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   capsule_effects
    .byte   9, 8, 6, 5, 4, 1, 2, 3, 11, 13, 14, 16, 18, 19, 20, 21
    .byte   28, 29, 30, 31, 32, 43, 0

# TOWER, BUILDING: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   tower_effects
    .byte   9, 8, 6, 5, 4, 1, 2, 3, 11, 13, 14, 16, 18, 19, 21, 28
    .byte   29, 30, 31, 32, 43, 0

# FINISH00: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   finish00_effects
    .byte   17, 0

# FINISH01: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   finish01_effects
    .byte   15, 0

# FINISH02: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   finish02_effects
    .byte   25, 0

# FINISH03: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   finish03_effects
    .byte   34, 0

# FINISH04: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   finish04_effects
    .byte   35, 0

# FINISH05: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   finish05_effects
    .byte   37, 0

# ADV_SQUARE: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   adv_square_effects
    .byte   38, 0

# ADV_TOWER: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   adv_tower_effects
    .byte   39, 0

# ADV_DAM: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   adv_dam_effects
    .byte   40, 0

# ADV_BM: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   adv_bm_effects
    .byte   41, 0

# ADV_SQUARE2: effects of the stage, ended by 0; each number is the effect's plus 1.
entry   adv_square2_effects
    .byte   38, 0

# TEST, ADV_TOWER2, ADV_DAM2, SELECT: effects of the stage, ended by 0; each number is the effect's
# plus 1.
entry   no_stage_effects
    .space  2

# The button words: held, just pressed, just let go.
# Used by fill_pad_record.
entry   pad_words
    .4byte  buttons_held, buttons_pressed, buttons_released, 0

# Where each of them goes in a pad record.
# Used by fill_pad_record.
entry   pad_fields
    .4byte  0, 8, 12, 0

# The bits of a pad record.
# Used by fill_pad_record.
entry   pad_bits
    .4byte  0x00000001, 0x00000002, 0x00000010, 0x00000020, 0x00000040, 0x00000080, 0x00000100
        .4byte  0x00000200, 0x00000400, 0x00000800, 0x00000000

# Where player 1 has these bits in the button words.
# Used by read_pads.
entry   pad_masks_1
    .4byte  0x00000001, 0x00000010, 0x00000100, 0x00000200, 0x00000400, 0x00000800, 0x00001000
        .4byte  0x00002000, 0x00004000, 0x00008000, 0x00000000

# And for player 2.
# Used by read_pads.
entry   pad_masks_2
    .4byte  0x00000002, 0x00000020, 0x00010000, 0x00020000, 0x00040000, 0x00080000, 0x00100000
        .4byte  0x00200000, 0x00400000, 0x00800000, 0x00000000

# The letters of the narrow font, for a test.
# Used by write_font_test.
entry   font_test_text
    .byte   1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24
        .byte   25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46
        .byte   47, 32, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68
        .byte   69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90
        .byte   91, 92, 93, 94, 95, 0

string  test_text_8, "TEST"
    .asciz  ""
    .asciz  ""
    .asciz  ""

entry   test_tiles
    .2byte  8, 4, 0, 0, 65, 66, 67, 68, 69, 70, 71, 72
    .2byte  73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84
    .2byte  85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96
    .2byte  0, 0, 0, 0, 0, 0, 0, 0

entry   int_step
    .4byte  32

entry   float_step
    .float  20.0

entry   unused_after_float_step
    .space  8

entry   win_config_font
    .space  4

entry   win_config_color_0
    .4byte  7

entry   win_config_color_1
    .space  4

entry   sound_window_name
    .space  4

entry   loc_or_pol_num
    .space  4

entry   tex_num
    .space  4

entry   buf_or_map_num
    .space  4

entry   light_changed_flags
    .4byte  0x7000000

entry   pos_unit
    .space  4
