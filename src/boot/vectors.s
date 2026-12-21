/* FUNC 0x0 0x1500 */
/* RODATA 0x1500 */
# Exception vectors and low memory
#
# The exception vectors, the stub the board starts in, and the constants at the bottom of memory.
# The boot ROM copies the program to address 0 and goes to the vector at 0x100. The game takes
# two exceptions itself, the interrupt and the decrementer. Every other vector goes on to the
# same one of the boot ROM, which reports the fault.

    .include "asm.inc"
    .include "model3.inc"

# A vector that goes on to the boot ROM's, at 0xFFF00000 + \vector.
    .macro  to_boot_rom name, vector
func    \name
    ba      \vector - 0x100000
    .space  0xFC
    .endm

    .text

# The first words are free for the program, which uses them at fixed addresses and never by this
# name. get_bridge_version keeps the old vectors from address 4 on while it tries the PCI bridge,
# and the machine state at 0x7C.
table   low_memory
    .space  0x80
    .4byte  0                               # 0x80: the processor the next word was found with
    .4byte  0x00023000                      # 0x84: the PCI bridge: MPC106, revision 0x30
    .space  0x78

func    ExcReset
    mfspr   r3, HID0
    ori     r3, r3, 0x1                     # NOOPTI: the cache touch instructions do nothing
    mtspr   HID0, r3
    isync
    bl      get_bridge_version
    li      r3, 0x3002                      # floats on, machine check on, interrupts still off
    mtspr   SRR1, r3
    addr    r3, startup
    mtspr   SRR0, r3
    rfi
    .space  0xD4

    to_boot_rom ExcMachineCheck, 0x200
    to_boot_rom ExcDSI, 0x300
    to_boot_rom ExcISI, 0x400

func    ExcExternal
    b       irq_handler
    .space  0xFC

    to_boot_rom ExcAlignment, 0x600
    to_boot_rom ExcProgram, 0x700
    to_boot_rom ExcFPUnavailable, 0x800

func    ExcDecrementer
    b       dec_handler
    .space  0xFC

    to_boot_rom ExcReserved_A00, 0xA00
    to_boot_rom ExcReserved_B00, 0xB00
    to_boot_rom ExcSystemCall, 0xC00
    to_boot_rom ExcTrace, 0xD00
    to_boot_rom ExcFPAssist, 0xE00
    to_boot_rom ExcReserved_F00, 0xF00
    to_boot_rom ExcITLBMiss, 0x1000         # mmu_init_pages puts the game's own three here
    to_boot_rom ExcDTLBLoadMiss, 0x1100
    to_boot_rom ExcDTLBStoreMiss, 0x1200
    to_boot_rom ExcIABreakpoint, 0x1300
    to_boot_rom ExcSystemManagement, 0x1400


# Constants that one instruction can load, with r0 as the base: lfs f1, FLT_HALF(0).
    .section .rodata
    .float  0.0                             # FLT_0
    .float  1.0                             # FLT_1
    .float  0.5                             # FLT_HALF
    .float  10.0                            # FLT_10
    .float  0.1                             # FLT_TENTH
    .float  2048.0                          # FLT_2048
    .space  8
    .float  4503599627370496.0              # FLT_2_52
    .space  0x1C
