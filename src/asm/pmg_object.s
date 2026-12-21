/* FUNC 0x6508 0xB34 */
/* DATA 0x110A7C */
# Display list: models
#
# How a model gets into the picture. What the graphics board draws in a frame is a tree of nodes
# of ten words in its memory: a kind, where the textures lie, the number of a matrix or a place,
# and a pointer to a model, to another node or to a list of models. There is room for 800 nodes
# (from word 0x800B40) and for matrices of twelve words (from word 0x802A80). The routines here
# fill them in: a model with the current matrix, models that share one, lists, and the node that
# begins a new group with light, fog or priority of its own.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Draws r4 models with the matrix of the open node. r3 = their numbers; they are replaced by the
# models' words from model_addresses, with the bytes turned round, and these go on the node's
# list. Each model's entry in the table at model_poly_counts, if there is one, is added to
# poly_count.
func    pmg_draw_models_in_node
    cmpwi   r4, 0
    beqlr
    push    r16, r17, r18, r19
    mr      r16, r3
    mr      r17, r4
    mr      r18, r16
    mr      r19, r17
    addr    r4, model_addresses
.L_653C:
    lwz     r3, 0(r18)
    slwi    r3, r3, 2
    .ifndef FVIPERS2O
    getw    r2, model_poly_counts
    cmpwi   r2, -1
    beq     .L_6574
    lwzx    r0, r2, r3
    addr    r2, poly_count
    lwz     r2, 0(r2)
    add     r0, r0, r2
    addr    r2, poly_count
    stw     r0, 0(r2)
    .endif
.L_6574:
    lwzx    r3, r3, r4
    stwbrx  r3, 0, r18
    addi    r18, r18, 4
    addic.  r19, r19, -1
    bne-    .L_653C
    getw    r4, pmg_depth
    addr    r2, pmg_list_last
    stwx    r3, r2, r4
    addr    r2, pmg_next_list
    add     r4, r2, r4
    lwz     r6, 0(r4)
    getw    r0, pmg_ram, r2
    rlwinm  r2, r6, 2, 0xFDFFFFFF
    add     r2, r2, r0
    mr      r10, r16
    mr      r9, r17
.L_65C4:
    lwz     r0, 0(r10)
    stw     r0, 0(r2)
    addi    r10, r10, 4
    addi    r2, r2, 4
    addic.  r9, r9, -1
    bne     .L_65C4
    add     r6, r6, r17
    stw     r6, 0(r4)
    pop     r16, r17, r18, r19
    blr

# Draws a ready node, the ten words at r3, with the matrix of the open node. Nothing calls it.
func    pmg_draw_node
    getw    r6, pmg_next_node
    getw    r0, pmg_ram, r2
    rlwinm  r5, r6, 2, 0xFDFFFFFF
    add     r5, r5, r0
    li      r4, 0
    lwz     r2, 0(r3)
    stwbrx  r2, r5, r4
    addi    r4, r4, 4
    li      r0, 9
    mtctr   r0
.L_662C:
    lwzu    r2, 4(r3)
    stwbrx  r2, r5, r4
    addi    r4, r4, 4
    bdnz    .L_662C
    addi    r3, r6, 10
    putw    r3, pmg_next_node
    mr      r3, r6
    b       pmg_add_to_list

# Draws a ready node, the ten words at r3, at the place of the current matrix but not turned: it
# goes below a node of kind 22, which has x, y and z in it. Nothing calls it.
func    pmg_draw_node_moved
    enter
    getw    r6, pmg_next_node
    getw    r0, pmg_ram, r2
    rlwinm  r5, r6, 2, 0xFDFFFFFF
    add     r5, r5, r0
    li      r4, 0
    lwz     r2, 0(r3)
    stwbrx  r2, r5, r4
    addi    r4, r4, 4
    li      r0, 9
    mtctr   r0
