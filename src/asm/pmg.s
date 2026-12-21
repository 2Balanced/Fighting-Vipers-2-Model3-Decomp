/* FUNC 0x498C 0xDF0 */
/* DATA 0x11094C */
# Display list: frame, views and lights
#
# This is the display library, PMG in its own error messages. Its state (pmg_flags and what
# follows) has the view, the window, the light, the fog; each change sets a flag, and the next
# node takes it over. The list of a frame is put together in RAM between pmg_begin_frame and
# pmg_end_frame, and then goes to the Real3D board by DMA. The table of the levels of detail says
# at which size the models of a group show.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Sets up the display library and its state.
func    pmg_init
    enter
    li      r10, 0
    putw    r10, pmg_frame_no
    addr    r10, display_list
    putw    r10, pmg_ram
    bl      mtx_push
    addr    r3, pmg_axes_mtx
    bl      mtx_load
    li      r3, 0
    bl      pmg_store_matrix
    bl      mtx_pop
    bl      pmg_send_lod_table
    bl      pmg_clear_nodes
    li32    r10, 0x804DA8
    putw    r10, pmg_lists
    li32    r10, 0x8058A8
    putw    r10, pmg_lists+4
    li32    r10, 0x805BA8
    putw    r10, pmg_lists+8
    li32    r10, 0x805CA8
    putw    r10, pmg_lists+12
    li32    r10, 0x805CE8
    putw    r10, pmg_lists+16
    li32    r10, 0x805D28
    putw    r10, pmg_lists+20
    li32    r10, 0x805D68
    putw    r10, pmg_lists+24
    li32    r10, 0x805DA8
    putw    r10, pmg_lists+28
    li32    r10, 0x805DA8
    putw    r10, pmg_lists+32
    li32    r10, 0x805DA8
    putw    r10, pmg_lists+36
    li32    r10, 0x805DA8
    putw    r10, pmg_lists+40
    li32    r10, 0x805DA8
    putw    r10, pmg_lists+44
    li32    r10, 0x805DA8
    putw    r10, pmg_lists+48
    li32    r10, 0x805DA8
    putw    r10, pmg_lists+52
    li32    r10, 0x805DA8
    putw    r10, pmg_lists+56
    li32    r10, 0x805DA8
    putw    r10, pmg_lists+60
    bl      pmg_init_viewport
    bl      pmg_set_defaults
    return

# Puts the library's state to its start values.
func    pmg_set_defaults
    enter
    bl      mtx_push
    bl      mtx_identity
    flag_on pmg_flags, 27
    flag_on pmg_flags, 25
    addr    r3, view_mtx
    bl      mtx_store
    bl      mtx_pop
    flag_off pmg_flags, 19
    li      r3, 0
    flag_on pmg_flags, 29
    putw    r3, view_bit_5
    li      r3, 0
    flag_on pmg_flags, 29
    putw    r3, view_priority
    li      r3, 0
    flag_on pmg_flags, 29
    putw    r3, view_bits_8_9
    li      r3, 0
    flag_on pmg_flags, 29
    putw    r3, view_bit_2
    li      r3, 0
    flag_on pmg_flags, 29
    putw    r3, view_bit_7
    li      r3, 0x4000
    flag_on pmg_flags, 28
    flag_off pmg_flags, 30
    putw    r3, view_angle
    getw    r3, tile_version
    btst    r3, 1
    beq     .L_4C84
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_0(0)
    getf    f3, pmg_set_defaults_window_right  # 638.0
    getf    f4, pmg_set_defaults_window_bottom  # 480.0
    flag_on pmg_flags, 28
    putf    f1, view_window_left
    putf    f2, view_window_top
    putf    f3, view_window_right
    putf    f4, view_window_bottom
    b       .L_4CD0
