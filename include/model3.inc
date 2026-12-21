# Addresses of the Model 3 hardware, named for what this program does with them.
#
# The input board, the system registers and the sound port are byte registers, one to each
# 32-bit word. The tile generator, the DMA unit, the clock and the security board are
# little-endian: the program reaches them with lwbrx and stwbrx.

        .ifndef MODEL3_INC
        .set    MODEL3_INC, 1

# ---- inputs and outputs ------------------------------------------------------------------
        .set    IO_CONTROL, 0xFE040000          # bit 0: which half IO_SYSTEM shows; bits 4-7 go to the EEPROM
        .set    IO_SYSTEM, 0xFE040004           # coins, service, test, start; bit 5 with the other half: EEPROM data
        .set    IO_PLAYER1, 0xFE040008
        .set    IO_PLAYER2, 0xFE04000C
        .set    IO_SIGN, 0xFE040010             # bytes for the display board above the screen (src/asm/sign.s)
        .set    IO_OUTPUT, 0xFE040014           # coin counters
        .set    IO_SWITCHES, 0xFE040018
        .set    IO_SERIAL_MODE, 0xFE040020
        .set    IO_SERIAL_CONTROL, 0xFE040038
        .set    IO_ADC, 0xFE04003C              # eight channels, read one after the other

# ---- sound board -------------------------------------------------------------------------
        .set    SOUND_DATA, 0xFE080000
        .set    SOUND_CONTROL, 0xFE080004

# ---- battery RAM: 16 bits of data to each 32-bit word ---------------------------------------
        .set    BATTERY_RAM, 0xFE0C0000

# ---- system registers --------------------------------------------------------------------
        .set    SYS_00, 0xFE100000
        .set    SYS_04, 0xFE100004
        .set    SYS_CROM_BANK, 0xFE100008       # which 8 MB of CROM show at 0xFF000000
        .set    SYS_TAP_OUT, 0xFE10000C         # boundary scan (JTAG) lines
        .set    SYS_IRQ_ENABLE, 0xFE100014
        .set    SYS_IRQ_STATUS, 0xFE100018
        .set    SYS_LED, 0xFE10001C
        .set    SYS_3C, 0xFE10003C

# ---- clock chip: 16 registers of 4 bits ------------------------------------------------------
        .set    CLOCK, 0xFE140000

# ---- security board: RAM, then its registers --------------------------------------------------
        .set    SECURITY_RAM, 0xFE180000
        .set    SECURITY_STATUS, 0xFE1A0000
        .set    SECURITY_10, 0xFE1A0010
        .set    SECURITY_14, 0xFE1A0014
        .set    SECURITY_KEY, 0xFE1A0018
        .set    SECURITY_DATA, 0xFE1A001C

# ---- tile generator ------------------------------------------------------------------------
        .set    TILE_RAM, 0xF1000000
        .set    TILE_COLORS, 0xF1100000
        .set    TILE_REGS, 0xF1180000
        .set    TILE_IRQ_ACK, 0xF1180010

# ---- on the PCI bus --------------------------------------------------------------------------
        .set    NET_IRQ_ACK, 0xC0010080         # network board
        .set    SCSI, 0xC1000000                # used for its DMA engine only
        .set    DMA, 0xC2000000                 # DMA unit of the later boards

# ---- tables in the CROM ---------------------------------------------------------------------
        .set    CROM_PAGE_TABLE, 0xFF94E000     # for the MMU, with the segment registers' values
        .set    CROM_SINE, 0xFF955200           # sine of a quarter turn, 16384 floats and one
        .set    CROM_TANGENT, 0xFF965204        # tangent of a quarter turn, the same way
        .set    CROM_ARCTANGENT, 0xFF975208     # arctangent of 0..1 as 16-bit angles
        .set    CROM_ARCSINE, 0xFF97D208
        .set    CROM_MOTION_COUNT, 0xFF980000   # how many motions there are
        .set    CROM_MOTION_NAMES, 0xFF980004   # where the list of their names is
        .set    CROM_MODEL_COUNT, 0xFFDC5000    # how many models there are
        .set    CROM_MODEL_DATA, 0xFFDCB000     # for each model the number of words of its polygons and where they are
        .set    CROM_MODEL_NODES, 0xFFDFA000    # for each model where its nodes are, from CROM_MODEL_FILES on
        .set    CROM_RAMOBJ_POINTS, 0xFFE00000  # for each model that moves in RAM where its points are, 0 for others
        .set    CROM_MODEL_FILES, 0xFFF10000    # where the blocks of models are

        .endif