.L_668C:
    lwzu    r2, 4(r3)
    stwbrx  r2, r5, r4
    addi    r4, r4, 4
    bdnz    .L_668C
    mr      r4, r6
    addi    r6, r6, 10
    putw    r6, pmg_next_node
    getw    r0, pmg_ram, r2
    rlwinm  r5, r6, 2, 0xFDFFFFFF
    add     r5, r5, r0
    li      r3, 22
    addi    r0, r5, 0
    stwbrx  r3, 0, r0
    li      r0, 0
    getw    r3, pmg_node_scale
    putw    r0, pmg_node_scale
    addi    r0, r5, 4
    stwbrx  r3, 0, r0
    getw    r3, texture_offset
    rlwinm  r0, r3, 0, ~0x8000
    putw    r0, texture_offset
    addi    r0, r5, 8
    stwbrx  r3, 0, r0
    getw    r0, pmg_color_table, r2
    getw    r3, pmg_matrix_no
    or      r3, r3, r0
    addi    r0, r5, 12
    stwbrx  r3, 0, r0
    addi    r1, r1, -16
    mr      r3, r1
    stfs    f29, 0(r3)
    stfs    f30, 4(r3)
    stfs    f31, 8(r3)
    addi    r0, r5, 16
    lwz     r2, 0(r3)
    stwbrx  r2, 0, r0
    addi    r0, r5, 20
    lwz     r2, 4(r3)
    stwbrx  r2, 0, r0
    addi    r0, r5, 24
    lwz     r2, 8(r3)
    stwbrx  r2, 0, r0
    addi    r1, r1, 16
    addi    r0, r5, 28
    stwbrx  r4, 0, r0
    addi    r3, r6, 10
    putw    r3, pmg_next_node
    mr      r3, r6
    bl      pmg_add_to_list
    return

# Draws a ready node, the ten words at r3, with the current matrix: it goes below a node of kind
# 6, which has the number of a matrix in it. The models whose points are computed each frame are
# drawn like this.
func    pmg_draw_node_matrix
    enter
    mfctr   r0
    stw     r0, 4(r1)
    getw    r6, pmg_next_node
    getw    r0, pmg_ram, r2
    rlwinm  r5, r6, 2, 0xFDFFFFFF
    add     r5, r5, r0
    li      r4, 0
    lwz     r2, 0(r3)
    stwbrx  r2, r5, r4
    addi    r4, r4, 4
    li      r0, 9
    mtctr   r0
.L_67C8:
    lwzu    r2, 4(r3)
    stwbrx  r2, r5, r4
    addi    r4, r4, 4
    bdnz    .L_67C8
    mr      r4, r6
    addi    r6, r6, 10
    putw    r6, pmg_next_node
    getw    r0, pmg_ram, r2
    rlwinm  r5, r6, 2, 0xFDFFFFFF
    add     r5, r5, r0
    li      r3, 6
    addi    r0, r5, 0
    stwbrx  r3, 0, r0
    li      r0, 0
    getw    r3, pmg_node_scale
    putw    r0, pmg_node_scale
    addi    r0, r5, 4
    stwbrx  r3, 0, r0
    getw    r3, texture_offset
    rlwinm  r0, r3, 0, ~0x8000
    putw    r0, texture_offset
    addi    r0, r5, 8
    stwbrx  r3, 0, r0
    getw    r0, pmg_color_table, r2
    getw    r3, pmg_matrix_no
    or      r3, r3, r0
    addi    r0, r5, 12
    stwbrx  r3, 0, r0
    li      r3, 0
    addi    r0, r5, 16
    stwbrx  r3, 0, r0
    addi    r0, r5, 20
    stwbrx  r3, 0, r0
    addi    r0, r5, 24
    stwbrx  r3, 0, r0
    addi    r0, r5, 28
    stwbrx  r4, 0, r0
    getw    r3, pmg_matrix_no
    addi    r4, r3, 1
    putw    r4, pmg_matrix_no
    bl      pmg_store_matrix
    addi    r3, r6, 10
    putw    r3, pmg_next_node
    mr      r3, r6
    bl      pmg_add_to_list
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Draws model r3 with the matrix of the open node: takes its word from model_addresses, adds its
# entry in the table at model_poly_counts, if there is one, to poly_count, and runs on into
# pmg_add_to_list. Nothing calls it.
func    pmg_draw_model_in_node
    slwi    r3, r3, 2
    .ifndef FVIPERS2O
    getw    r2, model_poly_counts
    cmpwi   r2, -1
    beq     .L_68F4
    lwzx    r0, r2, r3
    addr    r2, poly_count
    lwz     r2, 0(r2)
    add     r0, r0, r2
    addr    r2, poly_count
    stw     r0, 0(r2)
    .endif