.L_4C84:
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_0(0)
    getf    f3, pmg_set_defaults_window_right_2  # 496.0
    getf    f4, pmg_set_defaults_window_bottom_2  # 384.0
    flag_on pmg_flags, 28
    putf    f1, view_window_left
    putf    f2, view_window_top
    putf    f3, view_window_right
    putf    f4, view_window_bottom
.L_4CD0:
    lfs     f1, FLT_1(0)
    flag_on pmg_flags, 26
    putf    f1, light_direct
    lfs     f1, FLT_1(0)
    getf    f2, light_dir_y_default         # -2.0
    lfs     f3, FLT_1(0)
    flag_on pmg_flags, 25
    putf    f1, light_dir_x
    putf    f2, light_dir_y
    putf    f3, light_dir_z
    lfs     f1, FLT_HALF(0)
    lfs     f2, FLT_1(0)
    flag_on pmg_flags, 24
    putf    f1, light_ambient
    putf    f2, fog_ambient
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_0(0)
    flag_on pmg_flags, 24
    putf    f1, view_word_70_low
    putf    f2, view_word_70_high
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_0(0)
    flag_on pmg_flags, 24
    putf    f1, fog_scroll_atten
    putf    f2, fog_scroll_density
    li      r3, 0
    li      r4, 0
    li      r5, 16
    li      r6, 16
    getf    f1, spot_x_default              # 200.0
    getf    f2, spot_y_default              # 200.0
    getf    f3, spot_start_default          # 0.125
    getf    f4, spot_extent_default         # 0.125
    flag_on pmg_flags, 24
    putw    r3, spot_color
    putw    r4, spot_fog_color
    putw    r5, spot_xsize
    putw    r6, spot_ysize
    putf    f1, spot_x
    putf    f2, spot_y
    putf    f3, spot_start
    putf    f4, spot_extent
    li      r3, 255
    li      r4, 255
    li      r5, 255
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r4, fog_g
    putw    r5, fog_b
    putf    f1, fog_density
    putf    f2, fog_atten
    putf    f3, fog_offset
    lis     r3, 0x2000
    putw    r3, pmg_color_table
    return

table   pmg_axes_mtx
    .float  0.0, 1.0, 0.0
    .float  0.0, 0.0, -1.0
    .float  -1.0, 0.0, 0.0
    .float  0.0, 0.0, 0.0

# Starts the display list of a frame.
func    pmg_begin_frame
    enter
    getw    r3, pmg_frame_no
    cmpwi   r3, 1
    beq     .L_4F18
    li      r10, 1
    putw    r10, pmg_frame_no
    addr    r10, display_list
    putw    r10, pmg_ram
    b       .L_4F34
.L_4F18:
    li      r10, 0
    putw    r10, pmg_frame_no
    addr    r10, display_list
    putw    r10, pmg_ram
.L_4F34:
    getw    r3, pmg_matrix_no
    putw    r3, pmg_old_next_matrix
    li      r10, 0
    putw    r10, pmg_depth
    li      r10, 1
    putw    r10, pmg_next_view
    li      r10, 33
    putw    r10, pmg_matrix_no
    lis     r10, 0x80
    putw    r10, pmg_next_viewport
    li32    r10, 0x800B40
    putw    r10, pmg_next_node
    li      r10, 0
    putw    r10, pmg_node_scale
    lfs     f10, FLT_1(0)
    putf    f10, pmg_scale_stack
    addr    r3, pmg_scale_stack
    putw    r3, pmg_scale_sp
    addr    r2, pmg_lists
    addr    r10, pmg_next_list
    mr      r2, r2
    mr      r10, r10
    li      r9, 16
.L_4FC8:
    lwz     r0, 0(r2)
    stw     r0, 0(r10)
    addi    r2, r2, 4
    addi    r10, r10, 4
    addic.  r9, r9, -1
    bne     .L_4FC8
    getw    r3, pmg_flags
    rlwinm  r3, r3, 0, 0x7FFFFFFF
    putw    r3, pmg_flags
    return