.L_68F4:
    addr    r4, model_addresses
    lwzx    r3, r3, r4

# Puts the word r3, a pointer to a model or a node, on the list of the open node and keeps it as
# the last one (pmg_list_last).
func    pmg_add_to_list
    getw    r4, pmg_depth
    addr    r2, pmg_list_last
    stwx    r3, r2, r4
    addr    r2, pmg_next_list
    add     r4, r2, r4
    lwz     r6, 0(r4)
    getw    r0, pmg_ram, r2
    addi    r2, r6, 0
    rlwinm  r2, r2, 2, 0xFDFFFFFF
    stwbrx  r3, r2, r0
    addi    r6, r6, 1
    stw     r6, 0(r4)
    blr

# Ends the list of the open node: its last word gets bit 25, the end mark. If the list is empty
# the word 0x3040000 is put on it.
func    pmg_end_list
    getw    r4, pmg_depth
    addr    r2, pmg_list_last
    lwzx    r3, r2, r4
    cmpwi   r3, 0
    bne     .L_6968
    .ifdef FVIPERS2O
    lis     r3, 0x303
    .else
    lis     r3, 0x304
    .endif
    b       pmg_add_to_list
.L_6968:
    addr    r2, pmg_next_list
    lwzx    r6, r2, r4
    addi    r6, r6, -1
    oris    r3, r3, 0x200
    getw    r0, pmg_ram, r2
    addi    r2, r6, 0
    rlwinm  r2, r2, 2, 0xFDFFFFFF
    stwbrx  r3, r2, r0
    blr

# Fills all 800 nodes of the display list, from word 0x800B40 on, with the empty one at
# empty_node. The first one is the next to be used again (pmg_next_node).
func    pmg_clear_nodes
    addi    r1, r1, -48
    mr      r5, r1
    addr    r3, empty_node
    mr      r2, r3
    mr      r10, r5
    li      r9, 10
.L_69B0:
    lwz     r0, 0(r2)
    stwbrx  r0, 0, r10
    addi    r2, r2, 4
    addi    r10, r10, 4
    addic.  r9, r9, -1
    bne     .L_69B0
    li32    r10, 0x800B40
    putw    r10, pmg_next_node
    li32    r6, 0x800B40
    li32    r4, 0x802A76
.L_69E8:
    getw    r0, pmg_ram, r2
    rlwinm  r2, r6, 2, 0xFDFFFFFF
    add     r2, r2, r0
    mr      r10, r5
    li      r9, 10
.L_6A00:
    lwz     r0, 0(r10)
    stw     r0, 0(r2)
    addi    r10, r10, 4
    addi    r2, r2, 4
    addic.  r9, r9, -1
    bne     .L_6A00
    addi    r6, r6, 10
    cmpw    r6, r4
    ble-    .L_69E8
    addi    r1, r1, 48
    blr

# Draws model r3 at the place of the current matrix but not turned: with a node of kind 22, which
# has x, y and z in it. Nothing calls it.
func    pmg_draw_model_moved
    slwi    r3, r3, 2
    .ifndef FVIPERS2O
    getw    r2, model_poly_counts
    cmpwi   r2, -1
    beq     .L_6A60
    lwzx    r0, r2, r3
    addr    r2, poly_count
    lwz     r2, 0(r2)
    add     r0, r0, r2
    addr    r2, poly_count
    stw     r0, 0(r2)
    .endif