# Ends the frame: closes its last node, makes a list of what has to go to the Real3D board (nodes,
# matrices, changed levels of detail and so on), has the DMA unit copy it and tells the board to
# take it over. If one of the buffers has run over, it leaves the message at pmg_error_text and
# stops for ever.
func    pmg_end_frame
    enter
    getw    r3, pmg_flags
    btst    r3, 31
    bne     .L_5024
    bl      pmg_open_node
.L_5024:
    bl      pmg_close_node
    getw    r6, pmg_next_viewport
    addi    r6, r6, -58
    lis     r3, 0x100
    getw    r0, pmg_ram, r2
    addi    r2, r6, 1
    rlwinm  r2, r2, 2, 0xFDFFFFFF
    stwbrx  r3, r2, r0
    getw    r3, pmg_flags
    btst    r3, 19
    beq     .L_506C
    getw    r3, pmg_old_next_matrix
    putw    r3, pmg_matrix_no
.L_506C:
    bl      pmg_copy_begin
    lis     r4, 0x80
    getw    r3, pmg_next_viewport
    subf    r3, r4, r3
    bl      pmg_copy_add
    push    r16, r17, r18, r19
    getw    r3, pmg_frame_no
    addr    r16, pmg_lod_changed
    mulli   r3, r3, 32
    add     r16, r16, r3
    li      r17, 0
    li      r18, 32
.L_50B8:
    lwzx    r2, r16, r17
    cmpwi   r2, 0
    cntlzw  r3, r2
    bne     .L_50D8
    addi    r17, r17, 4
    cmpw    r17, r18
    bne     .L_50B8
    b       .L_50F0
.L_50D8:
    rlwnm   r2, r2, r3, 0x7FFFFFFF
    neg     r0, r3
    rlwnm   r2, r2, r0, 0xFFFFFFFF
    stwx    r2, r16, r17
    slwi    r0, r17, 3
    add     r3, r3, r0
.L_50F0:
    beq     .L_5164
    mr      r4, r3
    mulli   r3, r3, 32
    addr    r5, lod_table
    add     r5, r5, r3
    mulli   r3, r4, 8
    li32    r4, 0x800740
    add     r4, r4, r3
    push    r4
    getw    r0, pmg_ram, r2
    rlwinm  r2, r4, 2, 0xFDFFFFFF
    add     r2, r2, r0
    mr      r10, r5
    li      r9, 8
.L_5138:
    lwz     r0, 0(r10)
    stw     r0, 0(r2)
    addi    r10, r10, 4
    addi    r2, r2, 4
    addic.  r9, r9, -1
    bne     .L_5138
    pop     r4
    li      r3, 8
    bl      pmg_copy_add
    b       .L_50B8
.L_5164:
    pop     r16, r17, r18, r19
    li32    r4, 0x802A80
    getw    r3, pmg_next_view
    mulli   r3, r3, 12
    bl      pmg_copy_add
    li32    r4, 0x802C0C
    getw    r3, pmg_matrix_no
    addi    r3, r3, -33
    mulli   r3, r3, 12
    bl      pmg_copy_add
    li32    r4, 0x800B40
    getw    r3, pmg_next_node
    subf    r3, r4, r3
    bl      pmg_copy_add
    addr    r7, pmg_lists
    addr    r8, pmg_next_list
    li      r9, 16
.L_51D8:
    lwz     r4, 0(r7)
    addi    r7, r7, 4
    lwz     r3, 0(r8)
    addi    r8, r8, 4
    subf    r3, r4, r3
    bl      pmg_copy_add
    addic.  r9, r9, -1
    bne-    .L_51D8
    bl      pmg_copy_end
    li32    r3, 0x176A0
    getw    r4, pmg_ram
    add     r3, r3, r4
    bl      dma_run
    bl      dma_wait
    li      r3, 2
    ccall   real3d_flush
    getw    r3, pmg_next_viewport
    li32    r4, 0x800740
    cmpw    r3, r4
    ble     .L_5254
    addr    r3, pmg_error_too_many_text     # "PMG ERROR:TOO MANY VIEWPORT"
    putw    r3, pmg_error_text
.L_5250:
    b       .L_5250
.L_5254:
    getw    r3, pmg_next_node
    li32    r4, 0x802A80
    cmpw    r3, r4
    ble     .L_5280
    addr    r3, pmg_error_too_many_text_2   # "PMG ERROR:TOO MANY CULLING NODE"
    putw    r3, pmg_error_text
.L_527C:
    b       .L_527C
.L_5280:
    getw    r3, pmg_matrix_no
    li      r4, 750
    cmpw    r3, r4
    ble     .L_52A8
    addr    r3, pmg_error_too_many_text_3   # "PMG ERROR:TOO MANY MATRIX"
    putw    r3, pmg_error_text
.L_52A4:
    b       .L_52A4
.L_52A8:
    li32    r3, 0x17DD4
    getw    r4, pmg_ram
    add     r3, r3, r4
    getw    r4, pmg_copy_next
    cmpw    r4, r3
    ble     .L_52E0
    addr    r3, pmg_error_too_many_text_4   # "PMG ERROR:TOO MANY MEMCPY_SCRIPT"
    putw    r3, pmg_error_text
.L_52DC:
    b       .L_52DC
.L_52E0:
    addr    r7, pmg_next_list
    addr    r8, pmg_lists+4
    li      r9, 15
.L_52F4:
    lwz     r3, 0(r7)
    addi    r7, r7, 4
    lwz     r4, 0(r8)
    addi    r8, r8, 4
    push    r16, r17, r18, r19
    li      r16, 15
    subf    r16, r9, r16
    lwz     r17, -8(r8)
    subf    r18, r17, r3
    subf    r19, r17, r4
    pop     r16, r17, r18, r19
    cmpw    r3, r4
    ble     .L_535C
    addr    r3, pmg_error_too_many_text_5   # "PMG ERROR:TOO MANY SIBTBL_?"
    putw    r3, pmg_error_text
.L_5358:
    b       .L_5358
.L_535C:
    addic.  r9, r9, -1
    bne-    .L_52F4
    getw    r3, pmg_next_list+60
    li32    r4, 0x805DA8
    cmpw    r3, r4
    ble     .L_5390
    addr    r3, pmg_error_too_many_text_6   # "PMG ERROR:TOO MANY SIBTBL_15"
    putw    r3, pmg_error_text
.L_538C:
    b       .L_538C
.L_5390:
    return

# Starts a list of copies to the Real3D board.
func    pmg_copy_begin
    li32    r3, 0x176A0
    getw    r4, pmg_ram
    add     r3, r3, r4
    putw    r3, pmg_copy_next
    blr

# Adds a copy to the list.
func    pmg_copy_add
    cmpwi   r3, 0
    beq     .L_5418
    mr      r5, r4
    getw    r6, pmg_copy_next
    rlwinm  r4, r4, 0, ~0x800000
    slwi    r3, r3, 2
    slwi    r4, r4, 2
    slwi    r5, r5, 2
    oris    r3, r3, 0xC000
    getw    r2, pmg_ram
    add     r4, r4, r2
    oris    r5, r5, 0x8C00
    stwbrx  r3, 0, r6
    addi    r6, r6, 4
    stwbrx  r4, 0, r6
    addi    r6, r6, 4
    stwbrx  r5, 0, r6
    addi    r6, r6, 4
    putw    r6, pmg_copy_next
.L_5418:
    blr

# Puts the end mark after the list.
func    pmg_copy_end
    getw    r3, pmg_copy_next
    lis     r4, 0x9808
    stwbrx  r4, 0, r3
    addi    r3, r3, 4
    li      r4, 1
    stwbrx  r4, 0, r3
    addi    r3, r3, 4
    putw    r3, pmg_copy_next
    blr