.L_6A60:
    addr    r4, model_addresses
    lwzx    r4, r4, r3
    getw    r6, pmg_next_node
    getw    r0, pmg_ram, r2
    rlwinm  r5, r6, 2, 0xFDFFFFFF
    add     r5, r5, r0
    li      r3, 22
    addi    r0, r5, 0
    stwbrx  r3, 0, r0
    li      r0, 0
    getw    r3, pmg_node_scale
    putw    r0, pmg_node_scale
    addi    r0, r5, 4
    stwbrx  r3, 0, r0
    getw    r3, texture_offset
    rlwinm  r0, r3, 0, ~0x8000
    putw    r0, texture_offset
    addi    r0, r5, 8
    stwbrx  r3, 0, r0
    getw    r0, pmg_color_table, r2
    getw    r3, pmg_matrix_no
    or      r3, r3, r0
    addi    r0, r5, 12
    stwbrx  r3, 0, r0
    addi    r1, r1, -16
    mr      r3, r1
    stfs    f29, 0(r3)
    stfs    f30, 4(r3)
    stfs    f31, 8(r3)
    addi    r0, r5, 16
    lwz     r2, 0(r3)
    stwbrx  r2, 0, r0
    addi    r0, r5, 20
    lwz     r2, 4(r3)
    stwbrx  r2, 0, r0
    addi    r0, r5, 24
    lwz     r2, 8(r3)
    stwbrx  r2, 0, r0
    addi    r1, r1, 16
    addi    r0, r5, 28
    stwbrx  r4, 0, r0
    addi    r3, r6, 10
    putw    r3, pmg_next_node
    mr      r3, r6
    b       pmg_add_to_list

# Draws model r3 with the current matrix: with a node of kind 6, which has the number of a matrix
# in it.
func    pmg_draw_model
    enter
    slwi    r3, r3, 2
    .ifndef FVIPERS2O
    getw    r2, model_poly_counts
    cmpwi   r2, -1
    beq     .L_6B7C
    lwzx    r0, r2, r3
    addr    r2, poly_count
    lwz     r2, 0(r2)
    add     r0, r0, r2
    addr    r2, poly_count
    stw     r0, 0(r2)
    .endif
.L_6B7C:
    addr    r4, model_addresses
    lwzx    r4, r4, r3
    getw    r6, pmg_next_node
    getw    r0, pmg_ram, r2
    rlwinm  r5, r6, 2, 0xFDFFFFFF
    add     r5, r5, r0
    li      r3, 6
    addi    r0, r5, 0
    stwbrx  r3, 0, r0
    li      r0, 0
    getw    r3, pmg_node_scale
    putw    r0, pmg_node_scale
    addi    r0, r5, 4
    stwbrx  r3, 0, r0
    getw    r3, texture_offset
    rlwinm  r0, r3, 0, ~0x8000
    putw    r0, texture_offset
    addi    r0, r5, 8
    stwbrx  r3, 0, r0
    getw    r0, pmg_color_table, r2
    getw    r3, pmg_matrix_no
    or      r3, r3, r0
    addi    r0, r5, 12
    stwbrx  r3, 0, r0
    li      r3, 0
    addi    r0, r5, 16
    stwbrx  r3, 0, r0
    addi    r0, r5, 20
    stwbrx  r3, 0, r0
    addi    r0, r5, 24
    stwbrx  r3, 0, r0
    addi    r0, r5, 28
    stwbrx  r4, 0, r0
    getw    r3, pmg_matrix_no
    addi    r4, r3, 1
    putw    r4, pmg_matrix_no
    bl      pmg_store_matrix
    addi    r3, r6, 10
    putw    r3, pmg_next_node
    mr      r3, r6
    bl      pmg_add_to_list
    return

# Opens a node below the open one, with the current matrix and a list of its own, for everything
# drawn until pmg_close_group. Nothing calls it.
func    pmg_open_group
    enter
    getw    r3, pmg_next_node
    bl      pmg_add_to_list
    getw    r6, pmg_next_node
    getw    r0, pmg_ram, r2
    rlwinm  r5, r6, 2, 0xFDFFFFFF
    add     r5, r5, r0
    getw    r3, pmg_depth
    addi    r3, r3, 4
    putw    r3, pmg_depth
    addr    r4, pmg_list_last
    li      r2, 0
    stwx    r2, r3, r4
    addr    r4, pmg_next_list
    lwzx    r3, r3, r4
    oris    r3, r3, 0x400
    addi    r0, r5, 28
    stwbrx  r3, 0, r0
    li      r3, 6
    addi    r0, r5, 0
    stwbrx  r3, 0, r0
    getw    r3, pmg_scale_sp
    lwz     r4, 0(r3)
    getw    r2, pmg_node_scale
    btst    r2, 0
    beq     .L_6CFC
    getw    r4, pmg_scale