# Puts the whole table of the levels of detail into the display list and marks its 128 entries as
# changed, so that pmg_end_frame sends them.
func    pmg_send_lod_table
    addr    r5, lod_table
    getw    r3, lod_count
    li32    r6, 0x800740
    getw    r0, pmg_ram, r2
    rlwinm  r2, r6, 2, 0xFDFFFFFF
    add     r2, r2, r0
    mr      r10, r5
    mr      r9, r3
.L_5478:
    lwz     r0, 0(r10)
    stw     r0, 0(r2)
    addi    r10, r10, 4
    addi    r2, r2, 4
    addic.  r9, r9, -1
    bne     .L_5478
    addr    r3, pmg_lod_changed
    addr    r4, pmg_lod_changed+32
    li      r6, 0
.L_54A4:
    rlwinm  r0, r6, 29, 0x1FFFFFFC
    lwzx    r2, r3, r0
    rlwnm   r2, r2, r6, 0xFFFFFFFF
    oris    r2, r2, 0x8000
    neg     r6, r6
    rlwnm   r2, r2, r6, 0xFFFFFFFF
    stwx    r2, r3, r0
    neg     r6, r6
    rlwinm  r0, r6, 29, 0x1FFFFFFC
    lwzx    r2, r4, r0
    rlwnm   r2, r2, r6, 0xFFFFFFFF
    oris    r2, r2, 0x8000
    neg     r6, r6
    rlwnm   r2, r2, r6, 0xFFFFFFFF
    stwx    r2, r4, r0
    neg     r6, r6
    addi    r6, r6, 1
    cmpwi   r6, 128
    blt-    .L_54A4
    blr

# Sets entry r3 of the table of the levels of detail: for four levels, the size at which one
# starts to show (f1, f3, f5, f7) and 1 / the range in which it fades in (up to f2, f4, f6, f8).
# Nothing calls it.
func    pmg_set_lod
    getf    f10, lod_least_range            # 1e-05
    lfs     f9, FLT_1(0)
    fsubs   f2, f2, f1
    fsubs   f0, f2, f10
    fsel    f2, f0, f2, f10
    fdivs   f2, f9, f2
    fsubs   f4, f4, f3
    fsubs   f0, f4, f10
    fsel    f4, f0, f4, f10
    fdivs   f4, f9, f4
    fsubs   f6, f6, f5
    fsubs   f0, f6, f10
    fsel    f6, f0, f6, f10
    fdivs   f6, f9, f6
    fsubs   f8, f8, f7
    fsubs   f0, f8, f10
    fsel    f8, f0, f8, f10
    fdivs   f8, f9, f8
    mr      r6, r3
    addr    r3, pmg_lod_changed
    rlwinm  r0, r6, 29, 0x1FFFFFFC
    lwzx    r2, r3, r0
    rlwnm   r2, r2, r6, 0xFFFFFFFF
    oris    r2, r2, 0x8000
    neg     r6, r6
    rlwnm   r2, r2, r6, 0xFFFFFFFF
    stwx    r2, r3, r0
    neg     r6, r6
    addr    r3, pmg_lod_changed+32
    rlwinm  r0, r6, 29, 0x1FFFFFFC
    lwzx    r2, r3, r0
    rlwnm   r2, r2, r6, 0xFFFFFFFF
    oris    r2, r2, 0x8000
    neg     r6, r6
    rlwnm   r2, r2, r6, 0xFFFFFFFF
    stwx    r2, r3, r0
    neg     r6, r6
    mulli   r6, r6, 32
    addr    r3, lod_table
    add     r3, r3, r6
    addi    r1, r1, -32
    mr      r4, r1
    stfs    f1, 0(r4)
    stfs    f2, 4(r4)
    stfs    f3, 8(r4)
    stfs    f4, 0xC(r4)
    stfs    f5, 0x10(r4)
    stfs    f6, 0x14(r4)
    stfs    f7, 0x18(r4)
    stfs    f8, 0x1C(r4)
    mr      r2, r4
    mr      r10, r3
    li      r9, 8