.L_6CFC:
    stwu    r4, 4(r3)
    putw    r3, pmg_scale_sp
    li      r0, 0
    getw    r3, pmg_node_scale
    putw    r0, pmg_node_scale
    addi    r0, r5, 4
    stwbrx  r3, 0, r0
    getw    r3, texture_offset
    rlwinm  r0, r3, 0, ~0x8000
    putw    r0, texture_offset
    addi    r0, r5, 8
    stwbrx  r3, 0, r0
    getw    r0, pmg_color_table, r2
    getw    r3, pmg_matrix_no
    or      r3, r3, r0
    addi    r0, r5, 12
    stwbrx  r3, 0, r0
    li      r3, 0
    addi    r0, r5, 16
    stwbrx  r3, 0, r0
    addi    r0, r5, 20
    stwbrx  r3, 0, r0
    addi    r0, r5, 24
    stwbrx  r3, 0, r0
    getw    r3, pmg_matrix_no
    addi    r4, r3, 1
    putw    r4, pmg_matrix_no
    bl      pmg_store_matrix
    addi    r6, r6, 10
    putw    r6, pmg_next_node
    return

# Closes the node of pmg_open_group: ends its list and goes back to the list above and to the word
# 1 that nodes had there (pmg_scale, pmg_node_scale). Nothing calls it.
func    pmg_close_group
    enter
    bl      pmg_end_list
    getw    r3, pmg_depth
    addi    r3, r3, -4
    putw    r3, pmg_depth
    getw    r4, pmg_scale_sp
    lwzu    r3, -4(r4)
    putw    r3, pmg_scale
    putw    r4, pmg_scale_sp
    rlwinm  r3, r3, 0, ~0x2
    ori     r3, r3, 0x1
    putw    r3, pmg_node_scale
    return

# Writes the current matrix as number r3 into the matrices of the display list, mirrored:
# everything that has to do with z once changes its sign. Nothing calls it.
func    pmg_store_matrix_mirrored
    mulli   r3, r3, 12
    li32    r4, 0x802A80
    add     r3, r3, r4
    addi    r1, r1, -48
    mr      r4, r1
    stfs    f29, 0(r4)
    stfs    f30, 4(r4)
    fneg    f0, f31
    stfs    f0, 8(r4)
    stfs    f20, 0xC(r4)
    stfs    f23, 0x10(r4)
    fneg    f0, f26
    stfs    f0, 0x14(r4)
    stfs    f21, 0x18(r4)
    stfs    f24, 0x1C(r4)
    fneg    f0, f27
    stfs    f0, 0x20(r4)
    fneg    f0, f22
    stfs    f0, 0x24(r4)
    fneg    f0, f25
    stfs    f0, 0x28(r4)
    stfs    f28, 0x2C(r4)
    getw    r0, pmg_ram, r2
    rlwinm  r2, r3, 2, 0xFDFFFFFF
    add     r2, r2, r0
    mr      r10, r4
    li      r9, 12
.L_6E80:
    lwz     r0, 0(r10)
    stwbrx  r0, 0, r2
    addi    r10, r10, 4
    addi    r2, r2, 4
    addic.  r9, r9, -1
    bne     .L_6E80
    addi    r1, r1, 48
    blr

# Writes the current matrix as number r3 into the matrices of the display list, which start at
# word 0x802A80: twelve floats with their bytes turned round, first the place.
func    pmg_store_matrix
    mulli   r3, r3, 12
    li32    r4, 0x802A80
    add     r3, r3, r4
    addi    r1, r1, -48
    mr      r4, r1
    stfs    f29, 0(r4)
    stfs    f30, 4(r4)
    stfs    f31, 8(r4)
    stfs    f20, 0xC(r4)
    stfs    f23, 0x10(r4)
    stfs    f26, 0x14(r4)
    stfs    f21, 0x18(r4)
    stfs    f24, 0x1C(r4)
    stfs    f27, 0x20(r4)
    stfs    f22, 0x24(r4)
    stfs    f25, 0x28(r4)
    stfs    f28, 0x2C(r4)
    getw    r0, pmg_ram, r2
    rlwinm  r2, r3, 2, 0xFDFFFFFF
    add     r2, r2, r0
    mr      r10, r4
    li      r9, 12
.L_6F00:
    lwz     r0, 0(r10)
    stwbrx  r0, 0, r2
    addi    r10, r10, 4
    addi    r2, r2, 4
    addic.  r9, r9, -1
    bne     .L_6F00
    addi    r1, r1, 48
    blr

# The same as pmg_store_matrix_mirrored without the place: only the nine floats that turn. Nothing
# calls it.
func    pmg_store_rot_mirrored
    mulli   r3, r3, 12
    li32    r4, 0x802A83
    add     r3, r3, r4
    addi    r1, r1, -48
    mr      r4, r1
    stfs    f20, 0xC(r4)
    stfs    f23, 0x10(r4)
    fneg    f0, f26
    stfs    f0, 0x14(r4)
    stfs    f21, 0x18(r4)
    stfs    f24, 0x1C(r4)
    fneg    f0, f27
    stfs    f0, 0x20(r4)
    fneg    f0, f22
    stfs    f0, 0x24(r4)
    fneg    f0, f25
    stfs    f0, 0x28(r4)
    stfs    f28, 0x2C(r4)
    addi    r4, r4, 12
    getw    r0, pmg_ram, r2
    rlwinm  r2, r3, 2, 0xFDFFFFFF
    add     r2, r2, r0
    mr      r10, r4
    li      r9, 9
.L_6F88:
    lwz     r0, 0(r10)
    stwbrx  r0, 0, r2
    addi    r10, r10, 4
    addi    r2, r2, 4
    addic.  r9, r9, -1
    bne     .L_6F88
    addi    r1, r1, 48
    blr

# The same as pmg_store_matrix without the place: only the nine floats that turn.
func    pmg_store_rot
    mulli   r3, r3, 12
    li32    r4, 0x802A83
    add     r3, r3, r4
    addi    r1, r1, -48
    mr      r4, r1
    stfs    f20, 0xC(r4)
    stfs    f23, 0x10(r4)
    stfs    f26, 0x14(r4)
    stfs    f21, 0x18(r4)
    stfs    f24, 0x1C(r4)
    stfs    f27, 0x20(r4)
    stfs    f22, 0x24(r4)
    stfs    f25, 0x28(r4)
    stfs    f28, 0x2C(r4)
    addi    r4, r4, 12
    getw    r0, pmg_ram, r2
    rlwinm  r2, r3, 2, 0xFDFFFFFF
    add     r2, r2, r0
    mr      r10, r4
    li      r9, 9
.L_7000:
    lwz     r0, 0(r10)
    stwbrx  r0, 0, r2
    addi    r10, r10, 4
    addi    r2, r2, 4
    addic.  r9, r9, -1
    bne     .L_7000
    addi    r1, r1, 48
    blr

# Returns the number that the next matrix of the display list gets (pmg_matrix_no). Nothing calls
# it.
func    pmg_next_matrix
    getw    r3, pmg_matrix_no
    blr

# Goes on to pmg_store_matrix with the same r3. Nothing calls it.
func    pmg_store_matrix_jump
    mr      r3, r3
    b       pmg_store_matrix

# Goes on to pmg_store_rot with the same r3. Nothing calls it.
func    pmg_store_rot_jump
    mr      r3, r3
    b       pmg_store_rot

# ---- constants and tables --------------------------------------------------------------

    .data

# The empty node.
# Used by pmg_clear_nodes.
entry   empty_node
    .4byte  6, 0, 0, 0, 0, 0, 0
    .2byte  1024, 0, 256, 0, 32767, 32767
    .float  1.0, 0.0, 0.0, 0.0, 1.0, 0.0
    .float  0.0, 0.0, 1.0, 0.0, 0.0, 0.0
    .byte   77, 51, 50, 0
    .4byte  rtc_is_broken_down_text, battery_voltage_is_less_text, battery_voltage_is_less_text_2