.L_55D8:
    lwz     r0, 0(r2)
    stwbrx  r0, 0, r10
    addi    r2, r2, 4
    addi    r10, r10, 4
    addic.  r9, r9, -1
    bne     .L_55D8
    addi    r1, r1, 32
    blr

# Puts entry r3 of that table into the display list. By a slip it takes 8 bytes for an entry and
# not 32 on the way to it. Nothing calls it.
func    pmg_send_lod
    mulli   r6, r3, 8
    addr    r4, lod_table
    add     r4, r4, r6
    li32    r3, 0x800740
    add     r3, r3, r6
    getw    r0, pmg_ram, r2
    rlwinm  r2, r3, 2, 0xFDFFFFFF
    add     r2, r2, r0
    mr      r10, r4
    li      r9, 8
.L_562C:
    lwz     r0, 0(r10)
    stw     r0, 0(r2)
    addi    r10, r10, 4
    addi    r2, r2, 4
    addic.  r9, r9, -1
    bne     .L_562C
    blr

# Pushes the library's state on its stack (top in pmg_stack_top). Stops for ever if the stack is
# full.
func    pmg_push_state
    push    r3
    mfctr   r0
    stw     r0, 4(r1)
    getw    r3, pmg_push_size
    addr    r2, pmg_stack_top
    lwz     r0, 0(r2)
    subf    r0, r3, r0
    cmpw    r0, r2
    blt     .L_56B8
    stw     r0, 0(r2)
    srwi    r3, r3, 2
    mtctr   r3
    mr      r3, r0
    addi    r3, r3, -4
    addr    r2, pmg_flags
    addi    r2, r2, -4
.L_5698:
    lwzu    r0, 4(r2)
    stwu    r0, 4(r3)
    bdnz    .L_5698
    lwz     r0, 4(r1)
    mtctr   r0
    pop     r3
    blr
.L_56B8:
    b       .L_56B8

# Takes the library's state back from its stack and opens a new node with it. Stops for ever if
# the stack is empty.
func    pmg_pop_state
    push    r3
    mfctr   r0
    stw     r0, 4(r1)
    mflr    r0
    stw     r0, 8(r1)
    addr    r2, pmg_stack_top
    lwz     r0, 0(r2)
    addr    r2, pmg_stack_end
    cmpw    r0, r2
    bgt     .L_5778
    getw    r3, pmg_state_size
    mtctr   r3
    getw    r3, pmg_stack_top
    addi    r3, r3, -4
    addr    r2, pmg_flags
    addi    r2, r2, -4
.L_5714:
    lwzu    r0, 4(r3)
    stwu    r0, 4(r2)
    bdnz    .L_5714
    addi    r3, r3, 4
    putw    r3, pmg_stack_top
    pmg_node
    lwz     r0, 8(r1)
    mtlr    r0
    lwz     r0, 4(r1)
    mtctr   r0
    pop     r3
    blr
.L_5778:
    b       .L_5778

# ---- constants and tables --------------------------------------------------------------

    .data

entry   pmg_set_defaults_window_right
    .float  638.0

entry   pmg_set_defaults_window_bottom
    .float  480.0

entry   pmg_set_defaults_window_right_2
    .float  496.0

entry   pmg_set_defaults_window_bottom_2
    .float  384.0

entry   light_dir_y_default
    .float  -2.0

entry   spot_x_default
    .float  200.0

entry   spot_y_default
    .float  200.0

entry   spot_start_default
    .float  0.125

entry   spot_extent_default
    .float  0.125

entry   lod_least_range
    .float  0.00001
