/* RODATA 0xEE0C4 */
# The fighters' commands: which stick and buttons become which move
#
# One small program for each fighter. It runs every frame, looks at the stick, the buttons and what
# the fighter is doing, and picks the next move. include/command.inc explains the operations.

    .include "asm.inc"
    .include "motions.inc"
    .include "command.inc"

    .section .rodata

# BAHN and KUMA
entry   bahn_command_script
    case 1, .L_EE2CC
    case 2, .L_EE7E8
    case 3, .L_EEC28
    case 5, .L_EE970
    case 6, .L_EEE08
    case 7, .L_EEE48
    case 0, .L_EF04C
    case 8, .L_EF034
    case 0x20001, .L_EF0D4
    case 0x20002, .L_EF0F8
    case 0x40001, .L_EF168
    case 0x40002, .L_EF178
    case 0x10001, .L_EF1B0
    case 0x10002, .L_EF1D8
    case 0x30001, .L_EF25C
    case 0x30002, .L_EF298
    case 0x20005, .L_EF0D4
    case 0x20006, .L_EF0F8
    case 0x40005, .L_EF168
    case 0x40006, .L_EF178
    case 0x10005, .L_EF1B0
    case 0x10006, .L_EF1D8
    case 0x30005, .L_EF25C
    case 0x30006, .L_EF298
    case 0x20003, .L_EF0D4
    case 0x40003, .L_EF168
    case 0x10003, .L_EF1B0
    case 0x30003, .L_EF25C
    case 0x20007, .L_EF0D4
    case 0x40007, .L_EF168
    case 0x10007, .L_EF1B0
    case 0x30007, .L_EF1E4
    case 0x50005, .L_EF488
    case 0x50007, .L_EF4A0
    case 0x90007, .L_EF340
    case 0xa0000, .L_EF430
    case 0x60001, .L_EE2CC
    case 0x60002, .L_EE7E8
    case 0x60003, .L_EEC28
    case 0x60005, .L_EE970
    case 0x60006, .L_EEE08
    case 0x60007, .L_EEE48
    case 0x30000, .L_EF330
    no_move
.L_EE2CC:
    or_else .L_EE2E0
      if_status 28
      do_move M_TA_PU_BODY_03
.L_EE2E0:
    or_else .L_EE338
      if_mode 0
.L_EE2EC:
      try .L_EE300
        held DOWN
        do_move M_SY_RPU
.L_EE300:
      then .L_EE310
      do_move M_RPU_00
.L_EE310:
      case 1, .L_EE320
      no_move
.L_EE320:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TA_PUNCH_J01
.L_EE338:
    by_stick .L_EE348, .L_EE524, .L_EE738
.L_EE348:
    try .L_EE3D0
      allow FORWARD + DOWN, 2
      within 31
      held FORWARD + DOWN
      held DOWN
      allow FORWARD + BACK + DOWN, 4
      held FORWARD
      held 0
      then .L_EE37C
      do_move M_ST_DRAGON
.L_EE37C:
      case 1, .L_EE390
      look_again .L_EE37C
.L_EE390:
      try .L_EE3CC
        allow FORWARD + DOWN, 2
        within 24
        held FORWARD + DOWN
        held DOWN
        allow FORWARD + BACK + DOWN, 4
        held FORWARD
        held 0
        wait_frame 0x1A2E, 30
        before_frame 0x1A2E, 30
        do_move M_ST_DRAGON_X2
.L_EE3CC:
      no_move
.L_EE3D0:
    try .L_EE3F4
      if_flag 8
      within 16
      held FORWARD + DOWN
      allow FORWARD + BACK + DOWN, 255
      held BACK + DOWN
      do_move M_SY_PU_JINGI
.L_EE3F4:
    try .L_EE4A0
      within 16
      pressed FORWARD
      held 0
      held FORWARD
      held 0
      then .L_EE420
      do_move M_TA_BAHN_HIJI2
.L_EE420:
      case 1, .L_EE440
      case 3, .L_EE46C
      look_again .L_EE420
.L_EE440:
      try .L_EE468
        within 8
        pressed FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TA_BAHN_HIJI22
.L_EE468:
      no_move
.L_EE46C:
      try .L_EE49C
        within 31
        held FORWARD
        allow BACK, 255
        held BACK
        wait_frame 0x1A2E, 4
        before_frame 0x1A2E, 12
        do_move M_TETSUZAN_B
.L_EE49C:
      no_move
.L_EE4A0:
    try .L_EE4B8
      if_flag 8
      held FORWARD + DOWN
      do_move M_ST_BAHN_UPPER
.L_EE4B8:
    try .L_EE4CC
      held FORWARD + DOWN
      do_move M_TA_BAHN_UPPER
.L_EE4CC:
    try .L_EE4EC
      within 16
      held FORWARD
      allow BACK, 255
      held BACK
      do_move M_TA_BAHN_NHIJI
.L_EE4EC:
    try .L_EE508
      within 6
      if_no_flag 8
      pressed FORWARD
      do_move M_TA_BAHN_HIJI
.L_EE508:
    try .L_EE51C
      held FORWARD
      do_move M_SUPER_STRAIGHT
.L_EE51C:
    goto .L_EE738
.L_EE524:
    try .L_EE5C4
      within 31
      held BACK + DOWN
      allow FORWARD + BACK + DOWN, 2
      held DOWN
      allow FORWARD + BACK + DOWN, 4
      held BACK
      held 0
      then .L_EE558
      do_move M_GAT_SRR01
.L_EE558:
      case 1, .L_EE56C
      look_again .L_EE558
.L_EE56C:
      try .L_EE5A8
        allow FORWARD + DOWN, 2
        within 24
        held FORWARD + DOWN
        held DOWN
        allow FORWARD + BACK + DOWN, 4
        held FORWARD
        held 0
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_GAT_SRR_STR
.L_EE5A8:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_GAT_SRR03

      no_move
.L_EE5C4:
    try .L_EE634
      held BACK + DOWN
      then .L_EE5EC
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAS_JINGI
.L_EE5EC:
      case 1, .L_EE600
      look_again .L_EE5EC
.L_EE600:
      try .L_EE630
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_EE5EC
        count_hit 0x6076
        do_move M_GAS_JINGI
.L_EE630:
      no_move
.L_EE634:
    try .L_EE738
      button_free BIT_DOWN
      held BACK
      then .L_EE660
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GAT_HIJI
.L_EE660:
      case 1, .L_EE680
      case 7, .L_EE6EC
      look_again .L_EE660
.L_EE680:
      try .L_EE6B4
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_EE660
        count_hit 0x6076
        do_move M_TA_GAT_HIJI
.L_EE6B4:
      try .L_EE6E8
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_EE660
        count_hit 0x6076
        do_move M_TA_GU_STRAIGHT
.L_EE6E8:
      no_move
.L_EE6EC:
      try .L_EE734
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_EEF24
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_EE734:
      no_move
.L_EE738:
    try .L_EE788
      if_mode 7
      within 8
      pressed DOWN
      then .L_EE75C
      do_move M_DAT_PUNCH_00
.L_EE75C:
      case 1, .L_EE770
      look_again .L_EE75C
.L_EE770:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_DAT_PUNCH_11
.L_EE788:
    try .L_EE79C
      button_held BIT_DOWN
      do_move M_SY_PU_SYO_L_2
.L_EE79C:
    try .L_EE7B0
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_EE7B0:
    try .L_EE7C8
      nearer_than 1.3
      do_move M_TA_PUNCH_J00
.L_EE7C8:
    try .L_EE7E0
      farther_than 2.0
      do_move M_TA_PUNCH_J02
.L_EE7E0:
    do_move M_TA_PUNCH_J01
.L_EE7E8:
    or_else .L_EE810
      if_mode 7
      try .L_EE810
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_DAT_KAKATO_JAP, 0x1F00
.L_EE810:
    or_else .L_EE838
      if_status 28
      try .L_EE830
        button_held BIT_DOWN
        do_move M_SLIDING_00
.L_EE830:
      do_move M_TA_KI_HIZA_RUN
.L_EE838:
    or_else .L_EE868
      if_mode 0
.L_EE844:
      try .L_EE858
        button_held BIT_DOWN
        do_move M_SY_RKI_00
.L_EE858:
      try .L_EE868
        do_move M_RKI_00
.L_EE868:
    by_stick .L_EE878, .L_EE8EC, .L_EE8EC
.L_EE878:
    try .L_EE8B4
      within 8
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      then .L_EE8A4
      do_move M_TA_KI_IAI_L
.L_EE8A4:
      is 128
      do_move_forget M_CAN_KICK, 0x1A00
.L_EE8B4:
    from_frame 0
    try .L_EE8E4
      held FORWARD + DOWN
      then .L_EE8D4
      do_move M_TA_MKI_JAP
.L_EE8D4:
      is 128
      do_move_forget M_CAN_TOE_KICK, 0x1A00
.L_EE8E4:
    goto .L_EE8EC
.L_EE8EC:
    try .L_EE924
      button_held BIT_DOWN
      then .L_EE908
      do_move M_BAHN_SY_KI
.L_EE908:
      case 128, .L_EE91C
      look_again .L_EE908
.L_EE91C:
      do_move_forget M_CAN_SY_KI, 0x1A00
.L_EE924:
    try .L_EE950
      held FORWARD
      then .L_EE940
      do_move M_TA_BAHN_KI_L
.L_EE940:
      is 128
      do_move_forget M_CAN_KICK, 0x1A00
.L_EE950:
    then .L_EE960
    do_move M_TA_BAHN_KI
.L_EE960:
    is 128
    do_move_forget M_CAN_KICK, 0x1A00
.L_EE970:
    or_else .L_EE9F8
      if_throw 22
      try .L_EE9A4
        held UP
        then .L_EE998
        do_move M_DMY_KU_BA_02_N, 0xC00
.L_EE998:
        is 128
        do_action_45
.L_EE9A4:
      try .L_EE9C0
        held DOWN
        then .L_EE998
        do_move M_DMY_SINKU_NAGE, 0xC00
.L_EE9C0:
      try .L_EE9DC
        button_held BIT_FORWARD
        then .L_EE998
        do_move M_DMY_DAIDEN_N, 0xC00
.L_EE9DC:
      try .L_EE9F8
        button_held BIT_BACK
        then .L_EE998
        do_move M_DMY_KU_TSST_N, 0xC00
.L_EE9F8:
    or_else .L_EEA0C
      if_status 28
      do_move M_TACKLE_N
.L_EEA0C:
    try .L_EEA20
      if_throw 6
      do_move M_ATOM_N, 0xC80
.L_EEA20:
    try .L_EEA34
      if_throw 7
      do_move M_ATOM_SY_N, 0xC80
.L_EEA34:
    try .L_EEA84
      try .L_EEA64
        if_throw 2
        try .L_EEA5C
          if_flag 1
          do_move M_SARHA_RYK_NA, 0xC08
.L_EEA5C:
        do_move M_DMY_SARHA_RYK_NA, 0xC08
.L_EEA64:
      if_throw 4
      try .L_EEA7C
        if_flag 1
        do_move M_L_KOKOKO_N, 0xC04
.L_EEA7C:
      do_move M_DMY_L_KOKOKO_N, 0xC04
.L_EEA84:
    or_else .L_EEA98
      if_mode 0
      goto .L_EE2EC
.L_EEA98:
    try .L_EEAD0
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, M_HUMMER_C_N, 0xC00, 0x40000000
.L_EEAD0:
    try .L_EEB04
      within 31
      pressed FORWARD
      held 0
      held FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_DAIDEN_N, 0xC00, 0x80000000
.L_EEB04:
    try .L_EEB20
      held BACK + DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_SINKU_NAGE, 0xC00, 0x80000000
.L_EEB20:
    try .L_EEB5C
      within 6
      pressed FORWARD
      try .L_EEB4C
        if_throw 24
        do_throw M_PG_NG_MIS_00, 0x2F00, M_PACHIKI_KABE_N, 0x1E01, 0x8
.L_EEB4C:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_PACHIKI_N, 0xC00, 0x80000000
.L_EEB5C:
    try .L_EEB78
      held BACK
      do_throw M_PG_NG_MIS_00, 0x2F00, M_TSST_N, 0xC00, 0x80000000
.L_EEB78:
    try .L_EEB8C
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_EEB8C:
    try .L_EEC24
      try .L_EEBB0
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_BUTUKE_N, 0xC00, 0x8
.L_EEBB0:
      try .L_EEBCC
        if_throw 24
        do_throw M_PG_NG_MIS_00, 0x2F00, M_KOSURI_N, 0x1E01, 0x8
.L_EEBCC:
      then .L_EEBE4
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BAN_FURI_EP_N, 0xC00, 0x80000000
.L_EEBE4:
      is 5
      load_w 0x2330
      is 1
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_SETUNA_N, 0xC00
.L_EEC24:
    no_move
.L_EEC28:
    try .L_EEC68
      within 31
      pressed FORWARD
      held 0
      held FORWARD
      allow BACK, 255
      held BACK
      held 0
      try .L_EEC60
        if_throw 24
        do_move M_TETSUZAN_B
.L_EEC60:
      do_move M_TETSUZAN
.L_EEC68:
    or_else .L_EEC7C
      if_status 28
      do_move M_TETSUZAN_B
.L_EEC7C:
    or_else .L_EEC90
      if_mode 0
      goto .L_EE2EC
.L_EEC90:
    by_stick .L_EECA0, .L_EECEC, .L_EED54
.L_EECA0:
    try .L_EECC4
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_move M_TETSUZAN_B
.L_EECC4:
    try .L_EECD8
      held FORWARD + DOWN
      do_move M_BAHN_KATA00
.L_EECD8:
    try .L_EECEC
      held FORWARD
      do_move M_TA_STRAIGHT_MID
.L_EECEC:
    try .L_EED40
      held BACK + DOWN
      then .L_EED08
      do_move M_URAHIJI_MID00
.L_EED08:
      case 1, .L_EED28
      case 3, .L_EED28
      look_again .L_EED08
.L_EED28:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_UHIJI_STRAIGHT
.L_EED40:
    try .L_EED54
      held BACK
      do_move M_HIJI_HI
.L_EED54:
    try .L_EED90
      button_held BIT_DOWN
      then .L_EED70
      do_move M_TA_HEAD_ATTACK
.L_EED70:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_TA_HEAD_DUPPER
.L_EED90:
    then .L_EEDA0
    do_move M_SUPER_FUKKU
.L_EEDA0:
    is 128
    then .L_EEDB8
    do_move_forget M_SFUKKU_CANCEL, 0x1A00
.L_EEDB8:
    case 1, .L_EEDD8
    case 2, .L_EEDF0
    look_again .L_EEDB8
.L_EEDD8:
    wait_frame 0x1A2E, 10
    before_frame 0x1A2E, 18
    do_move M_BAHN_CAN_SYPU
.L_EEDF0:
    wait_frame 0x1A2E, 10
    before_frame 0x1A2E, 20
    do_move M_BAHN_CAN_MDKI
.L_EEE08:
    or_else .L_EEE1C
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_EEE1C:
    or_else .L_EEE30
      if_mode 0
      goto .L_EE844
.L_EEE30:
    by_stick .L_EEE40, .L_EEE40, .L_EEE40
.L_EEE40:
    do_move M_YT_RKICK_MID
.L_EEE48:
    or_else .L_EEE5C
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_EEE5C:
    or_else .L_EEE70
      if_mode 0
      goto .L_EE2EC
.L_EEE70:
    try .L_EEEBC
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_EEEB4
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_EEEB4:
      do_move M_HAZUSI_A2
.L_EEEBC:
    try .L_EEEDC
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_SKO_STRAIGHT
.L_EEEDC:
    try .L_EEEF8
      then .L_EEF24
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_EEEF8:
    try .L_EF030
      then .L_EEF24
      try .L_EEF1C
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_EEF1C:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_EEF24:
      case 1, .L_EEFE4
      case 2, .L_EF014
      case 7, .L_EEF50
      look_again .L_EEF24
.L_EEF50:
      try .L_EEFA0
        if_no_flag 1
        try .L_EEF84
          if_no_flag 6
          try .L_EEF7C
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_EEF7C:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_EEF84:
        try .L_EEF98
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_EEF98:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_EEFA0:
      try .L_EEFC8
        if_no_flag 6
        try .L_EEFC0
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_EEFC0:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_EEFC8:
      try .L_EEFDC
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_EEFDC:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_EEFE4:
      try .L_EEFF8
        held FORWARD
        do_after_shift M_GA_STRAIGHT
.L_EEFF8:
      try .L_EF00C
        held BACK
        do_after_shift M_GA_UPPER
.L_EF00C:
      do_after_shift M_GA_HIJI
.L_EF014:
      try .L_EF028
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_EF028:
      do_after_shift M_GA_HIZA_MID
.L_EF030:
    no_move
.L_EF034:
    try .L_EF048
      held BACK
      do_move M_TYOHATU_I
.L_EF048:
    no_move
.L_EF04C:
    try .L_EF06C
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_EF06C:
    try .L_EF08C
      pressed BACK
      within 12
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_EF08C:
    try .L_EF0B4
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_EF0B4:
    held BACK + DOWN
    if_flag 8
    within 12
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_EF0D4:
    try .L_EF0EC
      if_mode 7
      do_move_flags M_DAT_BAHN_MISS, 0x700, 0x28000000
.L_EF0EC:
    do_move_flags M_SJU_PU_DH, 0x700, 0x30000000
.L_EF0F8:
    try .L_EF114
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_EF114:
    try .L_EF12C
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_EF12C:
    or_else .L_EF144
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_EF144:
    try .L_EF15C
      if_action_bit 15
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_EF15C:
    do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_EF168:
    do_move_in_air M_SJU_PU_00, 0x700, 0x30000000

    no_move
.L_EF178:
    try .L_EF18C
      do_move_in_air M_JUS_DKMKI_01, 0x700, 0x20000000
.L_EF18C:
    try .L_EF1A4
      button_held BIT_DOWN
      do_move_in_air M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_EF1A4:
    do_move_in_air M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_EF1B0:
    try .L_EF1C8
      if_mode 7
      do_move_flags M_DAT_BAHN_MISS, 0x700, 0x28000000
.L_EF1C8:
    do_move_flags M_JU_PU_DH, 0x700, 0x10000000

    no_move
.L_EF1D8:
    do_move_flags M_JU_KI_START, 0x700, 0x0
.L_EF1E4:
    try .L_EF32C
      if_not_noted 11
      try .L_EF258
        if_no_flag 30
        try .L_EF230
          if_no_mode 0
          within 24
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          allow BACK + DOWN, 255
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          do_move M_HAZUSI_AIR, 0x700
.L_EF230:
        within 24
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        allow BACK + DOWN, 255
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        do_move M_DMY_HAZUSI_AIR, 0x700
.L_EF258:
      no_move
.L_EF25C:
      try .L_EF32C
        if_not_noted 11
        try .L_EF280
          button_held BIT_DOWN
          do_move_on_landing M_JUS_D_KNACKLE_DK, 0x700, 0x0
.L_EF280:
        try .L_EF294
          do_move_in_air M_SJU_PU_DH, 0x700, 0x10000000
.L_EF294:
        no_move
.L_EF298:
        try .L_EF32C
          if_not_noted 11
          try .L_EF2BC
            button_held BIT_BACK
            do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_EF2BC:
          try .L_EF2D4
            button_held BIT_FORWARD
            do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_EF2D4:
          try .L_EF2EC
            button_held BIT_DOWN
            do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_EF2EC:
          try .L_EF300
            do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_EF300:
          try .L_EF318
            button_held BIT_DOWN
            do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_EF318:
          try .L_EF32C
            do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_EF32C:
    no_move
.L_EF330:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_EF340:
    try .L_EF364
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_EF364:
    try .L_EF388
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_EF388:
    try .L_EF39C
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_EF39C:
    try .L_EF3B0
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_EF3B0:
    try .L_EF3C4
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_EF3C4:
    try .L_EF3D8
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_EF3D8:
    try .L_EF3EC
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_EF3EC:
    try .L_EF400
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_EF400:
    try .L_EF414
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_EF414:
    try .L_EF428
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_EF428:
    do_move_side 0, 0x1D80
.L_EF430:
    try .L_EF444
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_EF444:
    try .L_EF458
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_EF458:
    try .L_EF46C
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_EF46C:
    try .L_EF480
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_EF480:
    do_move_side 0, 0x1D40
.L_EF488:
    try .L_EF49C
      if_answer 6
      goto .L_EF4AC
.L_EF49C:
    no_move
.L_EF4A0:
    try .L_EF5D8
      if_answer 5
.L_EF4AC:
      or_else .L_EF5D4
        if_no_answer 0
        try .L_EF4DC
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_EF4DC:
        try .L_EF504
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_EF504:
        try .L_EF520
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_EF520:
        try .L_EF544
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_EF544:
        try .L_EF56C
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_EF56C:
        try .L_EF588
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_EF588:
        try .L_EF5A4
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_EF5A4:
        try .L_EF5C0
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_EF5C0:
        try .L_EF5D4
          held_now 0
          if_answer 30
          do_answer
.L_EF5D4:
      no_move
.L_EF5D8:
    no_move

# BM
entry   bm_command_script
    case 1, .L_EF7E4
    case 2, .L_EFD1C
    case 3, .L_F0200
    case 5, .L_EFF80
    case 6, .L_F023C
    case 7, .L_F04A0
    case 0, .L_F068C
    case 8, .L_F0674
    case 0x20001, .L_F0714
    case 0x20002, .L_F0740
    case 0x40001, .L_F07A0
    case 0x40002, .L_F07B0
    case 0x10001, .L_F07D4
    case 0x10002, .L_F07FC
    case 0x30001, .L_F0808
    case 0x30002, .L_F0888
    case 0x20005, .L_F0714
    case 0x20006, .L_F0740
    case 0x40005, .L_F07A0
    case 0x40006, .L_F07B0
    case 0x10005, .L_F07D4
    case 0x10006, .L_F07FC
    case 0x30005, .L_F0808
    case 0x30006, .L_F0888
    case 0x20003, .L_F0714
    case 0x40003, .L_F07A0
    case 0x10003, .L_F07D4
    case 0x30003, .L_F0808
    case 0x20007, .L_F0714
    case 0x40007, .L_F07A0
    case 0x10007, .L_F07D4
    case 0x30007, .L_F0920
    case 0x50005, .L_F0AF0
    case 0x50007, .L_F0B08
    case 0x90007, .L_F09A8
    case 0xa0000, .L_F0A98
    case 0x60001, .L_EF7E4
    case 0x60002, .L_EFD1C
    case 0x60003, .L_F0200
    case 0x60005, .L_EFF80
    case 0x60006, .L_F023C
    case 0x60007, .L_F04A0
    case 0x30000, .L_F0998
    no_move
.L_EF7E4:
    or_else .L_EF7F8
      if_status 28
      do_move M_TA_PU_BODY_03
.L_EF7F8:
    or_else .L_EF858
      if_mode 0
.L_EF804:
      try .L_EF820
        held DOWN
        then .L_EFA88
        do_move M_SY_RPU
.L_EF820:
      then .L_EF830
      do_move M_RPU_00
.L_EF830:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_EFB2C
      do_move M_TA_PUNCH_01
.L_EF858:
    by_stick .L_EF868, .L_EF918, .L_EFA6C
.L_EF868:
    try .L_EF890
      held FORWARD
      within 40
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      do_move M_TA_TURN_LPU_BM
.L_EF890:
    try .L_EF8BC
      within 24
      pressed FORWARD
      held 0
      held FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_move M_TA_HADOU_JAP
.L_EF8BC:
    try .L_EF910
      within 6
      pressed FORWARD
      then .L_EF8DC
      do_move M_BM_TA_BBLOW
.L_EF8DC:
      case 1, .L_EF8F0
      look_again .L_EF8DC
.L_EF8F0:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_EFB2C
      do_move M_BM_TA_BBSTR
.L_EF910:
    goto .L_EFA6C
.L_EF918:
    try .L_EFA6C
      button_free BIT_DOWN
      held BACK
      then .L_EF944
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_STRAIGHT
.L_EF944:
      case 1, .L_EF97C
      case 2, .L_EF9B4
      case 6, .L_EF9EC
      case 7, .L_EFA20
      look_again .L_EF944
.L_EF97C:
      try .L_EF9B0
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_EF944
        count_hit 0x6076
        do_move M_TA_GU_STRAIGHT
.L_EF9B0:
      no_move
.L_EF9B4:
      try .L_EF9E8
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_EF944
        count_hit 0x6076
        do_move M_TA_GUS_SKICK
.L_EF9E8:
      no_move
.L_EF9EC:
      try .L_EFA1C
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_EF944
        do_move M_TA_GUS_HIZA
.L_EFA1C:
      no_move
.L_EFA20:
      try .L_EFA68
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_F0564
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_EFA68:
      no_move
.L_EFA6C:
    try .L_EFAB4
      button_held BIT_DOWN
      then .L_EFA88
      do_move M_SY_PU_SYO_L_2
.L_EFA88:
      case 2, .L_EFA9C
      look_again .L_EFA88
.L_EFA9C:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_SY_SKI_LOW_S
.L_EFAB4:
    try .L_EFAD4
      nearer_than 1.3
      then .L_EFB2C
      do_move M_BM_TA_PU00
.L_EFAD4:
    try .L_EFAF0
      held FORWARD
      then .L_EFB2C
      do_move M_BM_TA_PU10
.L_EFAF0:
    try .L_EFB10
      farther_than 2.0
      then .L_EFB2C
      do_move M_BM_TA_PU10
.L_EFB10:
    then .L_EFB2C
    follow_throw 0x1, 0x2C
    do_move M_BM_TA_PU10
.L_EFB2C:
    case 1, .L_EFB98
    case 2, .L_EFB4C
    look_again .L_EFB2C
.L_EFB4C:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_EFB6C
    do_move M_TA_PUKI_01
.L_EFB6C:
    case 1, .L_EFB80
    look_again .L_EFB6C
.L_EFB80:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_TA_KI_UPPER
.L_EFB98:
    wait_frame 0x1A2E
    then .L_EFBB0
    do_move M_BM_TA_PU11
.L_EFBB0:
    case 1, .L_EFBD0
    case 2, .L_EFC04
    look_again .L_EFBB0
.L_EFBD0:
    try .L_EFBF4
      held FORWARD
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TA_PU_BODY_03
.L_EFBF4:
    wait_frame 0x1A2E
    do_move M_BM_BB_UPPER
.L_EFC04:
    try .L_EFD04
      within 16
      held FORWARD
      wait_frame 0x1A2E
      then .L_EFC2C
      do_move M_BM_SYK_KPP6K
.L_EFC2C:
      case 1, .L_EFC5C
      case 2, .L_EFC4C
      look_again .L_EFC2C
.L_EFC4C:
      wait_frame 0x1A2E
      do_move M_TA_2PUKI_00
.L_EFC5C:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_EFC7C
      do_move M_BM_SYK_KPP6KP
.L_EFC7C:
      case 1, .L_EFC90
      look_again .L_EFC7C
.L_EFC90:
      try .L_EFCB8
        within 6
        pressed FORWARD
        wait_frame 0x1A2E
        then .L_EFCBC
        do_move M_BM_SYK_KPP6KP6P
.L_EFCB8:
      no_move
.L_EFCBC:
      case 1, .L_EFCD0
      look_again .L_EFCBC
.L_EFCD0:
      try .L_EFD00
        held FORWARD
        within 16
        allow FORWARD + DOWN, 4
        held DOWN
        allow BACK + DOWN, 4
        held BACK
        wait_frame 0x1A2E
        do_move M_BM_SYK_KPP6KP6PP
.L_EFD00:
      no_move
.L_EFD04:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_TA_2PUKI_00
.L_EFD1C:
    or_else .L_EFD44
      if_mode 7
      try .L_EFD44
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_DAT_KAKATO_JAP, 0x1F00
.L_EFD44:
    or_else .L_EFD6C
      if_status 28
      try .L_EFD64
        button_held BIT_DOWN
        do_move M_SLIDING_00
.L_EFD64:
      do_move M_TA_KI_HIZA_RUN
.L_EFD6C:
    or_else .L_EFD9C
      if_mode 0
.L_EFD78:
      try .L_EFD8C
        button_held BIT_DOWN
        do_move M_SY_RKI_00
.L_EFD8C:
      try .L_EFD9C
        do_move M_RKI_00
.L_EFD9C:
    by_stick .L_EFDAC, .L_EFE2C, .L_EFE6C
.L_EFDAC:
    from_frame 1
    try .L_EFDC8
      within 6
      pressed FORWARD
      do_move M_ST_HIZA_KI
.L_EFDC8:
    from_frame 0
    try .L_EFE24
      held FORWARD + DOWN
      then .L_EFDE8
      do_move M_BM_MD_KICK
.L_EFDE8:
      case 2, .L_EFDFC
      look_again .L_EFDE8
.L_EFDFC:
      try .L_EFE24
        wait_frame 0x1A2E
        before_frame 0x1A2E
        then .L_F02D4
        do_move M_BM_MDLOW_KI
.L_EFE24:
    goto .L_EFE6C
.L_EFE2C:
    try .L_EFE40
      held BACK + DOWN
      do_move M_GAS_LOW_SPKI
.L_EFE40:
    try .L_EFE6C
      button_free BIT_DOWN
      held BACK
      then .L_EF944
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GUS_SKICK
.L_EFE6C:
    try .L_EFEE8
      within 32
      held DOWN
      allow UP, 255
      held UP
      held 0
      then .L_EFE98
      do_move M_TA_KAKATO_BM
.L_EFE98:
      case 2, .L_EFEAC
      look_again .L_EFE98
.L_EFEAC:
      wait_frame 0x1A2E
      then .L_EFEC4
      do_move M_KKT_SY_SKI
.L_EFEC4:
      case 1, .L_EFED8
      look_again .L_EFEC4
.L_EFED8:
      wait_frame 0x1A2E
      do_move M_TA_TURN_LPU_BM
.L_EFEE8:
    try .L_EFEFC
      button_held BIT_DOWN
      do_move M_SY_SKI_LOW
.L_EFEFC:
    try .L_EFF18
      held FORWARD
      then .L_EFF28
      do_move M_TA_KI_SYO_LL
.L_EFF18:
    then .L_EFF28
    do_move M_TA_KI_SYO_L
.L_EFF28:
    case 1, .L_EFF48
    case 2, .L_EFF68
    look_again .L_EFF28
.L_EFF48:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_EFB2C
    do_move M_SA_HKI_STP
.L_EFF68:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_HIKI_MDKI01
.L_EFF80:
    or_else .L_F0008
      if_throw 22
      try .L_EFFB4
        held UP
        then .L_EFFA8
        do_move M_DMY_BM_NAGE_N, 0xC00
.L_EFFA8:
        is 128
        do_action_45
.L_EFFB4:
      try .L_EFFD0
        held DOWN
        then .L_EFFA8
        do_move M_DMY_KU_BRA_N, 0xC00
.L_EFFD0:
      try .L_EFFEC
        button_held BIT_FORWARD
        then .L_EFFA8
        do_move M_DMY_KU_WIND_BRK_N, 0xC00
.L_EFFEC:
      try .L_F0008
        button_held BIT_BACK
        then .L_EFFA8
        do_move M_DMY_BUNNAGE_N, 0xC00
.L_F0008:
    or_else .L_F001C
      if_status 28
      do_move M_TACKLE_N
.L_F001C:
    try .L_F0030
      if_throw 6
      do_move M_GMS_N, 0xC80
.L_F0030:
    try .L_F0044
      if_throw 7
      do_move M_GMS_SYA_N, 0xC80
.L_F0044:
    try .L_F0094
      try .L_F0074
        if_throw 2
        try .L_F006C
          if_flag 1
          do_move M_R_KAKAE_N, 0xC08
.L_F006C:
        do_move M_DMY_R_KAKAE_N, 0xC08
.L_F0074:
      if_throw 4
      try .L_F008C
        if_flag 1
        do_move M_L_LLL_N, 0xC04
.L_F008C:
      do_move M_DMY_L_LLL_N, 0xC04
.L_F0094:
    or_else .L_F00A8
      if_mode 0
      goto .L_EF804
.L_F00A8:
    try .L_F00E0
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, M_DEF_SY_NAGE_N, 0xC00, 0x40000000
.L_F00E0:
    try .L_F00FC
      button_held BIT_DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_DMY_BRA_N, 0xC00, 0x80000000
.L_F00FC:
    try .L_F0130
      within 24
      held BACK
      allow FORWARD, 255
      held FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BM_NAGE_N, 0xC00, 0x80000000
.L_F0130:
    try .L_F0164
      within 40
      held BACK
      held BACK + DOWN
      held DOWN
      held FORWARD + DOWN
      held FORWARD
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BUNNAGE_N, 0xC00, 0x80000000
.L_F0164:
    try .L_F0198
      within 40
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_DMY_WIND_BRK_N, 0xC00, 0x80000000
.L_F0198:
    try .L_F01AC
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_F01AC:
    try .L_F0200
      button_free BIT_DOWN
      try .L_F01D4
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_BUTUKE_N, 0xC00, 0x8
.L_F01D4:
      try .L_F01F0
        if_throw 24
        do_throw M_PG_NG_MIS_00, 0x2F00, M_KOSURI_N, 0x1E01, 0x8
.L_F01F0:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_ATAMA_BM_N, 0xC00, 0x80000000
.L_F0200:
    or_else .L_F0214
      if_status 28
      do_move M_TA_PU_BODY_03
.L_F0214:
    or_else .L_F0228
      if_mode 0
      goto .L_EF804
.L_F0228:
    by_stick .L_F0238, .L_F0238, .L_F0238
.L_F0238:
    no_move
.L_F023C:
    or_else .L_F0250
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_F0250:
    or_else .L_F0264
      if_mode 0
      goto .L_EFD78
.L_F0264:
    try .L_F028C
      if_throw 25
      within 8
      pressed BACK
      within 16
      held 0
      pressed BACK
      do_move M_SANMAN_KABE_NIGE01
.L_F028C:
    try .L_F02B8
      button_free BIT_DOWN
      held BACK
      then .L_EF944
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GUS_HIZA
.L_F02B8:
    try .L_F0438
      held BACK + DOWN
      then .L_F02D4
      do_move M_BM_SY_KI
.L_F02D4:
      case 2, .L_F02E8
      look_again .L_F02D4
.L_F02E8:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F0308
      do_move M_BM_SY_KI_KAKATO
.L_F0308:
      case 1, .L_F031C
      look_again .L_F0308
.L_F031C:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F033C
      do_move M_BM_SYKI_KKT_BBLOW
.L_F033C:
      case 1, .L_F0350
      look_again .L_F033C
.L_F0350:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F0370
      do_move M_BM_SYK_KPP
.L_F0370:
      case 1, .L_EFB98
      case 2, .L_F0390
      look_again .L_F0370
.L_F0390:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_F03B0
      do_move M_BM_SYK_KPP6K
.L_F03B0:
      case 1, .L_F03D0
      case 2, .L_EFC4C
      look_again .L_F03B0
.L_F03D0:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F03F0
      do_move M_BM_SYK_KPP6KP
.L_F03F0:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_F0418
      do_move M_BM_SYK_KPP6KP6P
.L_F0418:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_BM_SYK_KPP6KP6PP
.L_F0438:
    try .L_F049C
      button_held BIT_DOWN
      then .L_F0454
      do_move M_SY_SKI_LOW
.L_F0454:
      case 2, .L_F0468
      look_again .L_F0454
.L_F0468:
      try .L_F048C
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 8
        do_move M_SY_JANE_KICK_X2
.L_F048C:
      wait_frame 0x1A2E, 8
      do_move M_DMY_ST_KI_HI_D
.L_F049C:
    no_move
.L_F04A0:
    or_else .L_F04B4
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_F04B4:
    or_else .L_F04C8
      if_mode 0
      goto .L_EF804
.L_F04C8:
    try .L_F04FC
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      do_move M_HAZUSI_A
.L_F04FC:
    try .L_F051C
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_SKO_STR_KAN
.L_F051C:
    try .L_F0538
      then .L_F0564
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_F0538:
    try .L_F0670
      then .L_F0564
      try .L_F055C
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_F055C:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_F0564:
      case 1, .L_F0624
      case 2, .L_F0654
      case 7, .L_F0590
      look_again .L_F0564
.L_F0590:
      try .L_F05E0
        if_no_flag 1
        try .L_F05C4
          if_no_flag 6
          try .L_F05BC
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_F05BC:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_F05C4:
        try .L_F05D8
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_F05D8:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_F05E0:
      try .L_F0608
        if_no_flag 6
        try .L_F0600
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_F0600:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_F0608:
      try .L_F061C
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_F061C:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_F0624:
      try .L_F0638
        held FORWARD
        do_after_shift M_GA_STRAIGHT
.L_F0638:
      try .L_F064C
        held BACK
        do_after_shift M_GA_URAKEN_MID
.L_F064C:
      do_after_shift M_GA_UPPER
.L_F0654:
      try .L_F0668
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_F0668:
      do_after_shift M_GA_SKICK
.L_F0670:
    no_move
.L_F0674:
    try .L_F0688
      held BACK
      do_move M_TYOHATU_E
.L_F0688:
    no_move
.L_F068C:
    try .L_F06AC
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_F06AC:
    try .L_F06CC
      pressed BACK
      within 24
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_F06CC:
    try .L_F06F4
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_F06F4:
    held BACK + DOWN
    if_flag 8
    within 24
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_F0714:
    try .L_F072C
      if_mode 7
      do_move_flags M_DOUBLE_FEET_SFAIL, 0x700, 0x28000000
.L_F072C:
    then .L_EFB2C
    do_move_flags M_SJU_PU_SH, 0x700, 0x30000000
.L_F0740:
    try .L_F075C
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_F075C:
    try .L_F0774
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_F0774:
    or_else .L_F078C
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_F078C:
    try .L_F07A0
      do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_F07A0:
    do_move_in_air M_SJU_PU_00, 0x700, 0x30000000

    no_move
.L_F07B0:
    try .L_F07C8
      button_held BIT_DOWN
      do_move_flags M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_F07C8:
    do_move_flags M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_F07D4:
    try .L_F07EC
      if_mode 7
      do_move_flags M_DOUBLE_FEET_SFAIL, 0x700, 0x28000000
.L_F07EC:
    do_move_flags M_JU_PU_SH, 0x700, 0x10000000

    no_move
.L_F07FC:
    do_move_flags M_JU_KI_START, 0x700, 0x0
.L_F0808:
    try .L_F0824
      held UP
      if_noted 23
      do_move_flags M_DOUBLE_FEET_SFAIL, 0x700, 0x2000000
.L_F0824:
    try .L_F0854
      held UP
      try .L_F0848
        if_not_noted 22
        do_move_flags 17843, 0x700, 0x1000000
.L_F0848:
      do_move_flags 16824, 0x700, 0x1000000
.L_F0854:
    try .L_F0994
      if_not_noted 11
      try .L_F0878
        button_held BIT_FORWARD
        do_move_in_air M_SJU_PU_SH, 0x700, 0x10000000
.L_F0878:
      do_move_in_air M_SJU_PU_SH, 0x700, 0x10000000

      no_move
.L_F0888:
      try .L_F0994
        if_not_noted 11
        try .L_F08AC
          button_held BIT_BACK
          do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_F08AC:
        try .L_F08C4
          button_held BIT_FORWARD
          do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_F08C4:
        try .L_F08DC
          button_held BIT_DOWN
          do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_F08DC:
        try .L_F08F0
          do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_F08F0:
        try .L_F0908
          button_held BIT_DOWN
          do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_F0908:
        try .L_F091C
          do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_F091C:
        no_move
.L_F0920:
        try .L_F0994
          if_not_noted 11
          try .L_F0994
            if_no_flag 30
            try .L_F096C
              if_no_mode 0
              within 24
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              allow BACK + DOWN, 255
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              do_move M_HAZUSI_AIR, 0x700
.L_F096C:
            within 24
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            allow BACK + DOWN, 255
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            do_move M_DMY_HAZUSI_AIR, 0x700
.L_F0994:
    no_move
.L_F0998:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_F09A8:
    try .L_F09CC
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_F09CC:
    try .L_F09F0
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_F09F0:
    try .L_F0A04
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_F0A04:
    try .L_F0A18
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_F0A18:
    try .L_F0A2C
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_F0A2C:
    try .L_F0A40
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_F0A40:
    try .L_F0A54
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_F0A54:
    try .L_F0A68
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_F0A68:
    try .L_F0A7C
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_F0A7C:
    try .L_F0A90
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_F0A90:
    do_move_side 0, 0x1D80
.L_F0A98:
    try .L_F0AAC
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_F0AAC:
    try .L_F0AC0
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_F0AC0:
    try .L_F0AD4
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_F0AD4:
    try .L_F0AE8
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_F0AE8:
    do_move_side 0, 0x1D40
.L_F0AF0:
    try .L_F0B04
      if_answer 6
      goto .L_F0B14
.L_F0B04:
    no_move
.L_F0B08:
    try .L_F0C40
      if_answer 5
.L_F0B14:
      or_else .L_F0C3C
        if_no_answer 0
        try .L_F0B44
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_F0B44:
        try .L_F0B6C
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_F0B6C:
        try .L_F0B88
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_F0B88:
        try .L_F0BAC
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_F0BAC:
        try .L_F0BD4
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_F0BD4:
        try .L_F0BF0
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_F0BF0:
        try .L_F0C0C
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_F0C0C:
        try .L_F0C28
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_F0C28:
        try .L_F0C3C
          held_now 0
          if_answer 30
          do_answer
.L_F0C3C:
      no_move
.L_F0C40:
    no_move

# KUHN (12)
entry   kuhn12_command_script
    case 1, .L_F0E4C
    case 2, .L_F134C
    case 3, .L_F1770
    case 5, .L_F1510
    case 6, .L_F1BA0
    case 7, .L_F1C48
    case 0, .L_F1E4C
    case 8, .L_F1E34
    case 0x20001, .L_F1EF4
    case 0x20002, .L_F1F50
    case 0x40001, .L_F1FEC
    case 0x40002, .L_F1FFC
    case 0x10001, .L_F2034
    case 0x10002, .L_F205C
    case 0x30001, .L_F20E0
    case 0x30002, .L_F211C
    case 0x20005, .L_F1F14
    case 0x20006, .L_F1F50
    case 0x40005, .L_F1FEC
    case 0x40006, .L_F1FFC
    case 0x10005, .L_F2034
    case 0x10006, .L_F205C
    case 0x30005, .L_F20E0
    case 0x30006, .L_F211C
    case 0x20003, .L_F1EF4
    case 0x40003, .L_F1FEC
    case 0x10003, .L_F2034
    case 0x30003, .L_F20E0
    case 0x20007, .L_F1EF4
    case 0x40007, .L_F1FEC
    case 0x10007, .L_F2034
    case 0x30007, .L_F2068
    case 0x50005, .L_F230C
    case 0x50007, .L_F2324
    case 0x90007, .L_F21C4
    case 0xa0000, .L_F22B4
    case 0x60001, .L_F0E4C
    case 0x60002, .L_F134C
    case 0x60003, .L_F1770
    case 0x60005, .L_F1510
    case 0x60006, .L_F1BA0
    case 0x60007, .L_F1C48
    case 0x30000, .L_F21B4
    no_move
.L_F0E4C:
    or_else .L_F0E60
      if_status 28
      do_move M_LAU_D_HAND
.L_F0E60:
    or_else .L_F0EB8
      if_mode 0
.L_F0E6C:
      try .L_F0E80
        held DOWN
        do_move M_SY_RPU
.L_F0E80:
      then .L_F0E90
      do_move M_RPU_00
.L_F0E90:
      case 1, .L_F0EA0
      no_move
.L_F0EA0:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TA_PUNCH_J01
.L_F0EB8:
    by_stick .L_F0EC8, .L_F10F8, .L_F1208
.L_F0EC8:
    try .L_F0F34
      within 31
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      then .L_F0F00
      do_move M_LAU_SYAKA_LL
.L_F0F00:
      case 1, .L_F0F14
      look_again .L_F0F00
.L_F0F14:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_F125C
      do_move M_LAU_SYAJOLL_PU
.L_F0F34:
    try .L_F0F54
      within 16
      held FORWARD + DOWN
      allow FORWARD + BACK + DOWN, 255
      held BACK + DOWN
      do_move M_WOLF_SY_RARI
.L_F0F54:
    try .L_F0F7C
      within 31
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held BACK
      held 0
      do_move M_TOU_SENSIPPO_UNDER
.L_F0F7C:
    try .L_F0FA0
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      do_move M_ST_PU_05_M_VF3
.L_F0FA0:
    try .L_F0FF4
      if_flag 8
      held FORWARD + DOWN
      then .L_F0FC0
      do_move M_LAU_SYAJO_L
.L_F0FC0:
      case 1, .L_F0FD4
      look_again .L_F0FC0
.L_F0FD4:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_F125C
      do_move M_LAU_SYAJO_PU
.L_F0FF4:
    try .L_F1084
      held FORWARD + DOWN
      then .L_F1010
      do_move M_PAI_SY_PUKI01
.L_F1010:
      case 1, .L_F1024
      look_again .L_F1010
.L_F1024:
      try .L_F1048
        held FORWARD + DOWN
        wait_frame 0x1A2E
        then .L_F0FC0
        do_move M_LAU_SYAJO_L
.L_F1048:
      wait_frame 0x1A2E
      then .L_F1074
      do_move M_PAI_SY_PUKI02

      case 1, .L_F1074
      look_again .L_F1048
.L_F1074:
      wait_frame 0x1A2E
      do_move M_PAI_SY_PUKI_03
.L_F1084:
    try .L_F10A8
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_move M_TOU_SENSIPPO
.L_F10A8:
    try .L_F10F0
      within 6
      if_no_flag 8
      pressed FORWARD
      then .L_F10CC
      do_move M_SARAH_HIJI_LL_01
.L_F10CC:
      case 2, .L_F12D4
      look_again .L_F10CC

      wait_frame 0x1A2E
      do_move M_TA_HIJI_HIZA_00
.L_F10F0:
    goto .L_F1208
.L_F10F8:
    try .L_F1138
      held BACK + DOWN
      then .L_F1114
      do_move M_AI_PU_H_CHOP_01
.L_F1114:
      case 1, .L_F1128
      look_again .L_F1114
.L_F1128:
      wait_frame 0x1A2E
      do_move M_AI_PU_H_CHOP_02
.L_F1138:
    try .L_F1208
      button_free BIT_DOWN
      held BACK
      then .L_F1164
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_STRAIGHT
.L_F1164:
      case 1, .L_F1184
      case 7, .L_F11BC
      look_again .L_F1164
.L_F1184:
      try .L_F11B8
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_F1164
        count_hit 0x6076
        do_move M_TA_GU_STRAIGHT
.L_F11B8:
      no_move
.L_F11BC:
      try .L_F1204
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_F1D24
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_F1204:
      no_move
.L_F1208:
    try .L_F1224
      if_mode 7
      within 8
      pressed DOWN
      do_move M_DAT_PUNCH_00
.L_F1224:
    try .L_F1238
      button_held BIT_DOWN
      do_move M_SY_PU_SYO_L_2
.L_F1238:
    try .L_F124C
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_F124C:
    then .L_F125C
    do_move M_JACKY_PU_01_VF3
.L_F125C:
    case 1, .L_F1270
    look_again .L_F125C
.L_F1270:
    wait_frame 0x1A2E
    then .L_F1288
    do_move M_JACKY_PU_03_VF3
.L_F1288:
    case 1, .L_F129C
    look_again .L_F1288
.L_F129C:
    wait_frame 0x1A2E
    then .L_F12B4
    do_move M_JACKY_PP_HIJI
.L_F12B4:
    case 2, .L_F12D4
    case 6, .L_F132C
    look_again .L_F12B4
.L_F12D4:
    try .L_F12F0
      held BACK + UP
      wait_frame 0x1A2E
      do_move M_SUSO_DKKI
.L_F12F0:
    try .L_F131C
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      wait_frame 0x1A2E, 2
      do_move M_S_KERI
.L_F131C:
    wait_frame 0x1A2E
    do_move M_TA_HIJI_HIZA_00
.L_F132C:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_F1BE8
    do_move M_AK_TA_PUKI_01
.L_F134C:
    or_else .L_F1374
      if_mode 7
      try .L_F1374
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_DAT_KAKATO_JAP, 0x1F00
.L_F1374:
    or_else .L_F139C
      if_status 28
      try .L_F1394
        button_held BIT_DOWN
        do_move M_SLIDING_00
.L_F1394:
      do_move M_TA_KI_HIZA_RUN
.L_F139C:
    or_else .L_F13CC
      if_mode 0
.L_F13A8:
      try .L_F13BC
        button_held BIT_DOWN
        do_move M_SY_RKI_00
.L_F13BC:
      try .L_F13CC
        do_move M_RKI_00
.L_F13CC:
    by_stick .L_F13DC, .L_F1438, .L_F1438
.L_F13DC:
    try .L_F1400
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      do_move M_S_KERI
.L_F1400:
    from_frame 0
    try .L_F1430
      held FORWARD + DOWN
      then .L_F1420
      do_move M_TA_MKI_JAP
.L_F1420:
      is 128
      do_move_forget M_CAN_TOE_KICK, 0x1A00
.L_F1430:
    goto .L_F1438
.L_F1438:
    try .L_F14C4
      button_held BIT_DOWN
      then .L_F1454
      do_move M_TOU_TP_351_01
.L_F1454:
      case 2, .L_F1474
      case 6, .L_F148C
      look_again .L_F1454
.L_F1474:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      do_move M_LION_DKK
.L_F148C:
      wait_frame 0x1A2E
      then .L_F14A4
      do_move M_LION_DKKG
.L_F14A4:
      is 6
      wait_frame 0x1A2E, 14
      then .L_F1BE8
      do_move M_AK_TA_PUKI_01
.L_F14C4:
    try .L_F14F0
      held FORWARD
      then .L_F14E0
      do_move M_TA_BAHN_KI_L
.L_F14E0:
      is 128
      do_move_forget M_CAN_KICK, 0x1A00
.L_F14F0:
    then .L_F1500
    do_move M_TA_BAHN_KI
.L_F1500:
    is 128
    do_move_forget M_CAN_KICK, 0x1A00
.L_F1510:
    or_else .L_F1598
      if_throw 22
      try .L_F1544
        held UP
        then .L_F1538
        do_move M_DMY_KU_BA_02_N, 0xC00
.L_F1538:
        is 128
        do_action_45
.L_F1544:
      try .L_F1560
        held DOWN
        then .L_F1538
        do_move M_DMY_KU_TA_EBI_NAGE, 0xC00
.L_F1560:
      try .L_F157C
        button_held BIT_FORWARD
        then .L_F1538
        do_move M_DMY_KU_JEF_INO_3P_NA, 0xC00
.L_F157C:
      try .L_F1598
        button_held BIT_BACK
        then .L_F1538
        do_move M_DMY_KU_TSST_N, 0xC00
.L_F1598:
    or_else .L_F15AC
      if_status 28
      do_move M_TACKLE_N
.L_F15AC:
    try .L_F15C0
      if_throw 6
      do_move M_ATOM_N, 0xC80
.L_F15C0:
    try .L_F15D4
      if_throw 7
      do_move M_ATOM_SY_N, 0xC80
.L_F15D4:
    try .L_F1624
      try .L_F1604
        if_throw 2
        try .L_F15FC
          if_flag 1
          do_move M_SARHA_RYK_NA, 0xC08
.L_F15FC:
        do_move M_DMY_SARHA_RYK_NA, 0xC08
.L_F1604:
      if_throw 4
      try .L_F161C
        if_flag 1
        do_move M_SARHA_LYK_NA, 0xC04
.L_F161C:
      do_move M_DMY_SARHA_LYK_NA, 0xC04
.L_F1624:
    or_else .L_F1638
      if_mode 0
      goto .L_F0E6C
.L_F1638:
    try .L_F1670
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, M_HIZAGERI3_N_WA, 0xC00, 0x40000000
.L_F1670:
    try .L_F169C
      within 32
      held DOWN
      allow UP, 255
      held UP
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_TA_EBI_NAGE, 0xC00, 0x80000000
.L_F169C:
    try .L_F16CC
      within 31
      pressed FORWARD
      allow BACK + DOWN, 4
      held BACK + DOWN
      allow BACK + DOWN, 4
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BA_02_N, 0xC00, 0x80000000
.L_F16CC:
    try .L_F16EC
      within 6
      pressed FORWARD
      do_throw M_PG_NG_MIS_00, 0x2F00, M_JEF_INO_3P_NA, 0xC00, 0x80000000
.L_F16EC:
    try .L_F1708
      held BACK
      do_throw M_PG_NG_MIS_00, 0x2F00, M_TSST_N, 0xC00, 0x80000000
.L_F1708:
    try .L_F171C
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_F171C:
    try .L_F176C
      try .L_F1740
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_BUTUKE_N, 0xC00, 0x8
.L_F1740:
      try .L_F175C
        if_throw 24
        do_throw M_PG_NG_MIS_00, 0x2F00, M_KOSURI_N, 0x1E01, 0x8
.L_F175C:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BAN_FURI_N, 0xC00, 0x80000000
.L_F176C:
    no_move
.L_F1770:
    or_else .L_F1784
      if_status 28
      do_move M_LAU_D_HAND
.L_F1784:
    or_else .L_F1798
      if_mode 0
      goto .L_F0E6C
.L_F1798:
    by_stick .L_F17A8, .L_F1814, .L_F1974
.L_F17A8:
    try .L_F17DC
      held FORWARD + DOWN
      then .L_F17C4
      do_move M_JEF_NISHI_DA_N
.L_F17C4:
      is 1
      wait_frame 0x1A2E
      do_move M_JEF_NISHI_DA_F
.L_F17DC:
    try .L_F1800
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_move M_AK_WHAND
.L_F1800:
    try .L_F1814
      held FORWARD
      do_move M_KAGE_HIJI_ROLL
.L_F1814:
    try .L_F18F4
      held BACK + DOWN
      then .L_F1830
      do_move M_JACKY_RISE_KI_01
.L_F1830:
      is 2
      wait_frame 0x1A2E
      before_frame 0x1A2E, 5
      then .L_F1858
      do_move M_JACKY_RISE_KI_02
.L_F1858:
      is 2
      wait_frame 0x1A2E, 1
      before_frame 0x1A2E, 6
      then .L_F1880
      do_move M_JACKY_RISE_KI_03
.L_F1880:
      is 2
      wait_frame 0x1A2E, 1
      before_frame 0x1A2E, 6
      then .L_F18A8
      do_move M_JACKY_RISE_KI_04
.L_F18A8:
      case 2, .L_F18B8
      no_move
.L_F18B8:
      try .L_F18DC
        button_held BIT_DOWN
        wait_frame 0x1A2E, 1
        before_frame 0x1A2E, 6
        do_move M_JACKY_RISE_KI_05_UNDER
.L_F18DC:
      wait_frame 0x1A2E, 1
      before_frame 0x1A2E, 6
      do_move M_JACKY_RISE_KI_05
.L_F18F4:
    try .L_F1974
      held BACK
      then .L_F1910
      do_move M_SUI_SUFA_010_01
.L_F1910:
      case 1, .L_F1930
      case 3, .L_F1930
      look_again .L_F1910
.L_F1930:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 12
      then .L_F1950
      do_move M_SUI_SUFA_010_02
.L_F1950:
      case 2, .L_F1964
      look_again .L_F1950
.L_F1964:
      wait_frame 0x1A2E
      do_move M_SUI_SUFA_010_03
.L_F1974:
    try .L_F1AA0
      held DOWN
      then .L_F1990
      do_move M_JACKY_LITE_KI_01
.L_F1990:
      case 1, .L_F19B0
      case 2, .L_F19C8
      look_again .L_F1990
.L_F19B0:
      wait_frame 0x1A2E
      then .L_F1010
      do_move M_PAI_SY_PUKI01
.L_F19C8:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 5
      then .L_F19E8
      do_move M_JACKY_LITE_KI_02
.L_F19E8:
      case 1, .L_F19B0
      case 2, .L_F1A08
      look_again .L_F19E8
.L_F1A08:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      then .L_F1A28
      do_move M_JACKY_LITE_KI_03
.L_F1A28:
      case 1, .L_F19B0
      case 2, .L_F1A48
      look_again .L_F1A28
.L_F1A48:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      then .L_F1A68
      do_move M_JACKY_LITE_KI_04
.L_F1A68:
      case 1, .L_F19B0
      case 2, .L_F1A88
      look_again .L_F1A68
.L_F1A88:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      do_move M_JACKY_LITE_KI_05
.L_F1AA0:
    then .L_F1AB0
    do_move M_BEAT_NUCKLE_00
.L_F1AB0:
    is 1
    wait_frame 0x1A2E
    then .L_F1AD0
    do_move M_BEAT_NUCKLE_01
.L_F1AD0:
    case 1, .L_F1AF0
    case 2, .L_F12D4
    look_again .L_F1AD0
.L_F1AF0:
    try .L_F1B14
      held FORWARD + DOWN
      wait_frame 0x1A2E
      then .L_F0F00
      do_move M_LAU_SYAKA_LL
.L_F1B14:
    wait_frame 0x1A2E
    then .L_F1B2C
    do_move M_BEAT_NUCKLE_00
.L_F1B2C:
    is 1
    wait_frame 0x1A2E
    then .L_F1B4C
    do_move M_BEAT_NUCKLE_01
.L_F1B4C:
    case 1, .L_F1B6C
    case 2, .L_F12D4
    look_again .L_F1B4C
.L_F1B6C:
    try .L_F1B90
      held FORWARD + DOWN
      wait_frame 0x1A2E
      then .L_F0F00
      do_move M_LAU_SYAKA_LL
.L_F1B90:
    wait_frame 0x1A2E
    do_move M_BEAT_NUCKLE_00
.L_F1BA0:
    or_else .L_F1BB4
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_F1BB4:
    or_else .L_F1BC8
      if_mode 0
      goto .L_F13A8
.L_F1BC8:
    by_stick .L_F1BD8, .L_F1BD8, .L_F1BD8
.L_F1BD8:
    then .L_F1BE8
    do_move M_AK_TA_PUKI_01
.L_F1BE8:
    case 1, .L_F1BFC
    look_again .L_F1BE8
.L_F1BFC:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 12
    then .L_F1C1C
    do_move M_AK_TA_PUKI_02
.L_F1C1C:
    case 3, .L_F1C30
    look_again .L_F1C1C
.L_F1C30:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    do_move M_TETSUZAN
.L_F1C48:
    or_else .L_F1C5C
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_F1C5C:
    or_else .L_F1C70
      if_mode 0
      goto .L_F0E6C
.L_F1C70:
    try .L_F1CBC
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_F1CB4
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_F1CB4:
      do_move M_HAZUSI_A2
.L_F1CBC:
    try .L_F1CDC
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_SKO_STR_KAN
.L_F1CDC:
    try .L_F1CF8
      then .L_F1D24
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_F1CF8:
    try .L_F1E30
      then .L_F1D24
      try .L_F1D1C
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_F1D1C:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_F1D24:
      case 1, .L_F1DE4
      case 2, .L_F1E14
      case 7, .L_F1D50
      look_again .L_F1D24
.L_F1D50:
      try .L_F1DA0
        if_no_flag 1
        try .L_F1D84
          if_no_flag 6
          try .L_F1D7C
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_F1D7C:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_F1D84:
        try .L_F1D98
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_F1D98:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_F1DA0:
      try .L_F1DC8
        if_no_flag 6
        try .L_F1DC0
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_F1DC0:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_F1DC8:
      try .L_F1DDC
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_F1DDC:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_F1DE4:
      try .L_F1DF8
        held FORWARD
        do_after_shift M_GA_STRAIGHT
.L_F1DF8:
      try .L_F1E0C
        held BACK
        do_after_shift M_GA_UPPER
.L_F1E0C:
      do_after_shift M_GA_HIJI
.L_F1E14:
      try .L_F1E28
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_F1E28:
      do_after_shift M_GA_HIZA_MID
.L_F1E30:
    no_move
.L_F1E34:
    try .L_F1E48
      held BACK
      do_move M_TYOHATU_I
.L_F1E48:
    no_move
.L_F1E4C:
    try .L_F1E6C
      pressed DOWN
      within 12
      held 0
      pressed DOWN
      do_move M_TA_CHANGE_LR
.L_F1E6C:
    try .L_F1E8C
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_F1E8C:
    try .L_F1EAC
      pressed BACK
      within 12
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_F1EAC:
    try .L_F1ED4
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_F1ED4:
    held BACK + DOWN
    if_flag 8
    within 12
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_F1EF4:
    try .L_F1F0C
      if_mode 7
      do_move_flags M_HEAD_ATTACK_1_NG, 0x700, 0x28000000
.L_F1F0C:
    do_move M_TOU_TP_502_03_VF3
.L_F1F14:
    try .L_F1F30
      if_action_bit 15
      do_throw M_SARA_FACNEK_MISS, 0x2F00, M_SARA_FACNEK_NA, 0xC00, 0x80000000
.L_F1F30:
    try .L_F1F48
      if_mode 7
      do_move_flags M_HEAD_ATTACK_1_NG, 0x700, 0x28000000
.L_F1F48:
    do_move M_TOU_TP_502_03_VF3
.L_F1F50:
    try .L_F1F68
      if_noted 20
      if_action_bit 14
      do_move M_SUSO_DKKI
.L_F1F68:
    try .L_F1F84
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_F1F84:
    try .L_F1F9C
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_F1F9C:
    or_else .L_F1FB4
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_F1FB4:
    try .L_F1FC8
      if_action_bit 14
      do_move M_SUSO_DKKI
.L_F1FC8:
    try .L_F1FE0
      if_action_bit 15
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_F1FE0:
    do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_F1FEC:
    do_move_in_air M_SJU_PU_00, 0x700, 0x30000000

    no_move
.L_F1FFC:
    try .L_F2010
      do_move_in_air M_JUS_DKMKI_01, 0x700, 0x20000000
.L_F2010:
    try .L_F2028
      button_held BIT_DOWN
      do_move_in_air M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_F2028:
    do_move_in_air M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_F2034:
    try .L_F204C
      if_mode 7
      do_move_flags M_HEAD_ATTACK_1_NG, 0x700, 0x28000000
.L_F204C:
    do_move_in_air M_JU_PU_DH, 0x700, 0x0

    no_move
.L_F205C:
    do_move_flags M_JU_KI_START, 0x700, 0x0
.L_F2068:
    try .L_F21B0
      if_not_noted 11
      try .L_F20DC
        if_no_flag 30
        try .L_F20B4
          if_no_mode 0
          within 24
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          allow BACK + DOWN, 255
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          do_move M_HAZUSI_AIR, 0x700
.L_F20B4:
        within 24
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        allow BACK + DOWN, 255
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        do_move M_DMY_HAZUSI_AIR, 0x700
.L_F20DC:
      no_move
.L_F20E0:
      try .L_F21B0
        if_not_noted 11
        try .L_F2104
          button_held BIT_DOWN
          do_move_on_landing M_JUS_D_KNACKLE_DK, 0x700, 0x0
.L_F2104:
        try .L_F2118
          do_move_in_air M_SJU_PU_DH, 0x700, 0x10000000
.L_F2118:
        no_move
.L_F211C:
        try .L_F21B0
          if_not_noted 11
          try .L_F2140
            button_held BIT_BACK
            do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_F2140:
          try .L_F2158
            button_held BIT_FORWARD
            do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_F2158:
          try .L_F2170
            button_held BIT_DOWN
            do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_F2170:
          try .L_F2184
            do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_F2184:
          try .L_F219C
            button_held BIT_DOWN
            do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_F219C:
          try .L_F21B0
            do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_F21B0:
    no_move
.L_F21B4:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_F21C4:
    try .L_F21E8
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_F21E8:
    try .L_F220C
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_F220C:
    try .L_F2220
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_F2220:
    try .L_F2234
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_F2234:
    try .L_F2248
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_F2248:
    try .L_F225C
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_F225C:
    try .L_F2270
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_F2270:
    try .L_F2284
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_F2284:
    try .L_F2298
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_F2298:
    try .L_F22AC
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_F22AC:
    do_move_side 0, 0x1D80
.L_F22B4:
    try .L_F22C8
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_F22C8:
    try .L_F22DC
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_F22DC:
    try .L_F22F0
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_F22F0:
    try .L_F2304
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_F2304:
    do_move_side 0, 0x1D40
.L_F230C:
    try .L_F2320
      if_answer 6
      goto .L_F2330
.L_F2320:
    no_move
.L_F2324:
    try .L_F245C
      if_answer 5
.L_F2330:
      or_else .L_F2458
        if_no_answer 0
        try .L_F2360
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_F2360:
        try .L_F2388
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_F2388:
        try .L_F23A4
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_F23A4:
        try .L_F23C8
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_F23C8:
        try .L_F23F0
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_F23F0:
        try .L_F240C
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_F240C:
        try .L_F2428
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_F2428:
        try .L_F2444
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_F2444:
        try .L_F2458
          held_now 0
          if_answer 30
          do_answer
.L_F2458:
      no_move
.L_F245C:
    no_move

# GRACE
entry   grace_command_script
    case 1, .L_F2668
    case 2, .L_F2A98
    case 3, .L_F3180
    case 5, .L_F2EF0
    case 6, .L_F31C4
    case 7, .L_F369C
    case 0, .L_F3878
    case 8, .L_F3860
    case 0x20001, .L_F3900
    case 0x20002, .L_F3924
    case 0x40001, .L_F39B8
    case 0x40002, .L_F39BC
    case 0x10001, .L_F39E0
    case 0x10002, .L_F3A08
    case 0x30001, .L_F3A14
    case 0x30002, .L_F3A48
    case 0x20005, .L_F3900
    case 0x20006, .L_F3924
    case 0x40005, .L_F39B8
    case 0x40006, .L_F39BC
    case 0x10005, .L_F39E0
    case 0x10006, .L_F3A08
    case 0x30005, .L_F3A14
    case 0x30006, .L_F3AE0
    case 0x20003, .L_F3900
    case 0x40003, .L_F39B8
    case 0x10003, .L_F39E0
    case 0x30003, .L_F3A14
    case 0x20007, .L_F3900
    case 0x40007, .L_F39B8
    case 0x10007, .L_F39E0
    case 0x30007, .L_F3B78
    case 0x50005, .L_F3D6C
    case 0x50007, .L_F3D84
    case 0x90007, .L_F3C24
    case 0xa0000, .L_F3D14
    case 0x60001, .L_F2668
    case 0x60002, .L_F2A98
    case 0x60003, .L_F3180
    case 0x60005, .L_F2EF0
    case 0x60006, .L_F31C4
    case 0x60007, .L_F369C
    case 0x30000, .L_F3C14
    no_move
.L_F2668:
    or_else .L_F267C
      if_status 28
      do_move M_TA_PU_BODY
.L_F267C:
    or_else .L_F26E8
      if_mode 0
.L_F2688:
      try .L_F269C
        held DOWN
        do_move M_SY_RPU
.L_F269C:
      then .L_F26AC
      do_move M_RPU_00
.L_F26AC:
      case 1, .L_F26BC
      no_move
.L_F26BC:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F2924
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_GRE1
.L_F26E8:
    by_stick .L_F26F8, .L_F2724, .L_F282C
.L_F26F8:
    try .L_F271C
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      do_move M_GRA_BINTA
.L_F271C:
    goto .L_F282C
.L_F2724:
    try .L_F282C
      held BACK
      then .L_F274C
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAT_GRA_BINTA
.L_F274C:
      case 1, .L_F2778
      case 2, .L_F27A8
      case 7, .L_F27E0
      look_again .L_F274C
.L_F2778:
      try .L_F27A4
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        then .L_F274C
        count_hit 0x6076
        do_move M_GAT_GRA_BINTA
.L_F27A4:
      no_move
.L_F27A8:
      try .L_F27DC
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_F274C
        count_hit 0x6076
        do_move M_TA_GU_MDKI
.L_F27DC:
      no_move
.L_F27E0:
      try .L_F2828
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_F3778
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_F2828:
      no_move
.L_F282C:
    try .L_F2874
      button_held BIT_DOWN
      then .L_F2848
      do_move M_SY_PU_SYO_L_2
.L_F2848:
      case 2, .L_F285C
      look_again .L_F2848
.L_F285C:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_SY_PU_SY_SKI
.L_F2874:
    try .L_F2888
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_F2888:
    try .L_F28B4
      nearer_than 1.3
      then .L_F2924
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_00
.L_F28B4:
    try .L_F28DC
      held FORWARD
      then .L_F2924
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_GRE2
.L_F28DC:
    try .L_F2908
      farther_than 2.0
      then .L_F2924
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_GRE2
.L_F2908:
    then .L_F2924
    follow_throw 0x1, 0x2C
    do_move M_TA_PUNCH_GRE1
.L_F2924:
    case 1, .L_F29CC
    case 2, .L_F2944
    look_again .L_F2924
.L_F2944:
    try .L_F296C
      within 16
      held DOWN
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_PU_SY_SKI
.L_F296C:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    then .L_F298C
    do_move M_PK
.L_F298C:
    case 2, .L_F29AC
    case 128, .L_F29C4
    look_again .L_F298C
.L_F29AC:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 12
    do_move M_HI_MD_KI
.L_F29C4:
    do_move_forget M_CAN_PK, 0x1A00
.L_F29CC:
    wait_frame 0x1A2E
    then .L_F29E4
    do_move M_TA_PUNCH_11
.L_F29E4:
    case 1, .L_F2A04
    case 2, .L_F2A6C
    look_again .L_F29E4
.L_F2A04:
    wait_frame 0x1A2E
    then .L_F2A1C
    do_move M_TA_PUNCH_12
.L_F2A1C:
    case 1, .L_F2A30
    look_again .L_F2A1C
.L_F2A30:
    wait_frame 0x1A2E
    then .L_F2A48
    do_move M_TA_PUNCH_13
.L_F2A48:
    case 1, .L_F2A5C
    look_again .L_F2A48
.L_F2A5C:
    wait_frame 0x1A2E
    do_move M_TA_PUNCH_14
.L_F2A6C:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_F274C
    load 0
    store_b 0x6076
    store_h 0x6074
    do_move M_TA_GU_MDKI
.L_F2A98:
    or_else .L_F2AC0
      if_mode 7
      try .L_F2AC0
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_SPIN_KAKATO_DAT, 0x1F00
.L_F2AC0:
    or_else .L_F2AE8
      if_status 28
      try .L_F2AE0
        button_held BIT_DOWN
        do_move M_SLIDING_00
.L_F2AE0:
      do_move M_TA_KI_MID_RUN
.L_F2AE8:
    or_else .L_F2B20
      if_mode 0
.L_F2AF4:
      try .L_F2B08
        button_held BIT_DOWN
        do_move M_SY_RKI_00
.L_F2B08:
      try .L_F2B20
        then .L_F34F0
        do_move M_RKI_00
.L_F2B20:
    by_stick .L_F2B30, .L_F2C24, .L_F2CC0
.L_F2B30:
    from_frame 0
    try .L_F2B60
      allow FORWARD + DOWN, 2
      within 24
      held FORWARD + DOWN
      held DOWN
      allow FORWARD + BACK + DOWN, 4
      held FORWARD
      held 0
      do_move M_TA_UP_KICK03
.L_F2B60:
    try .L_F2BE4
      held FORWARD + DOWN
      then .L_F2B7C
      do_move M_TA_KI_CHU_MID
.L_F2B7C:
      case 2, .L_F2B90
      look_again .L_F2B7C
.L_F2B90:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      follow 3, 20, .L_F2BB4
      do_move M_TA_CHU_KI_SKI
.L_F2BB4:
      case 2, .L_F2BC8
      look_again .L_F2BB4
.L_F2BC8:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 14
      forget_follow
      do_move M_TA_KI_KAKATO_B
.L_F2BE4:
    try .L_F2C1C
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      follow 1, 4, .L_F2CF8
      then .L_F2D4C
      do_move M_SPIN_KAKATO
.L_F2C1C:
    goto .L_F2CC0
.L_F2C24:
    try .L_F2C94
      held BACK + DOWN
      then .L_F2C4C
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAS_LOW_SPKI
.L_F2C4C:
      case 2, .L_F2C60
      look_again .L_F2C4C
.L_F2C60:
      try .L_F2C90
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_F2C4C
        count_hit 0x6076
        do_move M_GAS_LOW_SPKI
.L_F2C90:
      no_move
.L_F2C94:
    try .L_F2CC0
      button_free BIT_DOWN
      held BACK
      then .L_F274C
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_MDKI
.L_F2CC0:
    try .L_F2DEC
      within 32
      held DOWN
      allow UP, 255
      held UP
      held 0
      follow 1, 4, .L_F2CF8
      then .L_F2D4C
      do_move M_TA_KAKATO_GRA
.L_F2CF8:
      case 6, .L_F2D0C
      look_again .L_F2CF8
.L_F2D0C:
      try .L_F2D44
        held BACK + UP
        wait_frame 0x1A2E
        before_frame 0x1A2E, 10
        forget_follow
        load_foe_w 0x6C
        case_bits 0x80A0000, .L_F2D44
        do_move M_SPIN_KAKATO_02
.L_F2D44:
      forget_follow
      no_move
.L_F2D4C:
      case 2, .L_F2D60
      look_again .L_F2D4C
.L_F2D60:
      try .L_F2D94
        within 8
        pressed UP
        wait_frame 0x1A2E
        before_frame 0x1A2E
        forget_follow
        then .L_F3994
        do_move M_KAKATO_ROLL_KICK
.L_F2D94:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      forget_follow
      then .L_F2DB8
      do_move M_KAKATO_HIKI
.L_F2DB8:
      case 2, .L_F2DCC
      look_again .L_F2DB8
.L_F2DCC:
      within 6
      pressed DOWN
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_KKT_HIKI_KKT
.L_F2DEC:
    try .L_F2E00
      button_held BIT_DOWN
      do_move M_SY_SKI_VLOW
.L_F2E00:
    try .L_F2E1C
      held FORWARD
      then .L_F2E2C
      do_move M_TA_KI_SYO_LL2
.L_F2E1C:
    then .L_F2E2C
    do_move M_TA_KI_SYO_L2
.L_F2E2C:
    case 1, .L_F2E7C
    case 2, .L_F2E9C
    case 6, .L_F2E64
    case 128, .L_F2EE8
    look_again .L_F2E2C
.L_F2E64:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_TA_KI_UPKI
.L_F2E7C:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_F2924
    do_move M_SA_HKI_STP
.L_F2E9C:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_F2EBC
    do_move M_DMY_HI_MD_KI_B
.L_F2EBC:
    case 2, .L_F2ED0
    look_again .L_F2EBC
.L_F2ED0:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_GRACE_KKK
.L_F2EE8:
    do_move_forget M_CAN_KICK, 0x1A00
.L_F2EF0:
    or_else .L_F2F78
      if_throw 22
      try .L_F2F24
        held UP
        then .L_F2F18
        do_move M_DMY_G_TRD_N_EP, 0xC00
.L_F2F18:
        is 128
        do_action_45
.L_F2F24:
      try .L_F2F40
        held DOWN
        then .L_F2F18
        do_move M_DMY_SUKUI_N, 0xC00
.L_F2F40:
      try .L_F2F5C
        button_held BIT_FORWARD
        then .L_F2F18
        do_move M_DMY_G_LEGS_N_EP, 0xC00
.L_F2F5C:
      try .L_F2F78
        button_held BIT_BACK
        then .L_F2F18
        do_move M_DMY_ARM_BREAK_N, 0xC00
.L_F2F78:
    or_else .L_F2F8C
      if_status 28
      do_move M_TACKLE_N
.L_F2F8C:
    try .L_F2FA0
      if_throw 6
      do_move M_HASE_N, 0xC80
.L_F2FA0:
    try .L_F2FB4
      if_throw 7
      do_move M_HASE_SYA_N, 0xC80
.L_F2FB4:
    try .L_F3004
      try .L_F2FE4
        if_throw 2
        try .L_F2FDC
          if_flag 1
          do_move M_R_FLANKEN_N, 0xC08
.L_F2FDC:
        do_move M_DMY_R_FLANKEN_N, 0xC08
.L_F2FE4:
      if_throw 4
      try .L_F2FFC
        if_flag 1
        do_move M_L_FLANKEN_N, 0xC04
.L_F2FFC:
      do_move M_DMY_L_FLANKEN_N, 0xC04
.L_F3004:
    or_else .L_F3018
      if_mode 0
      goto .L_F2688
.L_F3018:
    try .L_F3050
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, 19320, 0xC00, 0x40000000
.L_F3050:
    try .L_F307C
      within 24
      held BACK
      allow FORWARD, 255
      held FORWARD
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_ARM_BREAK_N, 0xC00, 0x80000000
.L_F307C:
    try .L_F30A4
      within 24
      held BACK
      allow BACK + DOWN, 6
      held DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_SUKUI_N, 0xC00, 0x80000000
.L_F30A4:
    try .L_F30C0
      held BACK + DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_SEXY_BRONCO_SP_NA, 0xC00, 0x80000000
.L_F30C0:
    try .L_F30EC
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_G_TRD_N_EP, 0xC00, 0x80000000
.L_F30EC:
    try .L_F311C
      within 31
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_G_LEGS_N_EP, 0xC00, 0x80000000
.L_F311C:
    try .L_F3130
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_F3130:
    try .L_F3180
      try .L_F3154
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_BUTUKE_N, 0xC00, 0x8
.L_F3154:
      try .L_F3170
        if_throw 24
        do_throw M_PG_NG_MIS_00, 0x2F00, M_DROP_WAL_N, 0x1E01, 0x8
.L_F3170:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_ATTA_GU_N, 0xC00, 0x80000000
.L_F3180:
    or_else .L_F3194
      if_status 28
      do_move M_TA_PU_BODY
.L_F3194:
    or_else .L_F31A8
      if_mode 0
      goto .L_F2688
.L_F31A8:
    by_stick .L_F31B8, .L_F31B8, .L_F31B8
.L_F31B8:
    do_move M_DMY_TA_CHOP_PUNCH

    no_move
.L_F31C4:
    or_else .L_F31D8
      if_status 28
      do_move M_TA_KI_ROLL_RUN
.L_F31D8:
    or_else .L_F31EC
      if_mode 0
      goto .L_F2AF4
.L_F31EC:
    by_stick .L_F31FC, .L_F32CC, .L_F3370
.L_F31FC:
    try .L_F3284
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      then .L_F3228
      do_move M_SINGLE_ACCELL
.L_F3228:
      case 2, .L_F326C
      case 6, .L_F326C
      case 7, .L_F3254
      look_again .L_F3228
.L_F3254:
      wait_frame 0x1A2E, -40
      before_frame 0x1A2E, -40
      do_move M_ACCELL_CANCEL
.L_F326C:
      wait_frame 0x1A2E, -40
      before_frame 0x1A2E, -40
      do_move M_DOUBL_ACCELL
.L_F3284:
    try .L_F32CC
      held FORWARD
      then .L_F32A0
      do_move M_SKATE_KI_00
.L_F32A0:
      case 2, .L_F32B4
      look_again .L_F32A0
.L_F32B4:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_SKATE_KI_01
.L_F32CC:
    try .L_F3370
      if_throw 25
      within 8
      pressed BACK
      within 16
      held 0
      pressed BACK
      then .L_F32FC
      do_move M_GRACE_KABE_NIGE01
.L_F32FC:
      case 2, .L_F331C
      case 7, .L_F3358
      look_again .L_F32FC
.L_F331C:
      try .L_F3340
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_GRACE_KABE_NIGE03_EP
.L_F3340:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_GRACE_KABE_NIGE02
.L_F3358:
      wait_frame 0x1A2C
      before_frame 0x1A2C
      do_move M_GRACE_KABE_NIGE_F
.L_F3370:
    try .L_F34E0
      button_held BIT_DOWN
      then .L_F338C
      do_move M_SY_SKI_GRA
.L_F338C:
      case 6, .L_F33AC
      case 2, .L_F33D8
      look_again .L_F338C
.L_F33AC:
      try .L_F33D4
        wait_frame 0x1A2E
        before_frame 0x1A2E, 12
        then .L_F34F0
        do_move M_SY_SKI_TA_KI
.L_F33D4:
      no_move
.L_F33D8:
      try .L_F3400
        wait_frame 0x1A2E
        before_frame 0x1A2E, 12
        then .L_F3404
        do_move M_SY_SKI_GRA02
.L_F3400:
      no_move
.L_F3404:
      case 6, .L_F33AC
      case 2, .L_F3424
      look_again .L_F3404
.L_F3424:
      try .L_F344C
        wait_frame 0x1A2E
        before_frame 0x1A2E, 12
        then .L_F3450
        do_move M_SY_SKI_GRA03
.L_F344C:
      no_move
.L_F3450:
      case 2, .L_F3470
      case 6, .L_F33AC
      look_again .L_F3450
.L_F3470:
      try .L_F3498
        wait_frame 0x1A2E
        before_frame 0x1A2E, 12
        then .L_F349C
        do_move M_SY_SKI_GRA02
.L_F3498:
      no_move
.L_F349C:
      case 2, .L_F34BC
      case 6, .L_F33AC
      look_again .L_F349C
.L_F34BC:
      try .L_F34DC
        wait_frame 0x1A2E
        before_frame 0x1A2E, 12
        do_move M_SY_SKI_GRA03
.L_F34DC:
      no_move
.L_F34E0:
    then .L_F34F0
    do_move M_TA_KICK00_GRA
.L_F34F0:
    case 2, .L_F35F0
    case 6, .L_F3510
    look_again .L_F34F0
.L_F3510:
    try .L_F35F0
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F3538
      do_move M_TA_KICK01_GRA
.L_F3538:
      case 2, .L_F35C8
      case 6, .L_F357C
      case 7, .L_F3564
      look_again .L_F3538
.L_F3564:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TA_KICK01B_GRA
.L_F357C:
      try .L_F35A0
        button_held BIT_UP
        wait_frame 0x1A2E
        before_frame 0x1A2E, 10
        do_move M_GRA_KICK02_SHELL
.L_F35A0:
      try .L_F35C4
        button_held BIT_FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E, 10
        do_move M_TA_KICK02N_GRA
.L_F35C4:
      no_move
.L_F35C8:
      try .L_F35EC
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 10
        do_move M_TA_KICK02_GRA
.L_F35EC:
      no_move
.L_F35F0:
    try .L_F363C
      within 6
      pressed FORWARD + DOWN
      wait_frame 0x1A2E
      then .L_F3618
      do_move M_TA_KI_MKI_GRA
.L_F3618:
      case 2, .L_F362C
      look_again .L_F3618
.L_F362C:
      wait_frame 0x1A2E, 2
      do_move M_HKIMKI_HIKI
.L_F363C:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 12
    then .L_F365C
    do_move M_TA_MHKI_KI
.L_F365C:
    case 2, .L_F367C
    case 128, .L_F3694
    look_again .L_F365C
.L_F367C:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_TA_KI_UPKI
.L_F3694:
    do_move_forget M_CAN_PK, 0x1A00
.L_F369C:
    or_else .L_F36B0
      if_status 28
      do_move M_TA_KI_ROLL_RUN
.L_F36B0:
    or_else .L_F36C4
      if_mode 0
      goto .L_F2688
.L_F36C4:
    try .L_F3710
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_F3708
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_F3708:
      do_move M_HAZUSI_A2
.L_F3710:
    try .L_F3730
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_SKO_ACCELL
.L_F3730:
    try .L_F374C
      then .L_F3778
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_F374C:
    try .L_F385C
      then .L_F3778
      try .L_F3770
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_F3770:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_F3778:
      case 1, .L_F3838
      case 2, .L_F3840
      case 7, .L_F37A4
      look_again .L_F3778
.L_F37A4:
      try .L_F37F4
        if_no_flag 1
        try .L_F37D8
          if_no_flag 6
          try .L_F37D0
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_F37D0:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_F37D8:
        try .L_F37EC
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_F37EC:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_F37F4:
      try .L_F381C
        if_no_flag 6
        try .L_F3814
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_F3814:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_F381C:
      try .L_F3830
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_F3830:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_F3838:
      do_after_shift M_GRA_BINTA
.L_F3840:
      try .L_F3854
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_F3854:
      do_after_shift M_TA_UP_KICK03
.L_F385C:
    no_move
.L_F3860:
    try .L_F3874
      held BACK
      do_move M_TYOHATU_C
.L_F3874:
    no_move
.L_F3878:
    try .L_F3898
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_F3898:
    try .L_F38B8
      pressed BACK
      within 12
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_F38B8:
    try .L_F38E0
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_F38E0:
    held BACK + DOWN
    if_flag 8
    within 12
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_F3900:
    try .L_F3918
      if_mode 7
      do_move_flags M_DAT_ROLL_MISS, 0x700, 0x28000000
.L_F3918:
    do_move_flags M_SJU_PU_DH, 0x700, 0x30000000
.L_F3924:
    try .L_F393C
      if_noted 20
      if_action_bit 14
      do_move M_SUSO_DKKI
.L_F393C:
    or_else .L_F3954
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_F3954:
    try .L_F3968
      if_action_bit 14
      do_move M_SUSO_DKKI
.L_F3968:
    try .L_F3984
      if_action_bit 15
      then .L_F3994
      do_move M_TA_ROLL_KIL_GRA
.L_F3984:
    then .L_F3994
    do_move M_TA_ROLL_KI_GRA
.L_F3994:
    is 2
    held BACK + UP
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_ROLL_KI_SUSO_KI
.L_F39B8:
    no_move
.L_F39BC:
    try .L_F39D4
      button_held BIT_DOWN
      do_move_in_air M_JUL_SKI_LOW, 0x700, 0x30000000
.L_F39D4:
    do_move_in_air M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_F39E0:
    try .L_F39F8
      if_mode 7
      do_move_flags M_DAT_ROLL_MISS, 0x700, 0x28000000
.L_F39F8:
    do_move_flags M_JU_PU_DH, 0x700, 0x0

    no_move
.L_F3A08:
    do_move_flags M_JU_KI_START, 0x700, 0x0
.L_F3A14:
    try .L_F3C10
      if_not_noted 11
      try .L_F3A38
        button_held BIT_FORWARD
        do_move_in_air M_SJU_PU_DH, 0x700, 0x10000000
.L_F3A38:
      do_move_in_air M_SJU_PU_DH, 0x700, 0x10000000

      no_move
.L_F3A48:
      try .L_F3C10
        if_not_noted 11
        try .L_F3A6C
          button_held BIT_BACK
          do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_F3A6C:
        try .L_F3A84
          button_held BIT_FORWARD
          do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_F3A84:
        try .L_F3A9C
          button_held BIT_DOWN
          do_move_on_landing M_AIR_KAKATO, 0x700, 0x0
.L_F3A9C:
        try .L_F3AB0
          do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_F3AB0:
        try .L_F3AC8
          button_held BIT_DOWN
          do_move_in_air M_JUL_SKI_LOW, 0x700, 0x10000000
.L_F3AC8:
        try .L_F3ADC
          do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_F3ADC:
        no_move
.L_F3AE0:
        try .L_F3C10
          if_not_noted 11
          try .L_F3B04
            button_held BIT_BACK
            do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_F3B04:
          try .L_F3B1C
            button_held BIT_FORWARD
            do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_F3B1C:
          try .L_F3B34
            button_held BIT_DOWN
            do_move_on_landing M_AIR_KAKATO, 0x700, 0x0
.L_F3B34:
          try .L_F3B48
            do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_F3B48:
          try .L_F3B60
            button_held BIT_DOWN
            do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_F3B60:
          try .L_F3B74
            do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_F3B74:
          no_move
.L_F3B78:
          try .L_F3C10
            if_not_noted 11
            try .L_F3BEC
              if_no_flag 30
              try .L_F3BC4
                if_no_mode 0
                within 24
                held BACK
                allow FORWARD + DOWN, 255
                held FORWARD
                allow BACK + DOWN, 255
                held BACK
                allow FORWARD + DOWN, 255
                held FORWARD
                do_move M_HAZUSI_AIR, 0x700
.L_F3BC4:
              within 24
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              allow BACK + DOWN, 255
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              do_move M_DMY_HAZUSI_AIR, 0x700
.L_F3BEC:
            try .L_F3C04
              within 8
              pressed DOWN
              do_move 16390, 0x2100
.L_F3C04:
            do_move_in_air M_SJU_PU_DH, 0x700, 0x0
.L_F3C10:
    no_move
.L_F3C14:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_F3C24:
    try .L_F3C48
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_F3C48:
    try .L_F3C6C
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_F3C6C:
    try .L_F3C80
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_F3C80:
    try .L_F3C94
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_F3C94:
    try .L_F3CA8
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_F3CA8:
    try .L_F3CBC
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_F3CBC:
    try .L_F3CD0
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_F3CD0:
    try .L_F3CE4
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_F3CE4:
    try .L_F3CF8
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_F3CF8:
    try .L_F3D0C
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_F3D0C:
    do_move_side 0, 0x1D80
.L_F3D14:
    try .L_F3D28
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_F3D28:
    try .L_F3D3C
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_F3D3C:
    try .L_F3D50
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_F3D50:
    try .L_F3D64
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_F3D64:
    do_move_side 0, 0x1D40
.L_F3D6C:
    try .L_F3D80
      if_answer 6
      goto .L_F3D90
.L_F3D80:
    no_move
.L_F3D84:
    try .L_F3EBC
      if_answer 5
.L_F3D90:
      or_else .L_F3EB8
        if_no_answer 0
        try .L_F3DC0
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_F3DC0:
        try .L_F3DE8
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_F3DE8:
        try .L_F3E04
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_F3E04:
        try .L_F3E28
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_F3E28:
        try .L_F3E50
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_F3E50:
        try .L_F3E6C
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_F3E6C:
        try .L_F3E88
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_F3E88:
        try .L_F3EA4
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_F3EA4:
        try .L_F3EB8
          held_now 0
          if_answer 30
          do_answer
.L_F3EB8:
      no_move
.L_F3EBC:
    no_move

# HONEY
entry   honey_command_script
    case 1, .L_F40C8
    case 2, .L_F4838
    case 3, .L_F4E10
    case 5, .L_F4B4C
    case 6, .L_F5074
    case 7, .L_F525C
    case 0, .L_F544C
    case 8, .L_F5420
    case 0x20001, .L_F54D4
    case 0x20002, .L_F5568
    case 0x40001, .L_F5610
    case 0x40002, .L_F5620
    case 0x10001, .L_F5644
    case 0x10002, .L_F566C
    case 0x30001, .L_F5684
    case 0x30002, .L_F5708
    case 0x20005, .L_F54D4
    case 0x20006, .L_F5568
    case 0x40005, .L_F5610
    case 0x40006, .L_F5620
    case 0x10005, .L_F5644
    case 0x10006, .L_F5678
    case 0x30005, .L_F5684
    case 0x30006, .L_F5708
    case 0x20003, .L_F54D4
    case 0x40003, .L_F5610
    case 0x10003, .L_F5644
    case 0x30003, .L_F5684
    case 0x20007, .L_F5604
    case 0x40007, .L_F5610
    case 0x10007, .L_F5604
    case 0x30007, .L_F57A0
    case 0x50005, .L_F5994
    case 0x50007, .L_F59AC
    case 0x90007, .L_F584C
    case 0xa0000, .L_F593C
    case 0x60001, .L_F40C8
    case 0x60002, .L_F4838
    case 0x60003, .L_F4E10
    case 0x60005, .L_F4B4C
    case 0x60006, .L_F5074
    case 0x60007, .L_F525C
    case 0x30000, .L_F583C
    no_move
.L_F40C8:
    or_else .L_F40F0
      if_status 28
      try .L_F40E8
        button_held BIT_DOWN
        do_move M_HNY_RUN_SYPU
.L_F40E8:
      do_move M_TA_PU_BODY_03
.L_F40F0:
    or_else .L_F4150
      if_mode 0
.L_F40FC:
      try .L_F4118
        held DOWN
        then .L_F46B8
        do_move M_SY_RPU
.L_F4118:
      then .L_F4128
      do_move M_RPU_00
.L_F4128:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F4764
      do_move M_TA_PUNCH_GRE1
.L_F4150:
    by_stick .L_F4160, .L_F440C, .L_F45D4
.L_F4160:
    try .L_F4210
      allow FORWARD + DOWN, 2
      within 31
      held FORWARD + DOWN
      held DOWN
      allow FORWARD + BACK + DOWN, 4
      held FORWARD
      held 0
      then .L_F4194
      do_move M_TA_SYORYU_HNY_T
.L_F4194:
      is 128
      then .L_F41AC
      do_move_forget M_CAN_SYORYU, 0x1A00
.L_F41AC:
      case 1, .L_F41CC
      case 2, .L_F41DC
      look_again .L_F41AC
.L_F41CC:
      wait_frame 0x1A2E, 19
      do_move M_ST_UPPER_HNY_T
.L_F41DC:
      try .L_F41F8
        held DOWN
        then .L_F4984
        do_move M_SY_CKI_LOW
.L_F41F8:
      wait_frame 0x1A2E, 19
      then .L_F493C
      do_move M_SY_CKI_MID
.L_F4210:
    try .L_F4348
      within 31
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      then .L_F4248
      do_move M_SY_CAT_PUNCH
.L_F4248:
      case 1, .L_F425C
      look_again .L_F4248
.L_F425C:
      try .L_F4288
        button_held BIT_DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 6
        then .L_F42F8
        do_move M_SY_CAT_PUNCH_X2
.L_F4288:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      then .L_F42A8
      do_move M_SY_CPX2_MID
.L_F42A8:
      case 7, .L_F42BC
      look_again .L_F42A8
.L_F42BC:
      try .L_F42E0
        button_held BIT_DOWN
        wait_frame 0x1A2C, -24
        before_frame 0x1A2C, -24
        do_move M_CPX2_ROLL_LOW
.L_F42E0:
      wait_frame 0x1A2C, -24
      before_frame 0x1A2C, -24
      do_move M_CPX2_ROLL_UPPER_T
.L_F42F8:
      case 1, .L_F430C
      look_again .L_F42F8
.L_F430C:
      try .L_F4330
        button_held BIT_DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 6
        do_move M_SY_CAT_PUNCH_X3
.L_F4330:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      do_move M_SY_CPX2_MID
.L_F4348:
    try .L_F4368
      within 24
      pressed FORWARD
      held 0
      held FORWARD
      do_move M_TA_BINTA
.L_F4368:
    try .L_F4380
      if_flag 8
      held FORWARD + DOWN
      do_move M_ST_UPPER_HNY_T
.L_F4380:
    try .L_F4394
      held FORWARD + DOWN
      do_move M_TA_UPPER_HNY_T
.L_F4394:
    try .L_F4404
      within 6
      pressed FORWARD
      then .L_F43B4
      do_move M_TA_CPU_M00
.L_F43B4:
      case 1, .L_F43C8
      look_again .L_F43B4
.L_F43C8:
      wait_frame 0x1A2E
      then .L_F43E0
      do_move M_TA_CPU_M01
.L_F43E0:
      case 1, .L_F43F4
      look_again .L_F43E0
.L_F43F4:
      wait_frame 0x1A2E
      do_move M_TA_CPU_M02
.L_F4404:
    goto .L_F45D4
.L_F440C:
    try .L_F447C
      held BACK + DOWN
      then .L_F4434
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAS_CAT_PUNCH
.L_F4434:
      case 1, .L_F4448
      look_again .L_F4434
.L_F4448:
      try .L_F4478
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_F4434
        count_hit 0x6076
        do_move M_GAS_CAT_PUNCH
.L_F4478:
      no_move
.L_F447C:
    try .L_F45D4
      button_free BIT_DOWN
      held BACK
      then .L_F44A8
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_BINTA
.L_F44A8:
      case 1, .L_F44E0
      case 2, .L_F4518
      case 6, .L_F4550
      case 7, .L_F4588
      look_again .L_F44A8
.L_F44E0:
      try .L_F4514
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_F44A8
        count_hit 0x6076
        do_move M_TA_GU_BINTA
.L_F4514:
      no_move
.L_F4518:
      try .L_F454C
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_F44A8
        count_hit 0x6076
        do_move M_TA_GU_HIP_EP
.L_F454C:
      no_move
.L_F4550:
      try .L_F4584
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_F44A8
        count_hit 0x6076
        do_move M_GAT_SUSO_KI
.L_F4584:
      no_move
.L_F4588:
      try .L_F45D0
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_F5338
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_F45D0:
      no_move
.L_F45D4:
    try .L_F469C
      if_mode 7
      within 8
      pressed DOWN
      then .L_F45F8
      do_move M_DAT_PUNCH_HNY01
.L_F45F8:
      is 1
      if_mode 7
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F4624
      do_move M_DAT_PUNCH_HNY02
.L_F4624:
      is 1
      if_mode 7
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F4650
      do_move M_DAT_PUNCH_HNY03
.L_F4650:
      is 1
      if_mode 7
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F467C
      do_move M_DAT_PUNCH_HNY02
.L_F467C:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_DAT_PUNCH_HNY03
.L_F469C:
    try .L_F46E4
      button_held BIT_DOWN
      then .L_F46B8
      do_move M_HANY_SY_PUNCH
.L_F46B8:
      case 2, .L_F46CC
      look_again .L_F46B8
.L_F46CC:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_SY_CKI_LOW
.L_F46E4:
    try .L_F46F8
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_F46F8:
    try .L_F4718
      nearer_than 1.3
      then .L_F4764
      do_move M_TA_PUNCH_00
.L_F4718:
    try .L_F4734
      held FORWARD
      then .L_F4764
      do_move M_TA_PUNCH_GRE2
.L_F4734:
    try .L_F4754
      farther_than 2.0
      then .L_F4764
      do_move M_TA_PUNCH_GRE2
.L_F4754:
    then .L_F4764
    do_move M_TA_PUNCH_GRE1
.L_F4764:
    case 1, .L_F47B4
    case 2, .L_F4784
    look_again .L_F4764
.L_F4784:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    then .L_F47A4
    do_move M_TA_PUKI_01
.L_F47A4:
    is 128
    do_move_forget M_CAN_PK, 0x1A00
.L_F47B4:
    wait_frame 0x1A2E
    then .L_F47CC
    do_move M_TA_2PU_HNY
.L_F47CC:
    case 1, .L_F47E0
    look_again .L_F4764
.L_F47E0:
    wait_frame 0x1A2E
    then .L_F47F8
    do_move M_TA_3PU_HNY
.L_F47F8:
    case 2, .L_F480C
    look_again .L_F47F8
.L_F480C:
    try .L_F4828
      held DOWN
      wait_frame 0x1A2E
      do_move M_SY_CKI_LOW
.L_F4828:
    wait_frame 0x1A2E
    do_move M_TA_CAT_KICK
.L_F4838:
    or_else .L_F4860
      if_mode 7
      try .L_F4860
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_DAT_KAKATO_JAP, 0x1F00
.L_F4860:
    or_else .L_F4888
      if_status 28
      try .L_F4880
        button_held BIT_DOWN
        do_move M_SLIDING_00
.L_F4880:
      do_move M_RUN_HIP_ATTACK
.L_F4888:
    or_else .L_F48C0
      if_mode 0
.L_F4894:
      try .L_F48B0
        button_held BIT_DOWN
        then .L_F4984
        do_move M_SY_RKI_00
.L_F48B0:
      try .L_F48C0
        do_move M_RKI_00
.L_F48C0:
    by_stick .L_F48D0, .L_F48F0, .L_F491C
.L_F48D0:
    from_frame 0
    try .L_F48E8
      held FORWARD + DOWN
      do_move M_TA_SASO_KI
.L_F48E8:
    goto .L_F491C
.L_F48F0:
    try .L_F491C
      button_free BIT_DOWN
      held BACK
      then .L_F44A8
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_HIP_EP
.L_F491C:
    try .L_F4968
      within 6
      pressed DOWN
      then .L_F493C
      do_move M_SY_CKI_MID
.L_F493C:
      case 2, .L_F4950
      look_again .L_F493C
.L_F4950:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_SY_CKI_HIGH02
.L_F4968:
    try .L_F4A3C
      button_held BIT_DOWN
      then .L_F4984
      do_move M_SY_CKI_LOW
.L_F4984:
      case 2, .L_F4998
      look_again .L_F4984
.L_F4998:
      wait_frame 0x1A2E, 5
      before_frame 0x1A2E, 5
      then .L_F49B8
      do_move M_SY_CKI_LOW02
.L_F49B8:
      case 1, .L_F49D8
      case 2, .L_F4A00
      look_again .L_F49B8
.L_F49D8:
      try .L_F49FC
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_SY_CKI_PUNCH
.L_F49FC:
      no_move
.L_F4A00:
      try .L_F4A24
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_SY_CKI_LOW03
.L_F4A24:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_SY_CKI_HIGH03
.L_F4A3C:
    try .L_F4AE0
      if_flag 8
      then .L_F4A58
      do_move M_KICK_TOE_00
.L_F4A58:
      case 2, .L_F4A80
      case 6, .L_F4AC0
      case 128, .L_F4AD8
      no_move
.L_F4A80:
      try .L_F4AA8
        button_held BIT_BACK
        button_free BIT_DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TOE_SUSO_KI
.L_F4AA8:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TOE_KI_SASO_KI
.L_F4AC0:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_KICK_CHAGI
.L_F4AD8:
      do_move_forget M_CAN_TOE_KICK, 0x1A00
.L_F4AE0:
    try .L_F4AFC
      held FORWARD
      then .L_F4B0C
      do_move M_TA_KI_SYO_LL
.L_F4AFC:
    then .L_F4B0C
    do_move M_TA_KI_SYO_L
.L_F4B0C:
    case 2, .L_F4B2C
    case 128, .L_F4B44
    look_again .L_F4B0C
.L_F4B2C:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 16
    do_move M_HNY_HIKI_MDKI
.L_F4B44:
    do_move_forget M_CAN_PK, 0x1A00
.L_F4B4C:
    or_else .L_F4BD4
      if_throw 22
      try .L_F4B80
        held UP
        then .L_F4B74
        do_move M_DMY_LF_N, 0xC00
.L_F4B74:
        is 128
        do_action_45
.L_F4B80:
      try .L_F4B9C
        held DOWN
        then .L_F4B74
        do_move M_DMY_HO_TURN_N, 0xC00
.L_F4B9C:
      try .L_F4BB8
        button_held BIT_FORWARD
        then .L_F4B74
        do_move M_DMY_DOSUN_N, 0xC00
.L_F4BB8:
      try .L_F4BD4
        button_held BIT_BACK
        then .L_F4B74
        do_move M_DMY_MOFL_N, 0xC00
.L_F4BD4:
    or_else .L_F4BE8
      if_status 28
      do_move M_TACKLE_N
.L_F4BE8:
    try .L_F4C1C
      if_throw 6
      try .L_F4C10
        if_throw 24
        if_throw 30
        held BACK
        do_move M_HIZA_KAKU_KABE_N, 0x1E01
.L_F4C10:
      held BACK
      do_move M_HIZA_KAKU_N, 0xC80
.L_F4C1C:
    try .L_F4C30
      if_throw 6
      do_move M_HASE_N, 0xC80
.L_F4C30:
    try .L_F4C44
      if_throw 7
      do_move M_HASE_SYA_N, 0xC80
.L_F4C44:
    try .L_F4C94
      try .L_F4C74
        if_throw 2
        try .L_F4C6C
          if_flag 1
          do_move M_R_FLANKEN_N, 0xC08
.L_F4C6C:
        do_move M_DMY_R_FLANKEN_N, 0xC08
.L_F4C74:
      if_throw 4
      try .L_F4C8C
        if_flag 1
        do_move M_L_FLANKEN_N, 0xC04
.L_F4C8C:
      do_move M_DMY_L_FLANKEN_N, 0xC04
.L_F4C94:
    or_else .L_F4CA8
      if_mode 0
      goto .L_F40FC
.L_F4CA8:
    try .L_F4CE0
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, M_SY_LFNAGE_N, 0xC00, 0x40000000
.L_F4CE0:
    try .L_F4D0C
      within 24
      held BACK
      allow BACK + DOWN, 8
      held DOWN
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_MOFL_N, 0xC00, 0x80000000
.L_F4D0C:
    try .L_F4D2C
      within 6
      pressed DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_KUGURI_N, 0xC00, 0x80000000
.L_F4D2C:
    try .L_F4D5C
      within 24
      held FORWARD
      allow BACK + DOWN, 255
      held BACK + DOWN
      allow BACK + DOWN, 10
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_DOSUN_N, 0xC00, 0x80000000
.L_F4D5C:
    try .L_F4D8C
      within 31
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_HO_TURN_N, 0xC00, 0x80000000
.L_F4D8C:
    try .L_F4DA8
      held BACK
      do_throw M_PG_NG_MIS_00, 0x2F00, M_HANAGE_N, 0xC00, 0x80000000
.L_F4DA8:
    try .L_F4DBC
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_F4DBC:
    try .L_F4E0C
      try .L_F4DE0
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_BUTUKE_N, 0xC00, 0x8
.L_F4DE0:
      try .L_F4DFC
        if_throw 24
        do_throw M_PG_NG_MIS_00, 0x2F00, M_WAL_FLANKEN_N, 0x1E01, 0x8
.L_F4DFC:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_HANAGE_S_N, 0xC00, 0x80000000
.L_F4E0C:
    no_move
.L_F4E10:
    or_else .L_F4E24
      if_mode 0
      goto .L_F40FC
.L_F4E24:
    try .L_F4E90
      held FORWARD
      then .L_F4E40
      do_move M_HNY_HIP
.L_F4E40:
      case 1, .L_F4FD4
      case 2, .L_F5040
      case 3, .L_F4E78
      case 7, .L_F4E78
      look_again .L_F4E40
.L_F4E78:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      do_move M_HNY_HIP_X2
.L_F4E90:
    try57 .L_F4ED4
      held FORWARD + DOWN
      then .L_F4EAC
      do_move M_ROLL_CAT_UPPER_T
.L_F4EAC:
      is 1
      wait_frame 0x1A2C, -6
      before_frame 0x1A2C, -6
      then .L_F4248
      do_move M_SY_CAT_PUNCH
.L_F4ED4:
    try .L_F4F64
      held BACK + DOWN
      then .L_F4EF0
      do_move M_TA_HIP_ATTACK
.L_F4EF0:
      case 3, .L_F4F04
      look_again .L_F4EF0
.L_F4F04:
      try .L_F4F60
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TA_HIP_ATTACKX
.L_F4F24:
        case 3, .L_F4F38
        look_again .L_F4F24
.L_F4F38:
        try .L_F4F60
          wait_frame 0x1A2E, 1
          before_frame 0x1A2E, 1
          then .L_F4F24
          do_move M_TA_HIP_ATTACKX
.L_F4F60:
      no_move
.L_F4F64:
    then .L_F4F74
    do_move M_TA_CHOP_PUNCH
.L_F4F74:
    case 3, .L_F4F94
    case 7, .L_F4F94
    look_again .L_F4F74
.L_F4F94:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 18
    then .L_F4FB4
    do_move M_TA_CHOP_HIP
.L_F4FB4:
    case 1, .L_F4FD4
    case 2, .L_F5040
    look_again .L_F4FB4
.L_F4FD4:
    try .L_F5020
      button_held BIT_UP
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      then .L_F5000
      do_move M_TA_CH_ROT
.L_F5000:
      is 6
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_ROT_SYKI
.L_F5020:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    then .L_F4194
    do_move M_TA_CH_UPPER_T
.L_F5040:
    try .L_F5070
      within 10
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      do_move M_TA_CH_UP_KICK
.L_F5070:
    no_move
.L_F5074:
    try .L_F5088
      if_mode 0
      do_move M_TA_BACK_KICK_HNY
.L_F5088:
    or_else .L_F509C
      if_mode 0
      goto .L_F4894
.L_F509C:
    by_stick .L_F50AC, .L_F5194, .L_F5240
.L_F50AC:
    try .L_F50CC
      within 24
      pressed FORWARD
      held 0
      held FORWARD
      do_move M_ST_UMA_KICK
.L_F50CC:
    try .L_F518C
      held FORWARD
      follow 1, 20, .L_F50EC
      do_move M_ZENCHU_KICK
.L_F50EC:
      case 1, .L_F5118
      case 2, .L_F5170
      case 6, .L_F5170
      look_again .L_F50EC
.L_F5118:
      try .L_F5148
        held UP
        wait_frame 0x1A2E
        before_frame 0x1A2E, 10
        forget_follow
        then .L_F5150
        do_move M_ZENCHUU_MODORI
.L_F5148:
      forget_follow
      no_move
.L_F5150:
      is 2
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_TA_SUSO_DKKI
.L_F5170:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      forget_follow
      do_move M_TA_BACK_KICK_HNY
.L_F518C:
    goto .L_F5240
.L_F5194:
    try .L_F5214
      if_throw 25
      within 8
      pressed BACK
      within 16
      held 0
      pressed BACK
      then .L_F51C4
      do_move M_HONEY_KABE_NIGE01
.L_F51C4:
      case 1, .L_F51E4
      case 7, .L_F51FC
      look_again .L_F51C4
.L_F51E4:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_HONEY_KABE_NIGE02
.L_F51FC:
      wait_frame 0x1A2C
      before_frame 0x1A2C
      do_move M_HONEY_KABE_NIGE_F
.L_F5214:
    try .L_F5240
      button_free BIT_DOWN
      held BACK
      then .L_F44A8
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAT_SUSO_KI
.L_F5240:
    try .L_F5254
      button_held BIT_DOWN
      do_move M_HNY_SYKI_BIG
.L_F5254:
    do_move M_TA_UP_KICK02
.L_F525C:
    or_else .L_F5270
      if_status 28
      do_move M_RUN_HIP_ATTACK
.L_F5270:
    or_else .L_F5284
      if_mode 0
      goto .L_F40FC
.L_F5284:
    try .L_F52D0
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_F52C8
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_F52C8:
      do_move M_HAZUSI_A2
.L_F52D0:
    try .L_F52F0
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_HONEY_SKO
.L_F52F0:
    try .L_F530C
      then .L_F5338
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_F530C:
    try .L_F541C
      then .L_F5338
      try .L_F5330
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_F5330:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_F5338:
      case 1, .L_F53F8
      case 2, .L_F5400
      case 7, .L_F5364
      look_again .L_F5338
.L_F5364:
      try .L_F53B4
        if_no_flag 1
        try .L_F5398
          if_no_flag 6
          try .L_F5390
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_F5390:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_F5398:
        try .L_F53AC
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_F53AC:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_F53B4:
      try .L_F53DC
        if_no_flag 6
        try .L_F53D4
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_F53D4:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_F53DC:
      try .L_F53F0
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_F53F0:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_F53F8:
      do_after_shift M_GRA_BINTA
.L_F5400:
      try .L_F5414
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_F5414:
      do_after_shift M_TA_UP_KICK03
.L_F541C:
    no_move
.L_F5420:
    try .L_F5434
      held FORWARD
      do_move M_TYOHATU_F_EP
.L_F5434:
    try .L_F5448
      held BACK
      do_move M_TYOHATU_L
.L_F5448:
    no_move
.L_F544C:
    try .L_F546C
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_F546C:
    try .L_F548C
      pressed BACK
      within 12
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_F548C:
    try .L_F54B4
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_F54B4:
    held BACK + DOWN
    if_flag 8
    within 12
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_F54D4:
    try .L_F54EC
      if_mode 7
      do_move_flags M_DAT_ROLL_MISS, 0x700, 0x28000000
.L_F54EC:
    try .L_F5554
      if_action_bit 15
      then .L_F5510
      do_throw M_PG_NG_MIS_00, 0x2F00, M_LF_N, 0xC00, 0x80000000
.L_F5510:
      case 6, .L_F5524
      look_again .L_F5510
.L_F5524:
      try .L_F5550
        load_w 0x2330
        is 1
        wait_frame 0x1A2E
        before_frame 0x1A2E, 10
        do_move M_TA_BACK_KICK_HNY
.L_F5550:
      no_move
.L_F5554:
    then .L_F4764
    do_move_flags M_SJU_PU_DH, 0x700, 0x30000000
.L_F5568:
    try .L_F5580
      if_noted 20
      if_action_bit 14
      do_move M_TA_SUSO_DKKI
.L_F5580:
    try .L_F559C
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_F559C:
    try .L_F55B4
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_F55B4:
    or_else .L_F55CC
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_F55CC:
    try .L_F55E0
      if_action_bit 14
      do_move M_TA_SUSO_DKKI
.L_F55E0:
    try .L_F55F8
      if_action_bit 15
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_F55F8:
    do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_F5604:
    do_move_flags M_BARU_JUMP, 0x700, 0x800000
.L_F5610:
    do_move_in_air M_SJU_PU_00, 0x700, 0x30000000

    no_move
.L_F5620:
    try .L_F5638
      button_held BIT_DOWN
      do_move_in_air M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_F5638:
    do_move_in_air M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_F5644:
    try .L_F565C
      if_mode 7
      do_move_flags M_DAT_ROLL_MISS, 0x700, 0x28000000
.L_F565C:
    do_move_flags M_JU_PU_DH, 0x700, 0x10000000

    no_move
.L_F566C:
    do_move_flags M_JU_KI_START, 0x700, 0x0
.L_F5678:
    do_move_flags M_JU_KI_START02, 0x700, 0x0
.L_F5684:
    try .L_F56B8
      held UP
      try .L_F56A8
        if_noted 23
        do_move_flags M_JU_BKI_SYO_BIRD, 0x700, 0x2000000
.L_F56A8:
      if_action_arg 8
      do_move_flags M_JU_BKI_SYO_BIRD, 0x700, 0x400000
.L_F56B8:
    try .L_F56EC
      held UP
      if_no_action_arg 8
      try .L_F56E0
        if_not_noted 22
        do_move_flags 17843, 0x700, 0x1000000
.L_F56E0:
      do_move_flags 16824, 0x700, 0x1000000
.L_F56EC:
    try .L_F5838
      if_not_noted 11
      do_move_in_air M_SJU_PU_DH, 0x700, 0x10000000

      no_move
.L_F5708:
      try .L_F5838
        if_not_noted 11
        try .L_F572C
          button_held BIT_BACK
          do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_F572C:
        try .L_F5744
          button_held BIT_FORWARD
          do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_F5744:
        try .L_F575C
          button_held BIT_DOWN
          do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_F575C:
        try .L_F5770
          do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_F5770:
        try .L_F5788
          button_held BIT_DOWN
          do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_F5788:
        try .L_F579C
          do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_F579C:
        no_move
.L_F57A0:
        try .L_F5838
          if_not_noted 11
          try .L_F5814
            if_no_flag 30
            try .L_F57EC
              if_no_mode 0
              within 24
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              allow BACK + DOWN, 255
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              do_move M_HAZUSI_AIR, 0x700
.L_F57EC:
            within 24
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            allow BACK + DOWN, 255
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            do_move M_DMY_HAZUSI_AIR, 0x700
.L_F5814:
          try .L_F582C
            if_throw 16
            held BACK
            do_move 17018, 0x2200
.L_F582C:
          do_move_in_air M_SJU_PU_DH, 0x700, 0x10000000
.L_F5838:
    no_move
.L_F583C:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_F584C:
    try .L_F5870
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_F5870:
    try .L_F5894
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_F5894:
    try .L_F58A8
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_F58A8:
    try .L_F58BC
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_F58BC:
    try .L_F58D0
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_F58D0:
    try .L_F58E4
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_F58E4:
    try .L_F58F8
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_F58F8:
    try .L_F590C
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_F590C:
    try .L_F5920
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_F5920:
    try .L_F5934
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_F5934:
    do_move_side 0, 0x1D80
.L_F593C:
    try .L_F5950
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_F5950:
    try .L_F5964
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_F5964:
    try .L_F5978
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_F5978:
    try .L_F598C
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_F598C:
    do_move_side 0, 0x1D40
.L_F5994:
    try .L_F59A8
      if_answer 6
      goto .L_F59B8
.L_F59A8:
    no_move
.L_F59AC:
    try .L_F5AE4
      if_answer 5
.L_F59B8:
      or_else .L_F5AE0
        if_no_answer 0
        try .L_F59E8
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_F59E8:
        try .L_F5A10
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_F5A10:
        try .L_F5A2C
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_F5A2C:
        try .L_F5A50
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_F5A50:
        try .L_F5A78
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_F5A78:
        try .L_F5A94
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_F5A94:
        try .L_F5AB0
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_F5AB0:
        try .L_F5ACC
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_F5ACC:
        try .L_F5AE0
          held_now 0
          if_answer 30
          do_answer
.L_F5AE0:
      no_move
.L_F5AE4:
    no_move

# JANE
entry   jane_command_script
    case 1, .L_F5CF0
    case 2, .L_F6534
    case 3, .L_F6A7C
    case 5, .L_F6738
    case 6, .L_F6AF8
    case 7, .L_F6CE0
    case 0, .L_F6EF8
    case 8, .L_F6ECC
    case 0x20001, .L_F6F80
    case 0x20002, .L_F6FAC
    case 0x40001, .L_F700C
    case 0x40002, .L_F701C
    case 0x10001, .L_F7040
    case 0x10002, .L_F7068
    case 0x30001, .L_F7074
    case 0x30002, .L_F70F4
    case 0x20005, .L_F6F80
    case 0x20006, .L_F6FAC
    case 0x40005, .L_F700C
    case 0x40006, .L_F701C
    case 0x10005, .L_F7040
    case 0x10006, .L_F7068
    case 0x30005, .L_F7074
    case 0x30006, .L_F70F4
    case 0x20003, .L_F6F80
    case 0x40003, .L_F700C
    case 0x10003, .L_F7040
    case 0x30003, .L_F7074
    case 0x20007, .L_F6F80
    case 0x40007, .L_F700C
    case 0x10007, .L_F7040
    case 0x30007, .L_F718C
    case 0x50005, .L_F735C
    case 0x50007, .L_F7374
    case 0x90007, .L_F7214
    case 0xa0000, .L_F7304
    case 0x60001, .L_F5CF0
    case 0x60002, .L_F6534
    case 0x60003, .L_F6A7C
    case 0x60005, .L_F6738
    case 0x60006, .L_F6AF8
    case 0x60007, .L_F6CE0
    case 0x30000, .L_F7204
    no_move
.L_F5CF0:
    or_else .L_F5D04
      if_status 28
      do_move M_TA_PU_BODY_03
.L_F5D04:
    or_else .L_F5D7C
      if_mode 0
.L_F5D10:
      try .L_F5D2C
        held DOWN
        then .L_F62A8
        do_move M_SY_RPU
.L_F5D2C:
      then .L_F5D3C
      do_move M_RPU_00
.L_F5D3C:
      case 1, .L_F5D50
      look_again .L_F5D3C
.L_F5D50:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F6384
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_GRE1
.L_F5D7C:
    by_stick .L_F5D8C, .L_F6130, .L_F6270
.L_F5D8C:
    try .L_F5E64
      if_flag 6
      held FORWARD
      within 40
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      then .L_F5DC0
      do_move M_TA_TOR_PUNCH, 0x2800
.L_F5DC0:
      case 64, .L_F5DD4
      look_again .L_F5DC0
.L_F5DD4:
      try .L_F5E04
        button_held BIT_DOWN
        history_least 0x8, 0
        history_bit 31
        wait_frame 0x1A2C, -55
        before_frame 0x1A2C, -20
        do_move M_TA_TOR_PUNCH_LOW
.L_F5E04:
      try .L_F5E34
        button_held BIT_BACK
        history_least 0x8, 0
        history_bit 31
        wait_frame 0x1A2C, -45
        before_frame 0x1A2C, -20
        do_move M_CAN_TOR_PUNCH
.L_F5E34:
      try .L_F5E60
        history_least 0x8, 0
        history_bit 31
        wait_frame 0x1A2C, -55
        before_frame 0x1A2C, -20
        do_move M_TA_TOR_PUNCH_FAST
.L_F5E60:
      no_move
.L_F5E64:
    try .L_F5F38
      held FORWARD
      within 40
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      then .L_F5E94
      do_move M_MR_TOR_PUNCH, 0x2800
.L_F5E94:
      case 64, .L_F5EA8
      look_again .L_F5E94
.L_F5EA8:
      try .L_F5ED8
        button_held BIT_DOWN
        history_least 0x8, 0
        history_bit 31
        wait_frame 0x1A2C, -55
        before_frame 0x1A2C, -20
        do_move M_MR_TOR_PUNCH_LOW
.L_F5ED8:
      try .L_F5F08
        button_held BIT_BACK
        history_least 0x8, 0
        history_bit 31
        wait_frame 0x1A2C, -45
        before_frame 0x1A2C, -20
        do_move M_CAN_TOR_PUNCH_M
.L_F5F08:
      try .L_F5F34
        history_least 0x8, 0
        history_bit 31
        wait_frame 0x1A2C, -55
        before_frame 0x1A2C, -20
        do_move M_MR_TOR_PUNCH_FAST
.L_F5F34:
      no_move
.L_F5F38:
    try .L_F5F80
      within 24
      pressed FORWARD
      held 0
      held FORWARD
      then .L_F5F60
      do_move M_TA_HATAKI
.L_F5F60:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 16
      do_move M_TA_BB_HATAKI_X2
.L_F5F80:
    try .L_F5F98
      if_flag 8
      held FORWARD + DOWN
      do_move M_ST_TUUTEN_PU
.L_F5F98:
    try .L_F5FAC
      held FORWARD + DOWN
      do_move M_TA_TUUTEN_PU
.L_F5FAC:
    try .L_F6128
      within 6
      pressed FORWARD
      then .L_F5FCC
      do_move M_TA_L_BBLOW
.L_F5FCC:
      case 1, .L_F60A8
      case 7, .L_F5FEC
      look_again .L_F5FCC
.L_F5FEC:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_F600C
      do_move M_TA_BBLOW_STR, 0x2800
.L_F600C:
      case 64, .L_F6020
      look_again .L_F600C
.L_F6020:
      try .L_F604C
        history_least 0x8, 0
        history_bit 31
        wait_frame 0x1A2C, -35
        before_frame 0x1A2C, -10
        do_move M_TA_BBLOW_STR_FAST
.L_F604C:
      try .L_F6078
        history_least 0xA, 0
        history_bit 30
        wait_frame 0x1A2C, -35
        before_frame 0x1A2C, -10
        do_move M_TA_BBLOW_STR_FAST
.L_F6078:
      try .L_F60A4
        history_least 0xC, 0
        history_bit 29
        wait_frame 0x1A2C, -35
        before_frame 0x1A2C, -10
        do_move M_TA_BBLOW_STR_FAST
.L_F60A4:
      no_move
.L_F60A8:
      try .L_F60E4
        within 40
        held FORWARD
        held FORWARD + DOWN
        held DOWN
        held BACK + DOWN
        held BACK
        held 0
        wait_frame 0x1A2E
        before_frame 0x1A2E, 6
        do_move M_BBLOW_TOR_PU
.L_F60E4:
      try .L_F6108
        held FORWARD + DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 10
        do_move M_JNE_BB_UPPER
.L_F6108:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      then .L_F5F60
      do_move M_TA_BB_HATAKI
.L_F6128:
    goto .L_F6270
.L_F6130:
    try .L_F61A0
      held BACK + DOWN
      then .L_F6158
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAS_JINGI
.L_F6158:
      case 1, .L_F616C
      look_again .L_F6158
.L_F616C:
      try .L_F619C
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_F6158
        count_hit 0x6076
        do_move M_GAS_JINGI
.L_F619C:
      no_move
.L_F61A0:
    try .L_F6270
      button_free BIT_DOWN
      held BACK
      then .L_F61CC
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_STRAIGHT
.L_F61CC:
      case 1, .L_F61EC
      case 7, .L_F6224
      look_again .L_F61CC
.L_F61EC:
      try .L_F6220
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_F61CC
        count_hit 0x6076
        do_move M_TA_GU_STRAIGHT
.L_F6220:
      no_move
.L_F6224:
      try .L_F626C
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_F6DBC
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_F626C:
      no_move
.L_F6270:
    try .L_F628C
      if_mode 7
      within 8
      pressed DOWN
      do_move M_DAT_PUNCH_BAS
.L_F628C:
    try .L_F62D4
      button_held BIT_DOWN
      then .L_F62A8
      do_move M_SY_PU_SYO_L_2
.L_F62A8:
      case 2, .L_F62BC
      look_again .L_F62A8
.L_F62BC:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_JNE_SY_PUKI
.L_F62D4:
    try .L_F62E8
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_F62E8:
    try .L_F6314
      nearer_than 1.3
      then .L_F6384
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_00
.L_F6314:
    try .L_F633C
      held FORWARD
      then .L_F6384
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_GRE2
.L_F633C:
    try .L_F6368
      farther_than 2.0
      then .L_F6384
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_GRE2
.L_F6368:
    then .L_F6384
    follow_throw 0x1, 0x2C
    do_move M_TA_PUNCH_GRE1
.L_F6384:
    case 1, .L_F6404
    case 2, .L_F63A4
    look_again .L_F6384
.L_F63A4:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    then .L_F63C4
    do_move M_PK
.L_F63C4:
    case 1, .L_F63E4
    case 128, .L_F63FC
    look_again .L_F63C4
.L_F63E4:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_TA_KI_UPPER
.L_F63FC:
    do_move_forget M_CAN_PK, 0x1A00
.L_F6404:
    wait_frame 0x1A2E
    then .L_F641C
    do_move M_TA_PP_JANE
.L_F641C:
    case 1, .L_F646C
    case 2, .L_F64B4
    look_again .L_F641C

    try .L_F6468
      if_throw 24
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_throw M_PG_NG_MIS_00, 0x2F01, M_KOSURI_2_N, 0xC00, 0x8
.L_F6468:
    no_move
.L_F646C:
    try .L_F64A4
      held BACK
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F61CC
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_STRAIGHT
.L_F64A4:
    wait_frame 0x1A2E
    do_move M_TA_PP_BBLOW
.L_F64B4:
    try .L_F64F0
      held DOWN
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F64E0
      do_move M_JNE_PPDK
.L_F64E0:
      is 128
      do_move_forget M_CAN_SY_KI, 0x1A00
.L_F64F0:
    try .L_F651C
      held FORWARD
      wait_frame 0x1A2E, 14
      before_frame 0x1A2E, 14
      do_throw M_HIZA_NSTART, 0x2F01, M_COM_HIZA_N, 0xC00, 0x80000000
.L_F651C:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_PPK
.L_F6534:
    or_else .L_F655C
      if_mode 7
      try .L_F655C
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_DAT_KAKATO_JAP, 0x1F00
.L_F655C:
    or_else .L_F6584
      if_status 28
      try .L_F657C
        button_held BIT_DOWN
        do_move M_SLIDING_00
.L_F657C:
      do_move M_TA_KI_HIZA_RUN
.L_F6584:
    or_else .L_F65B4
      if_mode 0
.L_F6590:
      try .L_F65A4
        button_held BIT_DOWN
        do_move M_SY_RKI_00
.L_F65A4:
      try .L_F65B4
        do_move M_RKI_00
.L_F65B4:
    by_stick .L_F65C4, .L_F6648, .L_F6648
.L_F65C4:
    from_frame 0
    try .L_F65EC
      within 16
      if_flag 8
      held FORWARD
      allow FORWARD + DOWN, 6
      held DOWN
      do_move M_ST_HIZA_KI
.L_F65EC:
    try .L_F6604
      within 6
      pressed FORWARD
      do_move M_TA_KI_HIZA_L
.L_F6604:
    try .L_F6640
      held FORWARD + DOWN
      then .L_F6620
      do_move M_TA_SKI_MID
.L_F6620:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_MSKI_MID_PUNCH
.L_F6640:
    goto .L_F6648
.L_F6648:
    try .L_F66E8
      button_held BIT_DOWN
      then .L_F6664
      do_move M_SY_KI_SYO_L
.L_F6664:
      case 2, .L_F668C
      case 128, .L_F6684
      look_again .L_F6664
.L_F6684:
      do_move_forget M_CAN_SY_KI, 0x1A00
.L_F668C:
      try .L_F66B0
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 8
        do_move M_SY_JANE_KICK_X2
.L_F66B0:
      wait_frame 0x1A2E
      then .L_F66C8
      do_move M_SY_KI_TA_SKI
.L_F66C8:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_JNE_KI_MDPU
.L_F66E8:
    try .L_F66FC
      if_flag 8
      do_move M_JNE_ST_TOE
.L_F66FC:
    try .L_F6718
      held FORWARD
      then .L_F6728
      do_move M_TA_KI_SYO_LL
.L_F6718:
    then .L_F6728
    do_move M_TA_KI_SYO_L
.L_F6728:
    is 128
    do_move_forget M_CAN_KICK, 0x1A00
.L_F6738:
    or_else .L_F67C0
      if_throw 22
      try .L_F676C
        held UP
        then .L_F6760
        do_move M_DMY_HIZAKERI_NN, 0xC00
.L_F6760:
        is 128
        do_action_45
.L_F676C:
      try .L_F6788
        held DOWN
        then .L_F6760
        do_move M_DMY_FUS_JU_N, 0xC00
.L_F6788:
      try .L_F67A4
        button_held BIT_FORWARD
        then .L_F6760
        do_move M_DMY_YOKOHIZA_N, 0xC00
.L_F67A4:
      try .L_F67C0
        button_held BIT_BACK
        then .L_F6760
        do_move M_DMY_J_HIN_N, 0xC00
.L_F67C0:
    or_else .L_F67D4
      if_status 28
      do_move M_TACKLE_N
.L_F67D4:
    try .L_F67EC
      if_throw 6
      held BACK
      do_move M_TIGERS_N, 0xC80
.L_F67EC:
    try .L_F6804
      if_throw 7
      held BACK
      do_move M_TIGERS_SY_N, 0xC80
.L_F6804:
    try .L_F6818
      if_throw 6
      do_move M_KUBIORI_N, 0xC80
.L_F6818:
    try .L_F682C
      if_throw 7
      do_move M_KUBIORI_SY_N, 0xC80
.L_F682C:
    try .L_F687C
      try .L_F685C
        if_throw 2
        try .L_F6854
          if_flag 1
          do_move M_R_WIND_BRK_N, 0xC08
.L_F6854:
        do_move M_DMY_R_WIND_BRK_N, 0xC08
.L_F685C:
      if_throw 4
      try .L_F6874
        if_flag 1
        do_move M_L_KOKOKO_N, 0xC04
.L_F6874:
      do_move M_DMY_L_KOKOKO_N, 0xC04
.L_F687C:
    or_else .L_F6890
      if_mode 0
      goto .L_F5D10
.L_F6890:
    try .L_F68C8
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, M_DEF_SY_NAGE_N, 0xC00, 0x40000000
.L_F68C8:
    try .L_F68F4
      within 24
      held BACK
      allow FORWARD, 255
      held FORWARD
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BRA_N, 0xC00, 0x80000000
.L_F68F4:
    try .L_F6920
      within 24
      held DOWN
      allow FORWARD + DOWN, 8
      held FORWARD
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_FUS_JU_N, 0xC00, 0x80000000
.L_F6920:
    try .L_F694C
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_YOKOHIZA_N, 0xC00, 0x80000000
.L_F694C:
    try .L_F697C
      within 31
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_J_HIN_N, 0xC00, 0x80000000
.L_F697C:
    try .L_F6990
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_F6990:
    try .L_F6A78
      try .L_F69B4
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_BUTUKE_N, 0xC00, 0x8
.L_F69B4:
      try .L_F69D0
        if_throw 24
        do_throw M_PG_NG_MIS_00, 0x2F00, M_GALI_N, 0x1E01, 0x8
.L_F69D0:
      then .L_F69E8
      do_throw M_PG_NG_MIS_00, 0x2F00, M_CURINCH_N, 0xC00, 0x80000000
.L_F69E8:
      case 1, .L_F6A08
      case 2, .L_F6A40
      look_again .L_F69E8
.L_F6A08:
      try .L_F6A3C
        load_w 0x2330
        is 1
        within 6
        pressed BACK
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_CURINCH_PU1_N, 0xC00
.L_F6A3C:
      no_move
.L_F6A40:
      try .L_F6A74
        load_w 0x2330
        is 1
        within 6
        pressed FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_CURINCH_KI1_N, 0xC00
.L_F6A74:
      no_move
.L_F6A78:
    no_move
.L_F6A7C:
    or_else .L_F6A90
      if_status 28
      do_move M_TA_PU_BODY_03
.L_F6A90:
    or_else .L_F6AA4
      if_mode 0
      goto .L_F5D10
.L_F6AA4:
    by_stick .L_F6AB4, .L_F6AB4, .L_F6AB4
.L_F6AB4:
    try .L_F6AC8
      held FORWARD + DOWN
      do_move M_TA_SUPER_UPPER
.L_F6AC8:
    try .L_F6ADC
      button_held BIT_DOWN
      do_move M_JNE_SYPU2
.L_F6ADC:
    try .L_F6AF0
      if_flag 8
      do_move M_JNE_YOKE_KATA
.L_F6AF0:
    do_move M_YT_RSTRAIGHT_MID
.L_F6AF8:
    or_else .L_F6B0C
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_F6B0C:
    or_else .L_F6B20
      if_mode 0
      goto .L_F6590
.L_F6B20:
    by_stick .L_F6B30, .L_F6B38, .L_F6BB8
.L_F6B30:
    goto .L_F6BB8
.L_F6B38:
    try .L_F6BB8
      if_throw 25
      within 8
      pressed BACK
      within 16
      held 0
      pressed BACK
      then .L_F6B68
      do_move M_JANE_KABE_NIGE01
.L_F6B68:
      case 1, .L_F6B88
      case 7, .L_F6BA0
      look_again .L_F6B68
.L_F6B88:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_JANE_KABE_NIGE02
.L_F6BA0:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_JANE_KABE_NIGE_F
.L_F6BB8:
    try .L_F6C3C
      held FORWARD
      within 40
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      then .L_F6BF0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_HIZAKERI2_NN, 0xC00, 0x80000000
.L_F6BF0:
      case 2, .L_F6C04
      look_again .L_F6BF0
.L_F6C04:
      try .L_F6C38
        load_w 0x2330
        is 1
        within 16
        held FORWARD
        allow FORWARD + DOWN, 6
        held DOWN
        wait_frame 0x1A2E
        do_move M_ST_HIZA_KI
.L_F6C38:
      no_move
.L_F6C3C:
    try .L_F6C50
      button_held BIT_DOWN
      do_move M_JNE_SYKI2
.L_F6C50:
    try .L_F6C64
      if_flag 8
      do_move M_ST_KI_HI
.L_F6C64:
    try .L_F6CDC
      button_free BIT_DOWN
      try .L_F6C94
        if_throw 24
        then .L_F6CA4
        do_throw M_PG_NG_MIS_00, 0x2F00, M_HIZAKERI_N, 0x1E01, 0x8
.L_F6C94:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_HIZAKERI_NN, 0xC00, 0x80000000
.L_F6CA4:
      case 6, .L_F6CB8
      look_again .L_F6CA4
.L_F6CB8:
      load_w 0x2330
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_HIZAKERI02_N, 0xC00
.L_F6CDC:
    no_move
.L_F6CE0:
    or_else .L_F6CF4
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_F6CF4:
    or_else .L_F6D08
      if_mode 0
      goto .L_F5D10
.L_F6D08:
    try .L_F6D54
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_F6D4C
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_F6D4C:
      do_move M_HAZUSI_A2
.L_F6D54:
    try .L_F6D74
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_SKO_JANE_PU
.L_F6D74:
    try .L_F6D90
      then .L_F6DBC
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_F6D90:
    try .L_F6EC8
      then .L_F6DBC
      try .L_F6DB4
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_F6DB4:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_F6DBC:
      case 1, .L_F6E7C
      case 2, .L_F6EAC
      case 7, .L_F6DE8
      look_again .L_F6DBC
.L_F6DE8:
      try .L_F6E38
        if_no_flag 1
        try .L_F6E1C
          if_no_flag 6
          try .L_F6E14
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_F6E14:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_F6E1C:
        try .L_F6E30
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_F6E30:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_F6E38:
      try .L_F6E60
        if_no_flag 6
        try .L_F6E58
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_F6E58:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_F6E60:
      try .L_F6E74
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_F6E74:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_F6E7C:
      try .L_F6E90
        held FORWARD
        do_after_shift M_GA_HATAKI
.L_F6E90:
      try .L_F6EA4
        held BACK
        do_after_shift M_GA_YT_MPU
.L_F6EA4:
      do_after_shift M_GA_STRAIGHT
.L_F6EAC:
      try .L_F6EC0
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_F6EC0:
      do_after_shift M_GA_HIZA_MID
.L_F6EC8:
    no_move
.L_F6ECC:
    try .L_F6EF4
      held BACK
      try .L_F6EEC
        if_no_flag 6
        do_move M_JANE_POSE1
.L_F6EEC:
      do_move M_JANE_POSE2
.L_F6EF4:
    no_move
.L_F6EF8:
    try .L_F6F18
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_F6F18:
    try .L_F6F38
      pressed BACK
      within 12
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_F6F38:
    try .L_F6F60
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_F6F60:
    held BACK + DOWN
    if_flag 8
    within 12
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_F6F80:
    try .L_F6F98
      if_mode 7
      do_move_flags M_DAT_JUPU_MISS, 0x700, 0x28000000
.L_F6F98:
    then .L_F6384
    do_move_flags M_SJU_PU_SH, 0x700, 0x30000000
.L_F6FAC:
    try .L_F6FC8
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_F6FC8:
    try .L_F6FE0
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_F6FE0:
    or_else .L_F6FF8
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_F6FF8:
    try .L_F700C
      do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_F700C:
    do_move_in_air M_SJU_PU_00, 0x700, 0x30000000

    no_move
.L_F701C:
    try .L_F7034
      button_held BIT_DOWN
      do_move_flags M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_F7034:
    do_move_flags M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_F7040:
    try .L_F7058
      if_mode 7
      do_move_flags M_DAT_JUPU_MISS, 0x700, 0x28000000
.L_F7058:
    do_move_flags M_JU_PU_SH, 0x700, 0x10000000

    no_move
.L_F7068:
    do_move_flags M_JU_KI_START, 0x700, 0x0
.L_F7074:
    try .L_F7090
      held UP
      if_noted 23
      do_move_flags M_DOUBLE_FEET_SFAIL, 0x700, 0x2000000
.L_F7090:
    try .L_F70C0
      held UP
      try .L_F70B4
        if_not_noted 22
        do_move_flags 17843, 0x700, 0x1000000
.L_F70B4:
      do_move_flags 16824, 0x700, 0x1000000
.L_F70C0:
    try .L_F7200
      if_not_noted 11
      try .L_F70E4
        button_held BIT_FORWARD
        do_move_in_air M_SJU_PU_SH, 0x700, 0x10000000
.L_F70E4:
      do_move_in_air M_SJU_PU_SH, 0x700, 0x10000000

      no_move
.L_F70F4:
      try .L_F7200
        if_not_noted 11
        try .L_F7118
          button_held BIT_BACK
          do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_F7118:
        try .L_F7130
          button_held BIT_FORWARD
          do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_F7130:
        try .L_F7148
          button_held BIT_DOWN
          do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_F7148:
        try .L_F715C
          do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_F715C:
        try .L_F7174
          button_held BIT_DOWN
          do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_F7174:
        try .L_F7188
          do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_F7188:
        no_move
.L_F718C:
        try .L_F7200
          if_not_noted 11
          try .L_F7200
            if_no_flag 30
            try .L_F71D8
              if_no_mode 0
              within 24
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              allow BACK + DOWN, 255
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              do_move M_HAZUSI_AIR, 0x700
.L_F71D8:
            within 24
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            allow BACK + DOWN, 255
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            do_move M_DMY_HAZUSI_AIR, 0x700
.L_F7200:
    no_move
.L_F7204:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_F7214:
    try .L_F7238
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_F7238:
    try .L_F725C
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_F725C:
    try .L_F7270
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_F7270:
    try .L_F7284
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_F7284:
    try .L_F7298
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_F7298:
    try .L_F72AC
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_F72AC:
    try .L_F72C0
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_F72C0:
    try .L_F72D4
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_F72D4:
    try .L_F72E8
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_F72E8:
    try .L_F72FC
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_F72FC:
    do_move_side 0, 0x1D80
.L_F7304:
    try .L_F7318
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_F7318:
    try .L_F732C
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_F732C:
    try .L_F7340
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_F7340:
    try .L_F7354
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_F7354:
    do_move_side 0, 0x1D40
.L_F735C:
    try .L_F7370
      if_answer 6
      goto .L_F7380
.L_F7370:
    no_move
.L_F7374:
    try .L_F74AC
      if_answer 5
.L_F7380:
      or_else .L_F74A8
        if_no_answer 0
        try .L_F73B0
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_F73B0:
        try .L_F73D8
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_F73D8:
        try .L_F73F4
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_F73F4:
        try .L_F7418
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_F7418:
        try .L_F7440
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_F7440:
        try .L_F745C
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_F745C:
        try .L_F7478
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_F7478:
        try .L_F7494
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_F7494:
        try .L_F74A8
          held_now 0
          if_answer 30
          do_answer
.L_F74A8:
      no_move
.L_F74AC:
    no_move

# EMI
entry   emi_command_script
    case 1, .L_F7718
    case 2, .L_F7BC4
    case 3, .L_F81E4
    case 5, .L_F7EF8
    case 6, .L_F829C
    case 7, .L_F83FC
    case 0, .L_F85D8
    case 8, .L_F85C0
    case 0x101, .L_F8ABC
    case 0x102, .L_F8CAC
    case 0x104, .L_F8DCC
    case 0x103, .L_F8C0C
    case 0x105, .L_F8ABC
    case 0x106, .L_F8C48
    case 0x107, .L_F8C64
    case 0x100, .L_F8D50
    case 0x20001, .L_F868C
    case 0x20002, .L_F86B8
    case 0x40001, .L_F8894
    case 0x40002, .L_F88A4
    case 0x10001, .L_F88C8
    case 0x10002, .L_F88EC
    case 0x30001, .L_F88F8
    case 0x30002, .L_F8978
    case 0x20005, .L_F868C
    case 0x20006, .L_F86B8
    case 0x40005, .L_F8894
    case 0x40006, .L_F88A4
    case 0x10005, .L_F88C8
    case 0x10006, .L_F88EC
    case 0x30005, .L_F88F8
    case 0x30006, .L_F8978
    case 0x20003, .L_F868C
    case 0x40003, .L_F8894
    case 0x10003, .L_F88C8
    case 0x30003, .L_F88F8
    case 0x20007, .L_F8888
    case 0x40007, .L_F8894
    case 0x10007, .L_F8888
    case 0x30007, .L_F8A10
    case 0x50005, .L_F8F1C
    case 0x50007, .L_F8F34
    case 0x90007, .L_F8DD4
    case 0xa0000, .L_F8EC4
    case 0x60001, .L_F7718
    case 0x60002, .L_F7BC4
    case 0x60003, .L_F81E4
    case 0x60005, .L_F7EF8
    case 0x60006, .L_F829C
    case 0x60007, .L_F83FC
    case 0x30000, .L_F8AAC
    no_move
.L_F7718:
    or_else .L_F7740
      if_status 28
      try .L_F7738
        button_held BIT_DOWN
        do_move M_NIGHTS_SLIDER
.L_F7738:
      do_move M_TA_PU_BODY_03
.L_F7740:
    or_else .L_F7798
      if_mode 0
.L_F774C:
      try .L_F7760
        held DOWN
        do_move M_SY_RPU
.L_F7760:
      then .L_F7770
      do_move M_RPU_00
.L_F7770:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F7ADC
      do_move M_TA_PUNCH_GRE1
.L_F7798:
    by_stick .L_F77A8, .L_F7978, .L_F7A88
.L_F77A8:
    try .L_F77FC
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      then .L_F77D4
      do_move M_TAKA_P
.L_F77D4:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      then .L_F7818
      do_move M_SCREW_HEAD
.L_F77FC:
    try .L_F78C4
      held FORWARD + DOWN
      then .L_F7818
      do_move M_SCREW_HEAD
.L_F7818:
      case 7, .L_F785C
      case 3, .L_F7838
      look_again .L_F7818
.L_F7838:
      try .L_F7858
        wait_frame 0x1A2E
        before_frame 0x1A2E, 8
        do_move M_SCREW_HEAD2
.L_F7858:
      no_move
.L_F785C:
      wait_frame 0x1A2E, 4
      before_frame 0x1A2E, 12
      then .L_F787C
      do_move M_SCREW_HEAD_FUSE
.L_F787C:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 20
      then .L_F78A4
      do_move M_HIRA_OYO
.L_F78A4:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 20
      do_move M_HIRA_OYO_OYO
.L_F78C4:
    try .L_F795C
      within 6
      pressed FORWARD
      then .L_F78E4
      do_move M_KEMI_MID_PU
.L_F78E4:
      case 1, .L_F78F8
      look_again .L_F78E4
.L_F78F8:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F7918
      do_move M_KONO_KONO
.L_F7918:
      case 7, .L_F792C
      look_again .L_F7918
.L_F792C:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_KONO_KONO_NE

      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TA_CPU_M02
.L_F795C:
    try .L_F7970
      held FORWARD
      do_move M_SUPYA_STRAIGHT
.L_F7970:
    goto .L_F7A88
.L_F7978:
    try .L_F7A88
      button_free BIT_DOWN
      held BACK
      then .L_F79A4
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_BINTA
.L_F79A4:
      case 1, .L_F79D0
      case 2, .L_F7A08
      case 7, .L_F7A3C
      look_again .L_F79A4
.L_F79D0:
      try .L_F7A04
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_F79A4
        count_hit 0x6076
        do_move M_TA_GU_BINTA
.L_F7A04:
      no_move
.L_F7A08:
      try .L_F7A38
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_F79A4
        do_move M_GA_RABBIT_KNEE
.L_F7A38:
      no_move
.L_F7A3C:
      try .L_F7A84
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_F84D8
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_F7A84:
      no_move
.L_F7A88:
    try .L_F7AA4
      if_mode 7
      within 8
      pressed DOWN
      do_move M_KEMI_DAT_PUNCH
.L_F7AA4:
    try .L_F7AB8
      button_held BIT_DOWN
      do_move M_TEC_SY_PU
.L_F7AB8:
    try .L_F7ACC
      if_flag 8
      do_move M_ST_BANZAI
.L_F7ACC:
    then .L_F7ADC
    do_move M_PUNCH_TEC01
.L_F7ADC:
    case 1, .L_F7B1C
    case 2, .L_F7AFC
    look_again .L_F7ADC
.L_F7AFC:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_F7EBC
    do_move M_PUKI_TEC
.L_F7B1C:
    wait_frame 0x1A2E
    then .L_F7B34
    do_move M_PUNCH_TEC02
.L_F7B34:
    case 1, .L_F7B48
    look_again .L_F7ADC
.L_F7B48:
    wait_frame 0x1A2E
    then .L_F7B60
    do_move M_PUNCH_TEC03
.L_F7B60:
    case 2, .L_F7B74
    look_again .L_F7B60
.L_F7B74:
    try .L_F7BAC
      held DOWN
      wait_frame 0x1A2E
      then .L_F7B98
      do_move M_TEC_SY_SKI
.L_F7B98:
      case 7, .L_F7E0C
      look_again .L_F7B98
.L_F7BAC:
    wait_frame 0x1A2E
    then .L_F7EBC
    do_move M_PPPK_TEC
.L_F7BC4:
    or_else .L_F7BEC
      if_mode 7
      try .L_F7BEC
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_DOWN_LK02, 0x1F00
.L_F7BEC:
    or_else .L_F7C14
      if_status 28
      try .L_F7C0C
        button_held BIT_DOWN
        do_move M_RUN_SPIN_KICK
.L_F7C0C:
      do_move M_DAAASH_KICK
.L_F7C14:
    or_else .L_F7C6C
      if_mode 0
.L_F7C20:
      try .L_F7C48
        held FORWARD
        then .L_F79A4
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_RABBIT_KNEE_R
.L_F7C48:
      try .L_F7C5C
        button_held BIT_DOWN
        do_move M_LOW_DROP_R
.L_F7C5C:
      try .L_F7C6C
        do_move M_RKI_00
.L_F7C6C:
    by_stick .L_F7C7C, .L_F7C9C, .L_F7D2C
.L_F7C7C:
    from_frame 0
    try .L_F7C94
      held FORWARD + DOWN
      do_move M_FLIP_MK
.L_F7C94:
    goto .L_F7D2C
.L_F7C9C:
    try .L_F7D0C
      held BACK + DOWN
      then .L_F7CC4
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAS_LOW_SPKI
.L_F7CC4:
      case 2, .L_F7CD8
      look_again .L_F7CC4
.L_F7CD8:
      try .L_F7D08
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_F7CC4
        count_hit 0x6076
        do_move M_GAS_LOW_SPKI
.L_F7D08:
      no_move
.L_F7D0C:
    try .L_F7D2C
      button_free BIT_DOWN
      held BACK
      then .L_F79A4
      do_move M_GA_RABBIT_KNEE
.L_F7D2C:
    try .L_F7DD0
      within 6
      pressed DOWN
      then .L_F7D4C
      do_move M_TOE_02
.L_F7D4C:
      case 2, .L_F7D74
      case 6, .L_F7D74
      case 128, .L_F7DC8
      no_move
.L_F7D74:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F7D94
      do_move M_TOE_TOE
.L_F7D94:
      case 2, .L_F7DB0
      case 6, .L_F7DB0
      no_move
.L_F7DB0:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TOE_TOE_MK
.L_F7DC8:
      do_move_forget M_CAN_TOE_KICK, 0x1A00
.L_F7DD0:
    try .L_F7E3C
      button_held BIT_DOWN
      then .L_F7DEC
      do_move M_TEC_SY_SKI
.L_F7DEC:
      case 2, .L_F7E24
      case 7, .L_F7E0C
      look_again .L_F7DEC
.L_F7E0C:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TEC_SY_SKI_NE
.L_F7E24:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 5
      do_move M_TEC_SYKI_LDROP
.L_F7E3C:
    try .L_F7EA0
      if_flag 8
      then .L_F7E58
      do_move M_TOE_02
.L_F7E58:
      case 2, .L_F7E80
      case 6, .L_F7E80
      case 128, .L_F7E98
      no_move
.L_F7E80:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TOE_TOE_MK
.L_F7E98:
      do_move_forget M_CAN_TOE_KICK, 0x1A00
.L_F7EA0:
    try .L_F7EE8
      held FORWARD
      then .L_F7EBC
      do_move M_BARRY_KICK
.L_F7EBC:
      case 7, .L_F7ED0
      look_again .L_F7EBC
.L_F7ED0:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 4
      do_move M_BARRY_NE
.L_F7EE8:
    then .L_F7EBC
    do_move M_BARRY_KICK
.L_F7EF8:
    or_else .L_F7F80
      if_throw 22
      try .L_F7F2C
        held UP
        then .L_F7F20
        do_move M_DMY_AIRPLANE_N, 0xC00
.L_F7F20:
        is 128
        do_action_45
.L_F7F2C:
      try .L_F7F48
        held DOWN
        then .L_F7F20
        do_move M_DMY_SCREW_DDT_N, 0xC00
.L_F7F48:
      try .L_F7F64
        button_held BIT_FORWARD
        then .L_F7F20
        do_move M_DMY_SCREW_BUSTER_N, 0xC00
.L_F7F64:
      try .L_F7F80
        button_held BIT_BACK
        then .L_F7F20
        do_move M_DMY_KOTENAGE_N, 0xC00
.L_F7F80:
    or_else .L_F7F94
      if_status 28
      do_move M_TACKLE_N
.L_F7F94:
    try .L_F7FA8
      if_throw 6
      do_move M_CAMEL_04_N, 0xC80
.L_F7FA8:
    try .L_F7FBC
      if_throw 7
      do_move M_CAMEL_SY_N, 0xC80
.L_F7FBC:
    try .L_F800C
      try .L_F7FEC
        if_throw 2
        try .L_F7FE4
          if_flag 1
          do_move M_R_MAKI_NAGE_N, 0xC08
.L_F7FE4:
        do_move M_DMY_R_MAKI_NAGE_N, 0xC08
.L_F7FEC:
      if_throw 4
      try .L_F8004
        if_flag 1
        do_move M_L_MAKI_NAGE_N, 0xC04
.L_F8004:
      do_move M_DMY_L_MAKI_NAGE_N, 0xC04
.L_F800C:
    or_else .L_F8020
      if_mode 0
      goto .L_F774C
.L_F8020:
    try .L_F8058
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, M_CR_FLY_N, 0xC00, 0x40000000
.L_F8058:
    try .L_F8084
      within 32
      held DOWN
      allow UP, 255
      held UP
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_AIRPLANE_N, 0xC00, 0x80000000
.L_F8084:
    try .L_F80B8
      within 40
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_SCREW_BUSTER_N, 0xC00, 0x80000000
.L_F80B8:
    try .L_F8130
      within 40
      held BACK
      held BACK + DOWN
      held DOWN
      held FORWARD + DOWN
      held FORWARD
      held 0
      then .L_F80F4
      do_throw M_PG_NG_MIS_00, 0x2F00, M_HIP_BOMB_N, 0xC00, 0x80000000
.L_F80F4:
      is 5
      load_w 0x2330
      is 1
      try .L_F812C
        button_held BIT_BACK
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_HIP_BOMGS_N, 0xC00
.L_F812C:
      no_move
.L_F8130:
    try .L_F814C
      held BACK + DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_KOTENAGE_N, 0xC00, 0x80000000
.L_F814C:
    try .L_F816C
      within 6
      pressed DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_SCREW_DDT_N, 0xC00, 0x80000000
.L_F816C:
    try .L_F8188
      held BACK
      do_throw M_PG_NG_MIS_00, 0x2F00, M_HANAGE_N, 0xC00, 0x80000000
.L_F8188:
    try .L_F819C
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_F819C:
    try .L_F81B8
      if_throw 25
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BUTUKE_N, 0xC00, 0x8
.L_F81B8:
    try .L_F81D4
      if_throw 24
      do_throw M_PG_NG_MIS_00, 0x2F00, M_HIZ_HIZ_HAMMER_N, 0x1E01, 0x8
.L_F81D4:
    do_throw M_PG_NG_MIS_00, 0x2F00, M_TECHNO_KABE_NAGE_N, 0xC00, 0x80000000
.L_F81E4:
    or_else .L_F81F8
      if_mode 0
      goto .L_F774C
.L_F81F8:
    try .L_F820C
      held FORWARD
      do_move M_KUMA_LASER_EP
.L_F820C:
    try .L_F8224
      if_throw 25
      held BACK
      do_move M_KABE_NIGHTS
.L_F8224:
    try .L_F8260
      then .L_F8240
      button_held BIT_DOWN
      do_move M_KUBI_K01
.L_F8240:
      is 7
      wait_frame 0x1A2E, 2
      before_frame 0x1A2E, 2
      do_move M_KUBI_K01_NE
.L_F8260:
    then .L_F8270
    do_move M_GORON
.L_F8270:
    case 3, .L_F8284
    look_again .L_F8270
.L_F8284:
    wait_frame 0x1A2E, 6
    before_frame 0x1A2E, 20
    do_move M_GORON_GORON
.L_F829C:
    or_else .L_F82C4
      if_status 28
      try .L_F82BC
        button_held BIT_DOWN
        do_move M_RUN_SPIN_KICK
.L_F82BC:
      do_move M_DAAASH_KICK
.L_F82C4:
    try .L_F82D8
      if_mode 0
      do_move M_TA_BACK_KICK_HNY
.L_F82D8:
    or_else .L_F82EC
      if_mode 0
      goto .L_F7C20
.L_F82EC:
    by_stick .L_F82FC, .L_F8360, .L_F83E0
.L_F82FC:
    try .L_F8358
      held FORWARD
      follow 1, 20, .L_F831C
      do_move M_ZENCHU_KICK
.L_F831C:
      case 2, .L_F833C
      case 6, .L_F833C
      look_again .L_F831C
.L_F833C:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      forget_follow
      do_move M_LOW_DROP_R
.L_F8358:
    goto .L_F83E0
.L_F8360:
    try .L_F83E0
      if_throw 25
      within 8
      pressed BACK
      within 16
      held 0
      pressed BACK
      then .L_F8390
      do_move M_TECHNO_KABE_NIGE01
.L_F8390:
      case 2, .L_F83B0
      case 7, .L_F83C8
      look_again .L_F8390
.L_F83B0:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TECHNO_KABE_NIGE02
.L_F83C8:
      wait_frame 0x1A2C
      before_frame 0x1A2C
      do_move M_TECHNO_KABE_NIGE_F
.L_F83E0:
    try .L_F83F4
      button_held BIT_DOWN
      do_move M_LOW_DROP
.L_F83F4:
    do_move M_TA_UP_KICK02
.L_F83FC:
    or_else .L_F8410
      if_status 28
      do_move M_DAAASH_KICK
.L_F8410:
    or_else .L_F8424
      if_mode 0
      goto .L_F774C
.L_F8424:
    try .L_F8470
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_F8468
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_F8468:
      do_move M_HAZUSI_A2
.L_F8470:
    try .L_F8490
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_EMI_KO2
.L_F8490:
    try .L_F84AC
      then .L_F84D8
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_F84AC:
    try .L_F85BC
      then .L_F84D8
      try .L_F84D0
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_F84D0:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_F84D8:
      case 1, .L_F8598
      case 2, .L_F85A0
      case 7, .L_F8504
      look_again .L_F84D8
.L_F8504:
      try .L_F8554
        if_no_flag 1
        try .L_F8538
          if_no_flag 6
          try .L_F8530
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_F8530:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_F8538:
        try .L_F854C
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_F854C:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_F8554:
      try .L_F857C
        if_no_flag 6
        try .L_F8574
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_F8574:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_F857C:
      try .L_F8590
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_F8590:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_F8598:
      do_after_shift M_GRA_BINTA
.L_F85A0:
      try .L_F85B4
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_F85B4:
      do_after_shift M_TA_UP_KICK03
.L_F85BC:
    no_move
.L_F85C0:
    try .L_F85D4
      held BACK
      do_move M_TYOHATU_K
.L_F85D4:
    no_move
.L_F85D8:
    try .L_F85F8
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_F85F8:
    try .L_F8618
      pressed BACK
      within 12
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_F8618:
    try .L_F8640
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_F8640:
    try .L_F8668
      held BACK + DOWN
      if_flag 8
      within 12
      button_free BIT_FORWARD
      button_free BIT_BACK
      held BACK + DOWN
      do_move_keep 0, 0x1300
.L_F8668:
    try .L_F8688
      pressed DOWN
      within 12
      held 0
      pressed DOWN
      do_move M_SY_NE
.L_F8688:
    no_move
.L_F868C:
    try .L_F86A4
      if_mode 7
      do_move_flags M_DAT_ROLL_MISS, 0x700, 0x28000000
.L_F86A4:
    then .L_F7ADC
    do_move_flags M_SJU_PU_DH, 0x700, 0x30000000
.L_F86B8:
    try .L_F86D0
      if_noted 20
      if_action_bit 14
      do_move M_NIGE_KERI
.L_F86D0:
    try .L_F86EC
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_F86EC:
    try .L_F8704
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_F8704:
    or_else .L_F871C
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_F871C:
    try .L_F8730
      if_action_bit 14
      do_move M_NIGE_KERI
.L_F8730:
    try .L_F887C
      if_action_bit 15
      then .L_F874C
      do_move M_RABIT_KNEE
.L_F874C:
      case 2, .L_F8798
      case 6, .L_F8798
      case 7, .L_F8778
      look_again .L_F874C
.L_F8778:
      try .L_F8798
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_RABIT_KNEE_NE
.L_F8798:
      try .L_F87C0
        wait_frame 0x1A2E
        before_frame 0x1A2E
        then .L_F87EC
        do_move M_RABIT_KNEE_AERIAL_K
.L_F87C0:
      try .L_F87E8
        wait_frame 0x1A2E, 20
        before_frame 0x1A2E, 28
        then .L_F87EC
        do_move M_RABIT_KNEE_AK
.L_F87E8:
      no_move
.L_F87EC:
      case 2, .L_F8838
      case 6, .L_F8838
      case 7, .L_F8818
      look_again .L_F87EC
.L_F8818:
      try .L_F8838
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_RABIT_KNEE_AK_NE
.L_F8838:
      try .L_F8858
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_AERIAL_K_LK
.L_F8858:
      try .L_F8878
        wait_frame 0x1A2E, 24
        before_frame 0x1A2E, 32
        do_move M_AERIAL_K_LK2
.L_F8878:
      no_move
.L_F887C:
    do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_F8888:
    do_move_flags M_BARU_JUMP, 0x700, 0x800000
.L_F8894:
    do_move_in_air M_SJU_PU_00, 0x700, 0x30000000

    no_move
.L_F88A4:
    try .L_F88BC
      button_held BIT_DOWN
      do_move_in_air M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_F88BC:
    do_move_in_air M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_F88C8:
    try .L_F88DC
      do_move_flags M_DAT_ROLL_MISS, 0x700, 0x28000000
.L_F88DC:
    do_move_flags M_JU_PU_DH, 0x700, 0x10000000

    no_move
.L_F88EC:
    do_move_flags M_KEMI_HOMING_K, 0x700, 0x28000000
.L_F88F8:
    try .L_F892C
      held UP
      try .L_F891C
        if_noted 23
        do_move_flags M_KABE_KARA_ATK, 0x700, 0x2000000
.L_F891C:
      if_action_arg 8
      do_move_flags M_KABE_KARA_ATK, 0x700, 0x400000
.L_F892C:
    try .L_F895C
      held UP
      try .L_F8950
        if_not_noted 22
        do_move_flags 17843, 0x700, 0x1000000
.L_F8950:
      do_move_flags 16824, 0x700, 0x1000000
.L_F895C:
    try .L_F8AA8
      if_not_noted 11
      do_move_in_air M_SJU_PU_DH, 0x700, 0x10000000

      no_move
.L_F8978:
      try .L_F8AA8
        if_not_noted 11
        try .L_F899C
          button_held BIT_BACK
          do_move_in_air M_JU_RKI_00, 0x700, 0x10000000
.L_F899C:
        try .L_F89B4
          button_held BIT_FORWARD
          do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_F89B4:
        try .L_F89CC
          button_held BIT_DOWN
          do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_F89CC:
        try .L_F89E0
          do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_F89E0:
        try .L_F89F8
          button_held BIT_DOWN
          do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_F89F8:
        try .L_F8A0C
          do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_F8A0C:
        no_move
.L_F8A10:
        try .L_F8AA8
          if_not_noted 11
          try .L_F8A84
            if_no_flag 30
            try .L_F8A5C
              if_no_mode 0
              within 24
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              allow BACK + DOWN, 255
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              do_move M_HAZUSI_AIR, 0x700
.L_F8A5C:
            within 24
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            allow BACK + DOWN, 255
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            do_move M_DMY_HAZUSI_AIR, 0x700
.L_F8A84:
          try .L_F8A9C
            if_throw 16
            held BACK
            do_move 17018, 0x2200
.L_F8A9C:
          do_move_in_air M_SJU_PU_DH, 0x700, 0x10000000
.L_F8AA8:
    no_move
.L_F8AAC:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_F8ABC:
    try .L_F8AD4
      if_mode 0
      held DOWN
      do_move M_NE_REV_MP
.L_F8AD4:
    try .L_F8BDC
      if_mode 0
      then .L_F8AF0
      do_move M_NE_REV_MP3
.L_F8AF0:
      case 1, .L_F8B28
      case 7, .L_F8B10
      look_again .L_F8AF0
.L_F8B10:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_NE_REV_MP_NE
.L_F8B28:
      wait_frame 0x1A2E, 5
      before_frame 0x1A2E, 5
      then .L_F8B48
      do_move M_NE_REV_MP_02
.L_F8B48:
      case 1, .L_F8B5C
      look_again .L_F8B48
.L_F8B5C:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F8B7C
      do_move M_NE_REV_MP_03
.L_F8B7C:
      case 1, .L_F8B90
      look_again .L_F8B7C
.L_F8B90:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F8BB0
      do_move M_NE_REV_MP_04
.L_F8BB0:
      case 1, .L_F8BC4
      look_again .L_F8BB0
.L_F8BC4:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_NE_REV_MP_05
.L_F8BDC:
    then .L_F8BEC
    do_move M_NE_BANZAI
.L_F8BEC:
    is 1
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    do_move M_BAN_BANZAI
.L_F8C0C:
    then .L_F8C1C
    do_move M_NE_JUMP
.L_F8C1C:
    case 3, .L_F8C30
    look_again .L_F8C1C
.L_F8C30:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    do_move M_NE_JUMP_X2
.L_F8C48:
    try .L_F8C5C
      if_mode 0
      do_move M_NE_REV_LK
.L_F8C5C:
    do_move M_NE_DKICK
.L_F8C64:
    then .L_F8C74
    do_move M_NE_KUBI_K
.L_F8C74:
    case 0x107, .L_F8C88
    look_again .L_F8C74
.L_F8C88:
    try .L_F8CA8
      wait_frame 0x1A2E, 2
      before_frame 0x1A2E, 2
      do_move M_KUBI_K01_NE
.L_F8CA8:
    no_move
.L_F8CAC:
    try .L_F8CE8
      if_mode 0
      then .L_F8CC8
      do_move M_NE_REV_LK
.L_F8CC8:
      is 2
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_NE_REV_LKLK
.L_F8CE8:
    try .L_F8CFC
      button_held BIT_BACK
      do_move M_NE_MATA
.L_F8CFC:
    try .L_F8D18
      follow 1, 10, .L_F8D18
      do_move M_NE_MK
.L_F8D18:
    is 0x105
    wait_frame 0x1A2E
    before_frame 0x1A2E, 10
    load_foe_w 0x6C
    case_bits 0x80A0000, .L_F8D4C
    if_no_mode 0
    do_move M_KANI_N, 0xC00
.L_F8D4C:
    no_move
.L_F8D50:
    try .L_F8DCC
      button_free BIT_UP
      try .L_F8D88
        within 12
        pressed DOWN
        within 20
        held 0
        pressed DOWN
        then .L_F8C1C
        do_move M_NE_JUMP
.L_F8D88:
      try .L_F8DA8
        pressed FORWARD
        within 24
        held 0
        pressed FORWARD
        do_move 0, 0x32A1
.L_F8DA8:
      try .L_F8DC8
        pressed BACK
        within 24
        held 0
        pressed BACK
        do_move 0, 0x32A3
.L_F8DC8:
      no_move
.L_F8DCC:
    do_move M_NE_SY
.L_F8DD4:
    try .L_F8DF8
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_F8DF8:
    try .L_F8E1C
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_F8E1C:
    try .L_F8E30
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_F8E30:
    try .L_F8E44
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_F8E44:
    try .L_F8E58
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_F8E58:
    try .L_F8E6C
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_F8E6C:
    try .L_F8E80
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_F8E80:
    try .L_F8E94
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_F8E94:
    try .L_F8EA8
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_F8EA8:
    try .L_F8EBC
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_F8EBC:
    do_move_side 0, 0x1D80
.L_F8EC4:
    try .L_F8ED8
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_F8ED8:
    try .L_F8EEC
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_F8EEC:
    try .L_F8F00
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_F8F00:
    try .L_F8F14
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_F8F14:
    do_move_side 0, 0x1D40
.L_F8F1C:
    try .L_F8F30
      if_answer 6
      goto .L_F8F40
.L_F8F30:
    no_move
.L_F8F34:
    try .L_F906C
      if_answer 5
.L_F8F40:
      or_else .L_F9068
        if_no_answer 0
        try .L_F8F70
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_F8F70:
        try .L_F8F98
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_F8F98:
        try .L_F8FB4
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_F8FB4:
        try .L_F8FD8
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_F8FD8:
        try .L_F9000
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_F9000:
        try .L_F901C
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_F901C:
        try .L_F9038
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_F9038:
        try .L_F9054
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_F9054:
        try .L_F9068
          held_now 0
          if_answer 30
          do_answer
.L_F9068:
      no_move
.L_F906C:
    no_move

# MAHLER
entry   mahler_command_script
    case 1, .L_F9278
    case 2, .L_F9670
    case 3, .L_F9CD0
    case 5, .L_F98A8
    case 6, .L_F9DC4
    case 7, .L_FA030
    case 0, .L_FA220
    case 8, .L_FA208
    case 0x20001, .L_FA2C8
    case 0x20002, .L_FA2F4
    case 0x40001, .L_FA3B4
    case 0x40002, .L_FA3C4
    case 0x10001, .L_FA3E8
    case 0x10002, .L_FA410
    case 0x30001, .L_FA41C
    case 0x30002, .L_FA49C
    case 0x20005, .L_FA2C8
    case 0x20006, .L_FA354
    case 0x40005, .L_FA3B4
    case 0x40006, .L_FA3C4
    case 0x10005, .L_FA3E8
    case 0x10006, .L_FA410
    case 0x30005, .L_FA41C
    case 0x30006, .L_FA49C
    case 0x20003, .L_FA2C8
    case 0x40003, .L_FA3B4
    case 0x10003, .L_FA3E8
    case 0x30003, .L_FA41C
    case 0x20007, .L_FA2C8
    case 0x40007, .L_FA3B4
    case 0x10007, .L_FA3E8
    case 0x30007, .L_FA534
    case 0x50005, .L_FA728
    case 0x50007, .L_FA740
    case 0x90007, .L_FA5E0
    case 0xa0000, .L_FA6D0
    case 0x60001, .L_F9278
    case 0x60002, .L_F9670
    case 0x60003, .L_F9CD0
    case 0x60005, .L_F98A8
    case 0x60006, .L_F9DC4
    case 0x60007, .L_FA030
    case 0x30000, .L_FA5D0
    no_move
.L_F9278:
    or_else .L_F928C
      if_status 28
      do_move M_TA_PU_BODY_03
.L_F928C:
    or_else .L_F92FC
      if_mode 0
.L_F9298:
      try .L_F92AC
        held DOWN
        do_move M_SY_RPU
.L_F92AC:
      then .L_F92BC
      do_move M_RPU_00
.L_F92BC:
      case 1, .L_F92D0
      look_again .L_F92BC
.L_F92D0:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F9580
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_01
.L_F92FC:
    by_stick .L_F930C, .L_F93D0, .L_F94A0
.L_F930C:
    try .L_F9334
      held FORWARD
      within 40
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      do_move M_MAH_TOR_PUNCH
.L_F9334:
    try .L_F9348
      held FORWARD + DOWN
      do_move M_TA_GUI_UPPER
.L_F9348:
    try .L_F93C8
      within 6
      pressed FORWARD
      then .L_F9368
      do_move M_SLIP_ELBO
.L_F9368:
      case 1, .L_F937C
      look_again .L_F9368
.L_F937C:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_F939C
      do_move M_SLIP_ELBO_ELBO
.L_F939C:
      case 1, .L_F93B0
      look_again .L_F939C
.L_F93B0:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_SLIP_ELBO_ELBO_DP
.L_F93C8:
    goto .L_F94A0
.L_F93D0:
    try .L_F94A0
      button_free BIT_DOWN
      held BACK
      then .L_F93FC
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_STRAIGHT
.L_F93FC:
      case 1, .L_F941C
      case 7, .L_F9454
      look_again .L_F93FC
.L_F941C:
      try .L_F9450
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_F93FC
        count_hit 0x6076
        do_move M_TA_GU_STRAIGHT
.L_F9450:
      no_move
.L_F9454:
      try .L_F949C
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_FA10C
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_F949C:
      no_move
.L_F94A0:
    try .L_F94BC
      if_mode 7
      within 8
      pressed DOWN
      do_move M_DOWN_ELBO
.L_F94BC:
    try .L_F94D0
      button_held BIT_DOWN
      do_move M_SY_PU_SYO_L_2
.L_F94D0:
    try .L_F94E4
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_F94E4:
    try .L_F9510
      nearer_than 1.3
      then .L_F9580
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_00
.L_F9510:
    try .L_F9538
      held FORWARD
      then .L_F9580
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_02
.L_F9538:
    try .L_F9564
      farther_than 2.0
      then .L_F9580
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_02
.L_F9564:
    then .L_F9580
    follow_throw 0x1, 0x2C
    do_move M_TA_PUNCH_01
.L_F9580:
    case 1, .L_F95EC
    case 2, .L_F95A0
    look_again .L_F9580
.L_F95A0:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    then .L_F95C0
    do_move M_PK
.L_F95C0:
    case 1, .L_F95D4
    look_again .L_F95C0
.L_F95D4:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_TA_KI_UPPER
.L_F95EC:
    wait_frame 0x1A2E
    then .L_F9604
    do_move M_MAH_PP
.L_F9604:
    case 1, .L_F9624
    case 2, .L_F9658
    look_again .L_F9604
.L_F9624:
    try .L_F9648
      held FORWARD
      wait_frame 0x1A2E, 8
      before_frame 0x1A2E, 8
      do_move M_TA_PU_BODY_03
.L_F9648:
    wait_frame 0x1A2E
    do_move M_BM_BB_UPPER
.L_F9658:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_TA_2PUKI_00
.L_F9670:
    or_else .L_F9698
      if_mode 7
      try .L_F9698
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_DAT_ONIFUMI, 0x1F00
.L_F9698:
    or_else .L_F96C0
      if_status 28
      try .L_F96B8
        button_held BIT_DOWN
        do_move M_SLIDING_00
.L_F96B8:
      do_move M_TA_KI_HIZA_RUN
.L_F96C0:
    or_else .L_F96F8
      if_mode 0
.L_F96CC:
      try .L_F96E0
        button_held BIT_DOWN
        do_move M_REV_LK
.L_F96E0:
      try .L_F96F8
        then .L_F9850
        do_move M_REV_HK
.L_F96F8:
    by_stick .L_F9708, .L_F976C, .L_F97DC
.L_F9708:
    from_frame 1
    from_frame 0
    try .L_F9764
      held FORWARD + DOWN
      then .L_F972C
      do_move M_TA_SKI_MID_BM
.L_F972C:
      case 2, .L_F9740
      look_again .L_F972C
.L_F9740:
      try .L_F9760
        wait_frame 0x1A2E, 8
        before_frame 0x1A2E, 8
        do_move M_TA_SKI_HI_BM2
.L_F9760:
      no_move
.L_F9764:
    goto .L_F97DC
.L_F976C:
    try .L_F97DC
      held BACK + DOWN
      then .L_F9794
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAS_LOW_SPKI
.L_F9794:
      case 2, .L_F97A8
      look_again .L_F9794
.L_F97A8:
      try .L_F97D8
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_F9794
        count_hit 0x6076
        do_move M_GAS_LOW_SPKI
.L_F97D8:
      no_move
.L_F97DC:
    try .L_F9824
      button_held BIT_DOWN
      then .L_F97F8
      do_move M_SY_KI_SYO_L
.L_F97F8:
      case 2, .L_F980C
      look_again .L_F97F8
.L_F980C:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_LOW_HIKICK
.L_F9824:
    try .L_F9840
      held FORWARD
      then .L_F9850
      do_move M_TA_KI_SYO_LL
.L_F9840:
    then .L_F9850
    do_move M_TA_KI_SYO_L
.L_F9850:
    case 1, .L_F9870
    case 2, .L_F9890
    look_again .L_F9850
.L_F9870:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_F9580
    do_move M_SA_HKI_STP
.L_F9890:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_HIKI_MDKI01
.L_F98A8:
    or_else .L_F9930
      if_throw 22
      try .L_F98DC
        held UP
        then .L_F98D0
        do_move M_DMY_DEATH_F_04_N, 0xC00
.L_F98D0:
        is 128
        do_action_45
.L_F98DC:
      try .L_F98F8
        held DOWN
        then .L_F98D0
        do_move M_DMY_V_BRAIN_N, 0xC00
.L_F98F8:
      try .L_F9914
        button_held BIT_FORWARD
        then .L_F98D0
        do_move M_DMY_WHIP_N, 0xC00
.L_F9914:
      try .L_F9930
        button_held BIT_BACK
        then .L_F98D0
        do_move M_DMY_FACE_S_N, 0xC00
.L_F9930:
    or_else .L_F9944
      if_status 28
      do_move M_RUN_SHOULDER
.L_F9944:
    try .L_F997C
      if_mode 7
      within 40
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      held 0
      do_throw M_DWN_TSUKAMI, 0x2F01, M_D_FACE_N, 0xC00, 0x80000
.L_F997C:
    try .L_F9994
      if_throw 6
      held BACK
      do_move M_B_HIZA_04_N, 0xC80
.L_F9994:
    try .L_F99A8
      if_throw 6
      do_move M_GMS_N, 0xC80
.L_F99A8:
    try .L_F99BC
      if_throw 7
      do_move M_GMS_SYA_N, 0xC80
.L_F99BC:
    try .L_F9A0C
      try .L_F99EC
        if_throw 2
        try .L_F99E4
          if_flag 1
          do_move M_R_KAKAE_N, 0xC08
.L_F99E4:
        do_move M_DMY_R_KAKAE_N, 0xC08
.L_F99EC:
      if_throw 4
      try .L_F9A04
        if_flag 1
        do_move M_L_LLL_N, 0xC04
.L_F9A04:
      do_move M_DMY_L_LLL_N, 0xC04
.L_F9A0C:
    or_else .L_F9A20
      if_mode 0
      goto .L_F9298
.L_F9A20:
    try .L_F9A54
      within 24
      held BACK
      allow FORWARD, 255
      held FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BM_NAGE_N, 0xC00, 0x80000000
.L_F9A54:
    try .L_F9A8C
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, 19195, 0xC00, 0x40000000
.L_F9A8C:
    try .L_F9ABC
      within 20
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      allow BACK + DOWN, 4
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_PNUT_CRASH_N, 0xC00, 0x80000000
.L_F9ABC:
    try .L_F9AF0
      within 40
      held BACK
      held BACK + DOWN
      held DOWN
      held FORWARD + DOWN
      held FORWARD
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_WIND_BRK_N, 0xC00, 0x80000000
.L_F9AF0:
    try .L_F9BB0
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      if_throw 24
      then .L_F9B28
      do_throw M_PG_NG_MIS_00, 0x2F00, M_DIVERS_SUPLEX_N, 0x1E01, 0x8
.L_F9B28:
      is 5
      load_w 0x2330
      is 1
      try .L_F9B74
        within 22
        held UP
        held FORWARD + UP
        held FORWARD
        held FORWARD + DOWN
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_SUPERDIVERS_N2, 0xC00
.L_F9B74:
      try .L_F9BAC
        within 22
        held UP
        held BACK + UP
        held BACK
        held BACK + DOWN
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_SUPERDIVERS_N2, 0xC00
.L_F9BAC:
      no_move
.L_F9BB0:
    try .L_F9BDC
      within 12
      pressed DOWN
      within 20
      held 0
      pressed DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_J_BRAIN_N, 0xC00, 0x80000000
.L_F9BDC:
    try .L_F9BF8
      held BACK + DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_DEATH_F_04_N, 0xC00, 0x80000000
.L_F9BF8:
    try .L_F9C14
      button_held BIT_DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_V_BRAIN_N, 0xC00, 0x80000000
.L_F9C14:
    try .L_F9C30
      button_held BIT_FORWARD
      do_throw M_PG_NG_MIS_00, 0x2F00, M_WHIP_N, 0xC00, 0x80000000
.L_F9C30:
    try .L_F9C68
      button_held BIT_BACK
      try .L_F9C58
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_BWALL_FACE_N, 0x1E02, 0x8
.L_F9C58:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_FACE_S_N, 0xC00, 0x80000000
.L_F9C68:
    try .L_F9C7C
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_F9C7C:
    try .L_F9CD0
      button_free BIT_DOWN
      try .L_F9CA4
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_WALL_BACK3_N, 0x1E02, 0x8
.L_F9CA4:
      try .L_F9CC0
        if_throw 24
        do_throw M_PG_NG_MIS_00, 0x2F00, M_KOSURI_N, 0x1E01, 0x8
.L_F9CC0:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_ATAMA_N, 0xC00, 0x80000000
.L_F9CD0:
    or_else .L_F9CE4
      if_status 28
      do_move M_TA_PU_BODY_03
.L_F9CE4:
    or_else .L_F9CF8
      if_mode 0
      goto .L_F9298
.L_F9CF8:
    by_stick .L_F9D88, .L_F9D08, .L_F9D88
.L_F9D08:
    try .L_F9D88
      held BACK
      then .L_F9D24
      do_move M_NAGU
.L_F9D24:
      case 1, .L_F9D4C
      case 128, .L_F9D44
      look_again .L_F9D24
.L_F9D44:
      do_move M_CAN_NAGU
.L_F9D4C:
      wait_frame 0x1A2E
      then .L_F9D64
      do_move M_NAGU_NAGU
.L_F9D64:
      case 1, .L_F9D78
      look_again .L_F9D64
.L_F9D78:
      wait_frame 0x1A2E
      do_move M_NAGU_NAGU_NAGU
.L_F9D88:
    then .L_F9D98
    do_move M_L_HOOK
.L_F9D98:
    case 1, .L_F9DAC
    look_again .L_F9D98
.L_F9DAC:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    do_move M_L_HOOK2UPPER
.L_F9DC4:
    or_else .L_F9DD8
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_F9DD8:
    or_else .L_F9DEC
      if_mode 0
      goto .L_F96CC
.L_F9DEC:
    by_stick .L_F9DFC, .L_F9F3C, .L_FA014
.L_F9DFC:
    try .L_F9E10
      held FORWARD + DOWN
      do_move M_MAWA_MK
.L_F9E10:
    try .L_F9E34
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      do_move M_MAWA_HK
.L_F9E34:
    try .L_F9F3C
      held FORWARD
      then .L_F9E50
      do_move M_MYO_PANDE_NERYOCHAGI
.L_F9E50:
      case 2, .L_F9E70
      case 6, .L_F9E70
      look_again .L_F9E50
.L_F9E70:
      try .L_F9E9C
        button_held BIT_DOWN
        wait_frame 0x1A2E, 5
        before_frame 0x1A2E, 10
        then .L_F9EA0
        do_move M_NERYO_SUIK
.L_F9E9C:
      no_move
.L_F9EA0:
      case 2, .L_F9EC0
      case 6, .L_F9EC0
      look_again .L_F9EA0
.L_F9EC0:
      wait_frame 0x1A2E, 12
      before_frame 0x1A2E, 16
      then .L_F9EE0
      do_move M_NERYO_SUIK_HIK
.L_F9EE0:
      case 2, .L_F9F00
      case 6, .L_F9F00
      look_again .L_F9EE0
.L_F9F00:
      try .L_F9F24
        held FORWARD + DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 8
        do_move M_NERYO_SUIK_HIK_MIK
.L_F9F24:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_NERYO_SUIK_HIK_HIK
.L_F9F3C:
    try .L_F9F64
      if_throw 25
      within 8
      pressed BACK
      within 16
      held 0
      pressed BACK
      do_move M_JANE_KABE_NIGE01
.L_F9F64:
    try .L_F9F78
      held BACK + DOWN
      do_move M_MAWA_LK
.L_F9F78:
    try .L_FA014
      held BACK
      then .L_F9F94
      do_move M_MESURE_REAGUE_KAKATO2, 0x2800
.L_F9F94:
      case 64, .L_F9FA8
      look_again .L_F9F94
.L_F9FA8:
      try .L_F9FDC
        history_least 0xA, 0
        history_bit 30
        wait_frame 0x1A2C, -50
        before_frame 0x1A2C, -20
        then .L_F9E50
        do_move M_MRK2_FAST
.L_F9FDC:
      try .L_FA010
        history_least 0xC, 0
        history_bit 29
        wait_frame 0x1A2C, -50
        before_frame 0x1A2C, -20
        then .L_F9E50
        do_move M_MRK2_FAST
.L_FA010:
      no_move
.L_FA014:
    try .L_FA028
      held DOWN
      do_move M_KNEELKICK
.L_FA028:
    do_move M_SOKU_K
.L_FA030:
    or_else .L_FA044
      if_status 28
      do_move M_RUN_SHOULDER
.L_FA044:
    or_else .L_FA058
      if_mode 0
      goto .L_F9298
.L_FA058:
    try .L_FA0A4
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_FA09C
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_FA09C:
      do_move M_HAZUSI_A2
.L_FA0A4:
    try .L_FA0C4
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_MOROTE
.L_FA0C4:
    try .L_FA0E0
      then .L_FA10C
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_FA0E0:
    try .L_FA204
      then .L_FA10C
      try .L_FA104
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_FA104:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_FA10C:
      case 1, .L_FA1CC
      case 2, .L_FA1E8
      case 7, .L_FA138
      look_again .L_FA10C
.L_FA138:
      try .L_FA188
        if_no_flag 1
        try .L_FA16C
          if_no_flag 6
          try .L_FA164
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_FA164:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_FA16C:
        try .L_FA180
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_FA180:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_FA188:
      try .L_FA1B0
        if_no_flag 6
        try .L_FA1A8
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_FA1A8:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_FA1B0:
      try .L_FA1C4
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_FA1C4:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_FA1CC:
      try .L_FA1E0
        held BACK
        do_after_shift M_GA_UPPER
.L_FA1E0:
      do_after_shift M_GA_STRAIGHT
.L_FA1E8:
      try .L_FA1FC
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_FA1FC:
      do_after_shift M_GA_HIZA_MID
.L_FA204:
    no_move
.L_FA208:
    try .L_FA21C
      held BACK
      do_move M_TYOHATU_E
.L_FA21C:
    no_move
.L_FA220:
    try .L_FA240
      within 24
      held DOWN
      allow UP, 255
      held UP
      do_move_keep 0, 0x2400
.L_FA240:
    try .L_FA260
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_FA260:
    try .L_FA280
      pressed BACK
      within 24
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_FA280:
    try .L_FA2A8
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_FA2A8:
    held BACK + DOWN
    if_flag 8
    within 24
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_FA2C8:
    try .L_FA2E0
      if_mode 7
      do_move_flags M_DOUBLE_FEET_SFAIL, 0x700, 0x28000000
.L_FA2E0:
    then .L_F9580
    do_move_flags M_SJU_PU_SH, 0x700, 0x30000000
.L_FA2F4:
    try .L_FA310
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_FA310:
    try .L_FA328
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_FA328:
    or_else .L_FA340
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_FA340:
    try .L_FA354
      do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_FA354:
    try .L_FA370
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_FA370:
    try .L_FA388
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_FA388:
    or_else .L_FA3A0
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_FA3A0:
    try .L_FA3B4
      do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_FA3B4:
    do_move_in_air M_SJU_PU_00, 0x700, 0x30000000

    no_move
.L_FA3C4:
    try .L_FA3DC
      button_held BIT_DOWN
      do_move_flags M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_FA3DC:
    do_move_flags M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_FA3E8:
    try .L_FA400
      if_mode 7
      do_move_flags M_DOUBLE_FEET_SFAIL, 0x700, 0x28000000
.L_FA400:
    do_move_flags M_JU_PU_SH, 0x700, 0x10000000

    no_move
.L_FA410:
    do_move_flags M_JU_KI_START, 0x700, 0x0
.L_FA41C:
    try .L_FA438
      held UP
      if_noted 23
      do_move_flags M_DOUBLE_FEET_SFAIL, 0x700, 0x2000000
.L_FA438:
    try .L_FA468
      held UP
      try .L_FA45C
        if_not_noted 22
        do_move_flags 17843, 0x700, 0x1000000
.L_FA45C:
      do_move_flags 16824, 0x700, 0x1000000
.L_FA468:
    try .L_FA5CC
      if_not_noted 11
      try .L_FA48C
        button_held BIT_FORWARD
        do_move_in_air M_SJU_PU_SH, 0x700, 0x10000000
.L_FA48C:
      do_move_in_air M_SJU_PU_SH, 0x700, 0x10000000

      no_move
.L_FA49C:
      try .L_FA5CC
        if_not_noted 11
        try .L_FA4C0
          button_held BIT_BACK
          do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_FA4C0:
        try .L_FA4D8
          button_held BIT_FORWARD
          do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_FA4D8:
        try .L_FA4F0
          button_held BIT_DOWN
          do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_FA4F0:
        try .L_FA504
          do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_FA504:
        try .L_FA51C
          button_held BIT_DOWN
          do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_FA51C:
        try .L_FA530
          do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_FA530:
        no_move
.L_FA534:
        try .L_FA5CC
          if_not_noted 11
          try .L_FA5A8
            if_no_flag 30
            try .L_FA580
              if_no_mode 0
              within 24
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              allow BACK + DOWN, 255
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              do_move M_HAZUSI_AIR, 0x700
.L_FA580:
            within 24
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            allow BACK + DOWN, 255
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            do_move M_DMY_HAZUSI_AIR, 0x700
.L_FA5A8:
          try .L_FA5C0
            if_throw 16
            held BACK
            do_move 16956, 0x2200
.L_FA5C0:
          do_move_flags M_SJU_PU_DH, 0x700, 0x0
.L_FA5CC:
    no_move
.L_FA5D0:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_FA5E0:
    try .L_FA604
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_FA604:
    try .L_FA628
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_FA628:
    try .L_FA63C
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_FA63C:
    try .L_FA650
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_FA650:
    try .L_FA664
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_FA664:
    try .L_FA678
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_FA678:
    try .L_FA68C
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_FA68C:
    try .L_FA6A0
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_FA6A0:
    try .L_FA6B4
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_FA6B4:
    try .L_FA6C8
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_FA6C8:
    do_move_side 0, 0x1D80
.L_FA6D0:
    try .L_FA6E4
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_FA6E4:
    try .L_FA6F8
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_FA6F8:
    try .L_FA70C
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_FA70C:
    try .L_FA720
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_FA720:
    do_move_side 0, 0x1D40
.L_FA728:
    try .L_FA73C
      if_answer 6
      goto .L_FA74C
.L_FA73C:
    no_move
.L_FA740:
    try .L_FA898
      if_answer 5
.L_FA74C:
      if_no_answer 0
      try .L_FA76C
        held 0
        keep_answer
        if_answer 4
        if_answer 30
        do_answer
.L_FA76C:
      or_else .L_FA894
        if_no_answer 0
        try .L_FA79C
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_FA79C:
        try .L_FA7C4
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_FA7C4:
        try .L_FA7E0
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_FA7E0:
        try .L_FA804
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_FA804:
        try .L_FA82C
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_FA82C:
        try .L_FA848
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_FA848:
        try .L_FA864
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_FA864:
        try .L_FA880
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_FA880:
        try .L_FA894
          held_now 0
          if_answer 30
          do_answer
.L_FA894:
      no_move
.L_FA898:
    no_move

# PICKY
entry   picky_command_script
    case 1, .L_FAAA4
    case 2, .L_FB0CC
    case 3, .L_FB698
    case 5, .L_FB3E4
    case 6, .L_FB8D8
    case 7, .L_FBC40
    case 0, .L_FBE24
    case 8, .L_FBE0C
    case 0x20001, .L_FBEAC
    case 0x20002, .L_FBED8
    case 0x40001, .L_FBF0C
    case 0x40002, .L_FBF10
    case 0x10001, .L_FBF34
    case 0x10002, .L_FBF5C
    case 0x30001, .L_FBF68
    case 0x30002, .L_FBFEC
    case 0x20005, .L_FBEAC
    case 0x20006, .L_FBED8
    case 0x40005, .L_FBF0C
    case 0x40006, .L_FBF10
    case 0x10005, .L_FBF34
    case 0x10006, .L_FBF5C
    case 0x30005, .L_FBF68
    case 0x30006, .L_FBFEC
    case 0x20003, .L_FBEAC
    case 0x40003, .L_FBF0C
    case 0x10003, .L_FBF34
    case 0x30003, .L_FBF68
    case 0x20007, .L_FBF00
    case 0x40007, .L_FBF0C
    case 0x10007, .L_FBF00
    case 0x30007, .L_FC084
    case 0x50005, .L_FC290
    case 0x50007, .L_FC2A8
    case 0x90007, .L_FC148
    case 0xa0000, .L_FC238
    case 0x60001, .L_FAAA4
    case 0x60002, .L_FB0CC
    case 0x60003, .L_FB698
    case 0x60005, .L_FB3E4
    case 0x60006, .L_FB8D8
    case 0x60007, .L_FBC40
    case 0x30000, .L_FC138
    no_move
.L_FAAA4:
    or_else .L_FAAB8
      if_status 28
      do_move M_PKY_RUN_BOAD
.L_FAAB8:
    or_else .L_FAB30
      if_mode 0
.L_FAAC4:
      try .L_FAAE0
        held DOWN
        then .L_FADF8
        do_move M_SY_RPU
.L_FAAE0:
      then .L_FAAF0
      do_move M_RPU_00
.L_FAAF0:
      case 1, .L_FAB04
      look_again .L_FAAF0
.L_FAB04:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_FAE54
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_01
.L_FAB30:
    by_stick .L_FAB40, .L_FACAC, .L_FADC0
.L_FAB40:
    try .L_FAB6C
      within 31
      pressed FORWARD
      held 0
      held FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_move M_PKY_BOAD_HADOU2
.L_FAB6C:
    try .L_FAB90
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_move M_PKY_BOAD_HADOU
.L_FAB90:
    try .L_FABB0
      within 16
      held FORWARD + DOWN
      allow BACK + UP, 255
      held BACK + UP
      do_move M_PKY_BOAD_ATK1
.L_FABB0:
    try .L_FAC40
      allow FORWARD + DOWN, 2
      within 31
      held FORWARD + DOWN
      held DOWN
      allow FORWARD + BACK + DOWN, 4
      held FORWARD
      held 0
      then .L_FABE4
      do_move M_YOKE_UPPER00
.L_FABE4:
      case 2, .L_FAC28
      case 6, .L_FAC04
      look_again .L_FABE4
.L_FAC04:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      follow 3, 10, .L_FBB78
      do_move M_YOKE_UPPER_DSKI
.L_FAC28:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_YOKE_UPPER_SKI
.L_FAC40:
    try .L_FACA4
      held FORWARD + DOWN
      then .L_FAC5C
      do_move M_TA_PKY_UPPER
.L_FAC5C:
      case 2, .L_FAC70
      look_again .L_FAC5C
.L_FAC70:
      try .L_FAC8C
        held FORWARD
        wait_frame 0x1A2E
        do_move M_TA_PKY_UPPER_MDKI
.L_FAC8C:
      try .L_FACA4
        wait_frame 0x1A2E
        do_move M_TA_PKY_UPPER_HIKI
.L_FACA4:
    goto .L_FADC0
.L_FACAC:
    try .L_FADC0
      button_free BIT_DOWN
      held BACK
      then .L_FACD8
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_UPPER
.L_FACD8:
      case 1, .L_FAD04
      case 2, .L_FAD3C
      case 7, .L_FAD74
      look_again .L_FACD8
.L_FAD04:
      try .L_FAD38
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_FACD8
        count_hit 0x6076
        do_move M_TA_GU_UPPER
.L_FAD38:
      no_move
.L_FAD3C:
      try .L_FAD70
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_FACD8
        count_hit 0x6076
        do_move M_TA_GU_HIZA
.L_FAD70:
      no_move
.L_FAD74:
      try .L_FADBC
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_FBD24
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_FADBC:
      no_move
.L_FADC0:
    try .L_FADDC
      if_mode 7
      within 8
      pressed DOWN
      do_move M_DAT_PKY_BOAD
.L_FADDC:
    try .L_FAE24
      button_held BIT_DOWN
      then .L_FADF8
      do_move M_SY_PU_SYO_L_2
.L_FADF8:
      case 2, .L_FAE0C
      look_again .L_FADF8
.L_FAE0C:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_SY_BRANKA_KICK
.L_FAE24:
    try .L_FAE38
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_FAE38:
    then .L_FAE54
    follow_throw 0x1, 0x2C
    do_move M_TA_PKY_PU00
.L_FAE54:
    case 1, .L_FAF0C
    case 2, .L_FAE74
    look_again .L_FAE54
.L_FAE74:
    try .L_FAE94
      within 16
      held DOWN
      wait_frame 0x1A2E
      do_move M_SY_BRANKA_KICK
.L_FAE94:
    wait_frame 0x1A2E
    then .L_FAEAC
    do_move M_TA_ROLL_NERI
.L_FAEAC:
    is 2
    or_else .L_FAEF4
      if_mode 0
      try .L_FAEDC
        button_held BIT_DOWN
        wait_frame 0x1A2E
        do_move M_SY_RKI_00
.L_FAEDC:
      wait_frame 0x1A2E, 4
      before_frame 0x1A2E, 16
      do_move M_RKI_00_L
.L_FAEF4:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    do_move M_TA_ROLL_NERI_X2
.L_FAF0C:
    wait_frame 0x1A2E
    then .L_FAF24
    do_move M_TA_PKY_PU01
.L_FAF24:
    case 1, .L_FB088
    case 2, .L_FAF44
    look_again .L_FAF24
.L_FAF44:
    try .L_FAFA0
      within 6
      pressed FORWARD
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_FAF74
      do_move M_TA_PKY_PPK
.L_FAF74:
      case 2, .L_FAF88
      look_again .L_FAF74
.L_FAF88:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 12
      do_move M_TA_PKY_PPKK
.L_FAFA0:
    try .L_FB038
      within 6
      pressed DOWN
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      follow 3, 10, .L_FAFF0
      then .L_FAFDC
      do_move M_PKY_PP_TOE
.L_FAFDC:
      case 128, .L_FB02C
      look_again .L_FAFDC
.L_FAFF0:
      case 2, .L_FB010
      case 6, .L_FB370
      look_again .L_FAFF0
.L_FB010:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      forget_follow
      do_move M_PKY_PP_TOE_HIKI
.L_FB02C:
      forget_follow
      do_move_forget M_CAN_PP_TOE, 0x1A00
.L_FB038:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 10
    then .L_FAEAC
    do_move M_TA_ROLL_NERI

    try .L_FB084
      if_throw 24
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_throw M_PG_NG_MIS_00, 0x2F01, M_KABENAGEN_N, 0xC00, 0x8
.L_FB084:
    no_move
.L_FB088:
    try .L_FB0B4
      button_held BIT_FORWARD
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      then .L_FAC5C
      do_move M_TA_PKY_PU02
.L_FB0B4:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 10
    do_move M_TA_PKY_PU_BOAD
.L_FB0CC:
    or_else .L_FB17C
      if_mode 7
      try .L_FB17C
        within 6
        button_held BIT_DOWN
        held 0
        then .L_FB0FC
        do_move M_DAT_PKY_FUMI00, 0x1F00
.L_FB0FC:
        case 2, .L_FB110
        look_again .L_FB0FC
.L_FB110:
        try .L_FB13C
          if_mode 7
          wait_frame 0x1A2E
          before_frame 0x1A2E
          then .L_FB140
          do_move M_DAT_PKY_FUMI01, 0x1F00
.L_FB13C:
        no_move
.L_FB140:
        case 2, .L_FB154
        look_again .L_FB140
.L_FB154:
        try .L_FB178
          if_mode 7
          wait_frame 0x1A2E
          before_frame 0x1A2E
          do_move M_DAT_PKY_FUMI02, 0x1F00
.L_FB178:
        no_move
.L_FB17C:
    or_else .L_FB1AC
      if_status 28
      try .L_FB1A4
        button_held BIT_DOWN
        then .L_FB910
        do_move M_SLIDING_00
.L_FB1A4:
      do_move M_TA_KI_HIZA_RUN
.L_FB1AC:
    or_else .L_FB1DC
      if_mode 0
.L_FB1B8:
      try .L_FB1CC
        button_held BIT_DOWN
        do_move M_SY_RKI_00
.L_FB1CC:
      try .L_FB1DC
        do_move M_RKI_00
.L_FB1DC:
    by_stick .L_FB1EC, .L_FB24C, .L_FB2E8
.L_FB1EC:
    from_frame 1
    try .L_FB210
      within 32
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      do_move M_TA_SKI_HI2_DK
.L_FB210:
    try .L_FB22C
      held FORWARD
      then .L_FB3C0
      do_move M_TA_PKY_KICK_LL
.L_FB22C:
    from_frame 0
    try .L_FB244
      held FORWARD + DOWN
      do_move M_TA_SKI_MID_DK
.L_FB244:
    goto .L_FB2E8
.L_FB24C:
    try .L_FB2BC
      held BACK + DOWN
      then .L_FB274
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAS_LOW_SPKI
.L_FB274:
      case 2, .L_FB288
      look_again .L_FB274
.L_FB288:
      try .L_FB2B8
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_FB274
        count_hit 0x6076
        do_move M_GAS_LOW_SPKI
.L_FB2B8:
      no_move
.L_FB2BC:
    try .L_FB2E8
      button_free BIT_DOWN
      held BACK
      then .L_FACD8
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_HIZA
.L_FB2E8:
    try .L_FB30C
      within 32
      held DOWN
      allow UP, 255
      held UP
      held 0
      do_move M_KICK_NERI
.L_FB30C:
    try .L_FB39C
      within 6
      pressed DOWN
      follow 3, 10, .L_FB338
      then .L_FB38C
      do_move M_KICK_TOE_00
.L_FB338:
      case 2, .L_FB354
      case 6, .L_FB370
      no_move
.L_FB354:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      forget_follow
      do_move M_TOE_KI_KI
.L_FB370:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      forget_follow
      do_move M_KICK_CHAGI
.L_FB38C:
      is 128
      do_move_forget M_CAN_TOE_KICK, 0x1A00
.L_FB39C:
    try .L_FB3B0
      button_held BIT_DOWN
      do_move M_SY_BRANKA_KICK_L
.L_FB3B0:
    then .L_FB3C0
    do_move M_TA_PKY_KICK_L
.L_FB3C0:
    case 2, .L_FB3D4
    look_again .L_FB3C0
.L_FB3D4:
    wait_frame 0x1A2E
    do_move M_TA_SKI_HI_DK
.L_FB3E4:
    or_else .L_FB46C
      if_throw 22
      try .L_FB418
        held UP
        then .L_FB40C
        do_move M_DMY_P_RIDE_N, 0xC00
.L_FB40C:
        is 128
        do_action_45
.L_FB418:
      try .L_FB434
        held DOWN
        then .L_FB40C
        do_move M_DMY_KUGURI_N, 0xC00
.L_FB434:
      try .L_FB450
        held FORWARD
        then .L_FB40C
        do_move M_DMY_SUR_NG_N, 0xC00
.L_FB450:
      try .L_FB46C
        held BACK
        then .L_FB40C
        do_move M_DMY_SAKA_HIZA_N, 0xC00
.L_FB46C:
    or_else .L_FB480
      if_status 28
      do_move M_PKY_RUN_BOAD
.L_FB480:
    try .L_FB494
      if_throw 6
      do_move M_HASE_N, 0xC80
.L_FB494:
    try .L_FB4A8
      if_throw 7
      do_move M_HASE_SYA_N, 0xC80
.L_FB4A8:
    try .L_FB4F8
      try .L_FB4D8
        if_throw 2
        try .L_FB4D0
          if_flag 1
          do_move M_SARHA_RYK_NA, 0xC08
.L_FB4D0:
        do_move M_DMY_SARHA_RYK_NA, 0xC08
.L_FB4D8:
      if_throw 4
      try .L_FB4F0
        if_flag 1
        do_move M_SARHA_LYK_NA, 0xC04
.L_FB4F0:
      do_move M_DMY_SARHA_LYK_NA, 0xC04
.L_FB4F8:
    or_else .L_FB50C
      if_mode 0
      goto .L_FAAC4
.L_FB50C:
    try .L_FB544
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, M_DEF_SY_NAGE_N, 0xC00, 0x40000000
.L_FB544:
    try .L_FB5B4
      within 6
      pressed DOWN
      then .L_FB56C
      do_throw M_PG_NG_MIS_00, 0x2F00, M_KUGURI_N, 0xC00, 0x80000000
.L_FB56C:
      case 2, .L_FB580
      look_again .L_FB56C
.L_FB580:
      try .L_FB5B0
        load_w 0x2330
        is 1
        held FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_KUGURI_KI_N, 0xC00
.L_FB5B0:
      no_move
.L_FB5B4:
    try .L_FB5E0
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_SUR_NG_N, 0xC00, 0x80000000
.L_FB5E0:
    try .L_FB60C
      within 20
      pressed BACK
      allow FORWARD, 255
      held FORWARD
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_SAKA_HIZA_N, 0xC00, 0x80000000
.L_FB60C:
    try .L_FB63C
      within 31
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_P_RIDE_N, 0xC00, 0x80000000
.L_FB63C:
    try .L_FB650
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_FB650:
    try .L_FB66C
      if_throw 25
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BUTUKE_N, 0xC00, 0x8
.L_FB66C:
    try .L_FB688
      if_throw 24
      do_throw M_PG_NG_MIS_00, 0x2F00, M_FWALL_DDT_N, 0x1E01, 0x8
.L_FB688:
    do_throw M_PG_NG_MIS_00, 0x2F00, M_TENAG_N, 0xC00, 0x80000000
.L_FB698:
    or_else .L_FB6AC
      if_status 28
      do_move M_PKY_RUN_BOAD
.L_FB6AC:
    or_else .L_FB6C0
      if_mode 0
      goto .L_FAAC4
.L_FB6C0:
    by_stick .L_FB6D0, .L_FB6D0, .L_FB6D0
.L_FB6D0:
    then .L_FB6E0
    do_move M_PKY_MPU
.L_FB6E0:
    case 1, .L_FB700
    case 3, .L_FB700
    look_again .L_FB6E0
.L_FB700:
    try .L_FB724
      held FORWARD + DOWN
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      do_move M_PKY_MPU_UPPER
.L_FB724:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 10
    then .L_FB744
    do_move M_PKY_MPU_X2
.L_FB744:
    case 1, .L_FB7C4
    case 2, .L_FB77C
    case 3, .L_FB7C4
    case 7, .L_FB7A4
    look_again .L_FB744
.L_FB77C:
    try .L_FB7A0
      held DOWN
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      do_move M_PKY_YMPU_LSKI
.L_FB7A0:
    no_move
.L_FB7A4:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 10
    then .L_FB7E4
    do_move M_PKY_YOKE_MPU_X3
.L_FB7C4:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 10
    then .L_FB7E4
    do_move M_PKY_MPU_X3
.L_FB7E4:
    case 1, .L_FB804
    case 3, .L_FB804
    look_again .L_FB7E4
.L_FB804:
    try .L_FB828
      held FORWARD + DOWN
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      do_move M_PKY_MPU_UPPER
.L_FB828:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 10
    then .L_FB848
    do_move M_PKY_MPU_X2
.L_FB848:
    case 1, .L_FB8C0
    case 2, .L_FB880
    case 3, .L_FB8C0
    case 7, .L_FB8A8
    look_again .L_FB848
.L_FB880:
    try .L_FB8A4
      held DOWN
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      do_move M_PKY_YMPU_LSKI
.L_FB8A4:
    no_move
.L_FB8A8:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 10
    do_move M_PKY_YOKE_MPU_X3
.L_FB8C0:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 10
    do_move M_PKY_MPU_X3
.L_FB8D8:
    or_else .L_FB968
      if_status 28
      try .L_FB900
        button_held BIT_DOWN
        then .L_FB910
        do_move M_SLIDING_00
.L_FB900:
      then .L_FB910
      do_move M_KI_ROLLRUN_PKY
.L_FB910:
      case 2, .L_FB924
      look_again .L_FB910
.L_FB924:
      or_else .L_FB964
        if_mode 0
        try .L_FB94C
          button_held BIT_DOWN
          wait_frame 0x1A2E
          do_move M_SY_RKI_00
.L_FB94C:
        wait_frame 0x1A2E, 5
        before_frame 0x1A2E, 16
        do_move M_RKI_00_L
.L_FB964:
      no_move
.L_FB968:
    or_else .L_FB97C
      if_mode 0
      goto .L_FB1B8
.L_FB97C:
    by_stick .L_FB98C, .L_FBAB4, .L_FBBEC
.L_FB98C:
    try .L_FB9B8
      within 40
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      held 0
      do_move M_TA_BRK_KICK
.L_FB9B8:
    try .L_FB9E4
      within 31
      held FORWARD
      allow BACK, 255
      held BACK
      if_throw 24
      do_throw M_PG_NG_MIS_00, 0x2F00, M_HIZAW_N, 0x1E01, 0x8
.L_FB9E4:
    try .L_FBA94
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      then .L_FBA10
      do_move M_TA_FN_KICK_FAST
.L_FBA10:
      case 6, .L_FBA58
      case 7, .L_FBA30
      look_again .L_FBA10
.L_FBA30:
      try .L_FBA54
        button_held BIT_BACK
        wait_frame 0x1A2E
        before_frame 0x1A2E, 8
        do_move M_TA_FNK_KOUTEN
.L_FBA54:
      no_move
.L_FBA58:
      try .L_FBA7C
        button_held BIT_DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 15
        do_move M_TA_FNK_LSKI
.L_FBA7C:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 15
      do_move M_TA_FNK_BRKICK
.L_FBA94:
    try .L_FBAB4
      within 16
      held FORWARD
      allow FORWARD + DOWN, 6
      held DOWN
      do_move M_ST_HIZA_KI_B
.L_FBAB4:
    try .L_FBB58
      if_throw 25
      within 8
      pressed BACK
      within 16
      held 0
      pressed BACK
      then .L_FBAE4
      do_move M_PICKY_KABE_NIGE01
.L_FBAE4:
      case 1, .L_FBB04
      case 7, .L_FBB40
      look_again .L_FBAE4
.L_FBB04:
      try .L_FBB28
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_PICKY_KABE_NIGE03_EP
.L_FBB28:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_PICKY_KABE_NIGE02
.L_FBB40:
      wait_frame 0x1A2C
      before_frame 0x1A2C
      do_move M_PICKY_KABE_NIGE_F
.L_FBB58:
    try .L_FBBD4
      held BACK + DOWN
      follow 3, 10, .L_FBB78
      do_move M_TS_WASI_SKI
.L_FBB78:
      is 7
      try .L_FBBA8
        button_held BIT_BACK
        wait_frame 0x1A2E
        before_frame 0x1A2E
        forget_follow
        do_move M_WASI_SKI_KOUTEN
.L_FBBA8:
      try .L_FBBD0
        button_held BIT_FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E, 6
        forget_follow
        do_move M_DASI_SKI_DKICK
.L_FBBD0:
      no_move
.L_FBBD4:
    try .L_FBBEC
      if_throw 25
      held BACK
      do_move M_FLYX_N
.L_FBBEC:
    try .L_FBC30
      button_held BIT_DOWN
      then .L_FBC08
      do_move M_SFV_SY_LSPIKI
.L_FBC08:
      is 6
      within 16
      held FORWARD
      allow FORWARD + DOWN, 6
      held DOWN
      wait_frame 0x1A2E
      do_move M_LSPKI_HIKNEE
.L_FBC30:
    try .L_FBC40
      do_move M_TA_KI_HIZA_L
.L_FBC40:
    or_else .L_FBC5C
      if_status 28
      then .L_FB910
      do_move M_KI_ROLLRUN_PKY
.L_FBC5C:
    or_else .L_FBC70
      if_mode 0
      goto .L_FAAC4
.L_FBC70:
    try .L_FBCBC
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_FBCB4
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_FBCB4:
      do_move M_HAZUSI_A2
.L_FBCBC:
    try .L_FBCDC
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_SKO_BOAD_ATK
.L_FBCDC:
    try .L_FBCF8
      then .L_FBD24
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_FBCF8:
    try .L_FBE08
      then .L_FBD24
      try .L_FBD1C
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_FBD1C:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_FBD24:
      case 1, .L_FBDE4
      case 2, .L_FBDEC
      case 7, .L_FBD50
      look_again .L_FBD24
.L_FBD50:
      try .L_FBDA0
        if_no_flag 1
        try .L_FBD84
          if_no_flag 6
          try .L_FBD7C
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_FBD7C:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_FBD84:
        try .L_FBD98
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_FBD98:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_FBDA0:
      try .L_FBDC8
        if_no_flag 6
        try .L_FBDC0
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_FBDC0:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_FBDC8:
      try .L_FBDDC
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_FBDDC:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_FBDE4:
      do_after_shift M_GA_UPPER
.L_FBDEC:
      try .L_FBE00
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_FBE00:
      do_after_shift M_GA_HIZA_MID
.L_FBE08:
    no_move
.L_FBE0C:
    try .L_FBE20
      held BACK
      do_move M_TYOHATU_H
.L_FBE20:
    no_move
.L_FBE24:
    try .L_FBE44
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_FBE44:
    try .L_FBE64
      pressed BACK
      within 12
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_FBE64:
    try .L_FBE8C
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_FBE8C:
    held BACK + DOWN
    if_flag 8
    within 12
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_FBEAC:
    try .L_FBEC4
      if_mode 7
      do_move_flags M_DAT_MUNE_MISS, 0x700, 0x28000000
.L_FBEC4:
    then .L_FAE54
    do_move_flags M_SJU_PKY_BOAD, 0x700, 0x30000000
.L_FBED8:
    or_else .L_FBEF0
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_FBEF0:
    then .L_FAEAC
    do_move M_TA_ROLL_NERI_S
.L_FBF00:
    do_move_flags M_BARU_JUMP, 0x700, 0x800000
.L_FBF0C:
    no_move
.L_FBF10:
    try .L_FBF28
      button_held BIT_DOWN
      do_move_in_air M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_FBF28:
    do_move_in_air M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_FBF34:
    try .L_FBF4C
      if_mode 7
      do_move_flags M_DAT_MUNE_MISS, 0x700, 0x28000000
.L_FBF4C:
    do_move_flags M_JU_PKY_BOAD, 0x700, 0x10000000

    no_move
.L_FBF5C:
    do_move_flags M_JU_KI_START, 0x700, 0x0
.L_FBF68:
    try .L_FBF9C
      held UP
      try .L_FBF8C
        if_noted 23
        do_move_flags M_KABE_KARA_ATK, 0x700, 0x2000000
.L_FBF8C:
      if_action_arg 8
      do_move_flags M_KABE_KARA_ATK, 0x700, 0x400000
.L_FBF9C:
    try .L_FBFD0
      held UP
      if_no_action_arg 8
      try .L_FBFC4
        if_not_noted 22
        do_move_flags 17843, 0x700, 0x1000000
.L_FBFC4:
      do_move_flags 16824, 0x700, 0x1000000
.L_FBFD0:
    try .L_FC134
      if_not_noted 11
      do_move_in_air M_SJU_PKY_BOAD, 0x700, 0x10000000

      no_move
.L_FBFEC:
      try .L_FC134
        if_not_noted 11
        try .L_FC010
          button_held BIT_BACK
          do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_FC010:
        try .L_FC028
          button_held BIT_FORWARD
          do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_FC028:
        try .L_FC040
          button_held BIT_DOWN
          do_move_in_air M_JU_HIZAOTOSHI, 0x700, 0x0
.L_FC040:
        try .L_FC054
          do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_FC054:
        try .L_FC06C
          button_held BIT_DOWN
          do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_FC06C:
        try .L_FC080
          do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_FC080:
        no_move
.L_FC084:
        try .L_FC134
          if_not_noted 11
          try .L_FC0F8
            if_no_flag 30
            try .L_FC0D0
              if_no_mode 0
              within 24
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              allow BACK + DOWN, 255
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              do_move M_HAZUSI_AIR, 0x700
.L_FC0D0:
            within 24
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            allow BACK + DOWN, 255
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            do_move M_DMY_HAZUSI_AIR, 0x700
.L_FC0F8:
          try .L_FC110
            if_throw 16
            held BACK
            do_move 16523, 0x2200
.L_FC110:
          try .L_FC128
            within 8
            pressed DOWN
            do_move 16391, 0x2100
.L_FC128:
          do_move_in_air M_SJU_PKY_BOAD, 0x700, 0x0
.L_FC134:
    no_move
.L_FC138:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_FC148:
    try .L_FC16C
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_FC16C:
    try .L_FC190
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_FC190:
    try .L_FC1A4
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_FC1A4:
    try .L_FC1B8
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_FC1B8:
    try .L_FC1CC
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_FC1CC:
    try .L_FC1E0
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_FC1E0:
    try .L_FC1F4
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_FC1F4:
    try .L_FC208
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_FC208:
    try .L_FC21C
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_FC21C:
    try .L_FC230
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_FC230:
    do_move_side 0, 0x1D80
.L_FC238:
    try .L_FC24C
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_FC24C:
    try .L_FC260
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_FC260:
    try .L_FC274
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_FC274:
    try .L_FC288
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_FC288:
    do_move_side 0, 0x1D40
.L_FC290:
    try .L_FC2A4
      if_answer 6
      goto .L_FC2B4
.L_FC2A4:
    no_move
.L_FC2A8:
    try .L_FC3E0
      if_answer 5
.L_FC2B4:
      or_else .L_FC3DC
        if_no_answer 0
        try .L_FC2E4
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_FC2E4:
        try .L_FC30C
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_FC30C:
        try .L_FC328
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_FC328:
        try .L_FC34C
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_FC34C:
        try .L_FC374
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_FC374:
        try .L_FC390
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_FC390:
        try .L_FC3AC
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_FC3AC:
        try .L_FC3C8
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_FC3C8:
        try .L_FC3DC
          held_now 0
          if_answer 30
          do_answer
.L_FC3DC:
      no_move
.L_FC3E0:
    no_move

# RAXEL
entry   raxel_command_script
    case 1, .L_FC5EC
    case 2, .L_FCAF4
    case 3, .L_FD1BC
    case 5, .L_FCDE8
    case 6, .L_FD438
    case 7, .L_FD648
    case 0, .L_FD84C
    case 8, .L_FD820
    case 0x20001, .L_FD8D4
    case 0x20002, .L_FD920
    case 0x40001, .L_FD9B0
    case 0x40002, .L_FD9B4
    case 0x10001, .L_FD9D8
    case 0x10002, .L_FDA80
    case 0x30001, .L_FDA8C
    case 0x30002, .L_FDB10
    case 0x20005, .L_FD8D4
    case 0x20006, .L_FD920
    case 0x40005, .L_FD9B0
    case 0x40006, .L_FD9B4
    case 0x10005, .L_FD9D8
    case 0x10006, .L_FDA80
    case 0x30005, .L_FDA8C
    case 0x30006, .L_FDB10
    case 0x20003, .L_FD8D4
    case 0x40003, .L_FD9B0
    case 0x10003, .L_FD9D8
    case 0x30003, .L_FDA8C
    case 0x20007, .L_FD9A4
    case 0x40007, .L_FD9B0
    case 0x10007, .L_FD9A4
    case 0x30007, .L_FDA08
    case 0x50005, .L_FDD00
    case 0x50007, .L_FDD18
    case 0x90007, .L_FDBB8
    case 0xa0000, .L_FDCA8
    case 0x60001, .L_FC5EC
    case 0x60002, .L_FCAF4
    case 0x60003, .L_FD1BC
    case 0x60005, .L_FCDE8
    case 0x60006, .L_FD438
    case 0x60007, .L_FD648
    case 0x30000, .L_FDBA8
    no_move
.L_FC5EC:
    or_else .L_FC600
      if_status 28
      do_move M_TA_PU_BODY
.L_FC600:
    or_else .L_FC66C
      if_mode 0
.L_FC60C:
      try .L_FC620
        held DOWN
        do_move M_SY_RPU
.L_FC620:
      then .L_FC630
      do_move M_RPU_00
.L_FC630:
      case 1, .L_FC640
      no_move
.L_FC640:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_FCA08
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_01
.L_FC66C:
    by_stick .L_FC67C, .L_FC7EC, .L_FC900
.L_FC67C:
    try .L_FC6F0
      allow FORWARD + DOWN, 2
      within 24
      held FORWARD + DOWN
      held DOWN
      allow FORWARD + BACK + DOWN, 4
      held FORWARD
      held 0
      then .L_FC6B0
      do_move M_SFV_ROT_UPPER
.L_FC6B0:
      case 1, .L_FC6C4
      look_again .L_FC6B0
.L_FC6C4:
      try .L_FC6EC
        within 16
        pressed FORWARD
        held 0
        pressed FORWARD
        wait_frame 0x1A2E, 13
        do_move M_TA_GMOUKO
.L_FC6EC:
      no_move
.L_FC6F0:
    try .L_FC738
      within 8
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      then .L_FC718
      do_move M_TA_UPPER
.L_FC718:
      case 1, .L_FC728
      no_move
.L_FC728:
      wait_frame 0x1A2E
      do_move M_TA_L_UPPER
.L_FC738:
    try .L_FC7E4
      within 6
      pressed FORWARD
      then .L_FC758
      do_move M_TA_HIJI_L2
.L_FC758:
      case 1, .L_FC778
      case 2, .L_FC7C4
      look_again .L_FC758
.L_FC778:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 15
      then .L_FC798
      do_move M_TA_HIJI_PU
.L_FC798:
      case 1, .L_FC7AC
      look_again .L_FC798
.L_FC7AC:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 15
      do_move M_HIJI_PU02
.L_FC7C4:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      then .L_FCBD8
      do_move M_DMY_TA_KI_MID_B
.L_FC7E4:
    goto .L_FC900
.L_FC7EC:
    try .L_FC900
      button_free BIT_DOWN
      held BACK
      then .L_FC818
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_UPPER
.L_FC818:
      case 1, .L_FC844
      case 2, .L_FC87C
      case 7, .L_FC8B4
      look_again .L_FC818
.L_FC844:
      try .L_FC878
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_FC818
        count_hit 0x6076
        do_move M_TA_GU_UPPER
.L_FC878:
      no_move
.L_FC87C:
      try .L_FC8B0
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_FC818
        count_hit 0x6076
        do_move M_TA_GU_SKICK
.L_FC8B0:
      no_move
.L_FC8B4:
      try .L_FC8FC
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_FD724
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_FC8FC:
      no_move
.L_FC900:
    try .L_FC928
      if_mode 7
      within 16
      pressed DOWN
      held 0
      held DOWN
      held 0
      do_move M_DAT_GUITAR00
.L_FC928:
    try .L_FC944
      if_mode 7
      within 8
      pressed DOWN
      do_move M_DAT_GUITAR
.L_FC944:
    try .L_FC958
      button_held BIT_DOWN
      do_move M_SY_PU_SYO_L_2
.L_FC958:
    try .L_FC96C
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_FC96C:
    try .L_FC998
      nearer_than 1.3
      then .L_FCA08
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_00
.L_FC998:
    try .L_FC9C0
      held FORWARD
      then .L_FCA08
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_02
.L_FC9C0:
    try .L_FC9EC
      farther_than 2.0
      then .L_FCA08
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_02
.L_FC9EC:
    then .L_FCA08
    follow_throw 0x1, 0x2C
    do_move M_TA_PUNCH_01
.L_FCA08:
    case 1, .L_FCA54
    case 2, .L_FCA24
    no_move
.L_FCA24:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    then .L_FCA44
    do_move M_TA_PUKI_01
.L_FCA44:
    is 128
    do_move_forget M_CAN_PK, 0x1A00
.L_FCA54:
    wait_frame 0x1A2E
    then .L_FCA6C
    do_move M_TA_BACK_NACKLE
.L_FCA6C:
    case 1, .L_FCAB8
    case 2, .L_FCAC8
    no_move

    try .L_FCAB4
      if_throw 24
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_throw M_PG_NG_MIS_00, 0x2F01, M_KOSURI_2_N, 0xC00, 0x8
.L_FCAB4:
    no_move
.L_FCAB8:
    wait_frame 0x1A2E
    do_move M_TA_PKY_PU01
.L_FCAC8:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_FC818
    load 0
    store_b 0x6076
    store_h 0x6074
    do_move M_TA_GU_SKICK
.L_FCAF4:
    or_else .L_FCB1C
      if_mode 7
      try .L_FCB1C
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_DAT_KAKATO_JAP, 0x1F00
.L_FCB1C:
    or_else .L_FCB44
      if_status 28
      try .L_FCB3C
        button_held BIT_DOWN
        do_move M_SLIDING_00
.L_FCB3C:
      do_move M_TA_KI_HIZA_RUN
.L_FCB44:
    or_else .L_FCB74
      if_mode 0
.L_FCB50:
      try .L_FCB64
        button_held BIT_DOWN
        do_move M_SY_RKI_00
.L_FCB64:
      try .L_FCB74
        do_move M_RKI_00
.L_FCB74:
    by_stick .L_FCB84, .L_FCC74, .L_FCD10
.L_FCB84:
    from_frame 1
    try .L_FCBB8
      within 6
      pressed FORWARD
      then .L_FCBA8
      do_move M_MAE_KERI1
.L_FCBA8:
      is 128
      do_move_forget M_CAN_TOE_KICK, 0x1A00
.L_FCBB8:
    from_frame 0
    try .L_FCC6C
      held FORWARD + DOWN
      then .L_FCBD8
      do_move M_DMY_TA_KI_MID_B
.L_FCBD8:
      case 1, .L_FCBEC
      look_again .L_FCBD8
.L_FCBEC:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_FCC0C
      do_move M_MDKI_PU
.L_FCC0C:
      case 6, .L_FCC20
      look_again .L_FCC0C
.L_FCC20:
      try .L_FCC44
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_SY_SKI_URA_L
.L_FCC44:
      try .L_FCC68
        held FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TA_SKI_URA_L
.L_FCC68:
      no_move
.L_FCC6C:
    goto .L_FCD10
.L_FCC74:
    try .L_FCCE4
      held BACK + DOWN
      then .L_FCC9C
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAS_LOW_SPKI
.L_FCC9C:
      case 2, .L_FCCB0
      look_again .L_FCC9C
.L_FCCB0:
      try .L_FCCE0
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_FCC9C
        count_hit 0x6076
        do_move M_GAS_LOW_SPKI
.L_FCCE0:
      no_move
.L_FCCE4:
    try .L_FCD10
      button_free BIT_DOWN
      held BACK
      then .L_FC818
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_SKICK
.L_FCD10:
    try .L_FCD24
      button_held BIT_DOWN
      do_move M_SY_KI_LOW
.L_FCD24:
    try .L_FCD38
      if_flag 8
      do_move M_ST_KI_HI
.L_FCD38:
    try .L_FCD54
      held FORWARD
      then .L_FCD64
      do_move M_TA_KI_SYO_LL
.L_FCD54:
    then .L_FCD64
    do_move M_TA_KI_SYO_L
.L_FCD64:
    case 2, .L_FCD84
    case 128, .L_FCDE0
    look_again .L_FCD64
.L_FCD84:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 12
    then .L_FCDA4
    do_move M_DMY_HI_MD_KI_B
.L_FCDA4:
    is 2
    try .L_FCDCC
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TA_RAX_3KI
.L_FCDCC:
    wait_frame 0x1A2E
    do_move M_TA_UP_KICK

    no_move
.L_FCDE0:
    do_move_forget M_CAN_KICK, 0x1A00
.L_FCDE8:
    or_else .L_FCE70
      if_throw 22
      try .L_FCE1C
        held UP
        then .L_FCE10
        do_move M_DMY_SUR_OLI_N, 0xC00
.L_FCE10:
        is 128
        do_action_45
.L_FCE1C:
      try .L_FCE38
        held DOWN
        then .L_FCE10
        do_move M_DMY_LUNER_PRESSURE_N, 0xC00
.L_FCE38:
      try .L_FCE54
        button_held BIT_FORWARD
        then .L_FCE10
        do_move M_DMY_SUR_NG_N, 0xC00
.L_FCE54:
      try .L_FCE70
        button_held BIT_BACK
        then .L_FCE10
        do_move M_DMY_J_URA_N, 0xC00
.L_FCE70:
    or_else .L_FCE84
      if_status 28
      do_move M_TACKLE_N
.L_FCE84:
    try .L_FCE98
      if_throw 6
      do_move M_RAXEL_TORALE_N_EP, 0xC80
.L_FCE98:
    try .L_FCEAC
      if_throw 7
      do_move M_DMY_RAXEL_TORALE_N_EP, 0xC80
.L_FCEAC:
    try .L_FCED4
      if_throw 2
      try .L_FCECC
        if_flag 1
        do_move M_R_KUBIKUBI_N, 0xC08
.L_FCECC:
      do_move M_DMY_R_KUBIKUBI_N, 0xC08
.L_FCED4:
    try .L_FCEFC
      if_throw 4
      try .L_FCEF4
        if_flag 1
        do_move M_L_HIJI_N, 0xC04
.L_FCEF4:
      do_move M_DMY_L_HIJI_N, 0xC04
.L_FCEFC:
    or_else .L_FCF10
      if_mode 0
      goto .L_FC60C
.L_FCF10:
    try .L_FCF48
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, 19231, 0xC00, 0x40000000
.L_FCF48:
    try .L_FCF74
      within 16
      pressed FORWARD
      held 0
      held FORWARD
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_SUR_NG_N, 0xC00, 0x80000000
.L_FCF74:
    try .L_FCFA0
      within 32
      held DOWN
      allow UP, 255
      held UP
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_LUNER_PRESSURE_N, 0xC00, 0x80000000
.L_FCFA0:
    try .L_FD06C
      within 40
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      held 0
      then .L_FCFDC
      do_throw M_PG_NG_MIS_00, 0x2F00, M_V_ROMERO_A_N, 0xC00, 0x80000000
.L_FCFDC:
      is 5
      load_w 0x2330
      is 1
      try .L_FD02C
        within 32
        held DOWN
        allow UP, 255
        held UP
        held 0
        wait_frame 0x1A2E
        before_frame 0x1A2E
        then .L_FD030
        do_move M_V_ROMERO_B_58_N, 0xC00
.L_FD02C:
      no_move
.L_FD030:
      is 5
      load_w 0x2330
      is 1
      try .L_FD068
        held BACK
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_V_ROMERO_C_140_N, 0xC00
.L_FD068:
      no_move
.L_FD06C:
    try .L_FD094
      within 16
      held FORWARD
      allow BACK, 255
      held BACK
      do_throw M_PG_NG_MIS_00, 0x2F00, M_SUR_OLI_N, 0xC00, 0x80000000
.L_FD094:
    try .L_FD0C4
      within 31
      allow BACK + DOWN, 4
      held BACK + DOWN
      allow BACK + DOWN, 4
      held FORWARD
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_J_URA_N, 0xC00, 0x80000000
.L_FD0C4:
    try .L_FD0F4
      within 31
      pressed BACK
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_RAX_GUT_N, 0xC00, 0x80000000
.L_FD0F4:
    try .L_FD108
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_FD108:
    try .L_FD1BC
      try .L_FD12C
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_BUTUKE_N, 0xC00, 0x8
.L_FD12C:
      try .L_FD1AC
        if_throw 24
        then .L_FD150
        do_throw M_PG_NG_MIS_00, 0x2F00, M_ORA_N, 0x1E01, 0x8
.L_FD150:
        is 5
        load_w 0x2330
        is 1
        try .L_FD188
          held BACK
          wait_frame 0x1A2E
          before_frame 0x1A2E
          do_move M_ORA_SEOI_N, 0xC00
.L_FD188:
        try .L_FD1A8
          wait_frame 0x1A2E
          before_frame 0x1A2E
          do_move M_ORA_BAKI_N, 0xC00
.L_FD1A8:
        no_move
.L_FD1AC:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_THFB_N, 0xC00, 0x80000000
.L_FD1BC:
    or_else .L_FD1D0
      if_status 28
      do_move M_TA_PU_BODY
.L_FD1D0:
    or_else .L_FD1E4
      if_mode 0
      goto .L_FC60C
.L_FD1E4:
    by_stick .L_FD1F4, .L_FD2AC, .L_FD2C4
.L_FD1F4:
    try .L_FD224
      within 31
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_move M_SUIMEN_GUITER_EP
.L_FD224:
    try .L_FD248
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      do_move M_TSUKI
.L_FD248:
    try .L_FD288
      within 10
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      then .L_FD270
      do_move M_GUITAR_UPPER_EP
.L_FD270:
      is 1
      wait_frame 0x1A2E
      do_move M_UPPER_HINGIS
.L_FD288:
    try .L_FD2AC
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_move M_HINGIS4_EP
.L_FD2AC:
    try .L_FD2C4
      if_throw 25
      held BACK + DOWN
      do_move M_WALL_GUITER
.L_FD2C4:
    try .L_FD430
      held DOWN
      then .L_FD2E0
      do_move M_GITA_EP
.L_FD2E0:
      case 1, .L_FD300
      case 2, .L_FD344
      look_again .L_FD2E0
.L_FD300:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_FD320
      do_move M_GITA_GITA
.L_FD320:
      is 1
      held DOWN
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_GITA_GITA_CHON
.L_FD344:
      try .L_FD368
        button_held BIT_DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 14
        do_move M_GITA_TOE
.L_FD368:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_FD388
      do_move M_GITA2FOX
.L_FD388:
      case 1, .L_FD3CC
      case 2, .L_FD3B4
      case 3, .L_FD3E4
      look_again .L_FD388
.L_FD3B4:
      wait_frame 0x1A2E, 8
      before_frame 0x1A2E, 16
      do_move M_GITA2FOX2LK
.L_FD3CC:
      wait_frame 0x1A2E, 20
      before_frame 0x1A2E, 36
      do_move M_GITA2FOX2UPPER
.L_FD3E4:
      wait_frame 0x1A2E, 30
      before_frame 0x1A2E, 35
      then .L_FD404
      do_move M_FOX_FOX
.L_FD404:
      case 3, .L_FD418
      look_again .L_FD404
.L_FD418:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      do_move M_FOX_FOX_FOX
.L_FD430:
    do_move M_SWING
.L_FD438:
    or_else .L_FD44C
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_FD44C:
    or_else .L_FD460
      if_mode 0
      goto .L_FCB50
.L_FD460:
    by_stick .L_FD470, .L_FD5E0, .L_FD5E0
.L_FD470:
    try .L_FD494
      farther_than 1.4
      held FORWARD
      then .L_FD4B0
      do_move M_TA_SKI_FAST_00_FAR
.L_FD494:
    try .L_FD5E0
      held FORWARD
      then .L_FD4B0
      do_move M_TA_SKI_FAST_00
.L_FD4B0:
      case 1, .L_FD4DC
      case 2, .L_FD53C
      case 6, .L_FD53C
      look_again .L_FD4B0
.L_FD4DC:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      then .L_FD4FC
      do_move M_SKI_URAKEN
.L_FD4FC:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 12
      then .L_FD524
      do_move M_SKI_URAKEN_HIJI
.L_FD524:
      is 1
      wait_frame 0x1A2E
      do_move M_KPH_STRAIGHT
.L_FD53C:
      try .L_FD57C
        within 20
        held FORWARD
        held FORWARD + DOWN
        held DOWN
        allow BACK + DOWN, 4
        held 0
        wait_frame 0x1A2E
        before_frame 0x1A2E, 6
        then .L_FD580
        do_move M_TA_SKI_FAST_01
.L_FD57C:
      no_move
.L_FD580:
      case 2, .L_FD5A0
      case 6, .L_FD5A0
      look_again .L_FD580
.L_FD5A0:
      try .L_FD5DC
        within 40
        held FORWARD
        held FORWARD + DOWN
        held DOWN
        held BACK + DOWN
        held BACK
        held 0
        wait_frame 0x1A2E
        before_frame 0x1A2E, 6
        do_move M_TA_SKI_FAST_02
.L_FD5DC:
      no_move
.L_FD5E0:
    try .L_FD640
      button_held BIT_DOWN
      follow 1, 10, .L_FD600
      do_move M_SY_SLIDING_DK
.L_FD600:
      is 5
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      load_foe_w 0x6C
      case_bits 0x80A0000, .L_FD638
      if_no_mode 0
      forget_follow
      do_move M_SLIDING02_N, 0xC00
.L_FD638:
      forget_follow
      no_move
.L_FD640:
    do_move M_TA_UP_KICK
.L_FD648:
    or_else .L_FD65C
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_FD65C:
    or_else .L_FD670
      if_mode 0
      goto .L_FC60C
.L_FD670:
    try .L_FD6BC
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_FD6B4
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_FD6B4:
      do_move M_HAZUSI_A2
.L_FD6BC:
    try .L_FD6DC
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_MJ_FOX_01
.L_FD6DC:
    try .L_FD6F8
      then .L_FD724
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_FD6F8:
    try .L_FD81C
      then .L_FD724
      try .L_FD71C
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_FD71C:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_FD724:
      case 1, .L_FD7E4
      case 2, .L_FD800
      case 7, .L_FD750
      look_again .L_FD724
.L_FD750:
      try .L_FD7A0
        if_no_flag 1
        try .L_FD784
          if_no_flag 6
          try .L_FD77C
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_FD77C:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_FD784:
        try .L_FD798
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_FD798:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_FD7A0:
      try .L_FD7C8
        if_no_flag 6
        try .L_FD7C0
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_FD7C0:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_FD7C8:
      try .L_FD7DC
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_FD7DC:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_FD7E4:
      try .L_FD7F8
        held FORWARD
        do_after_shift M_GA_STRAIGHT
.L_FD7F8:
      do_after_shift M_GA_UPPER
.L_FD800:
      try .L_FD814
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_FD814:
      do_after_shift M_GA_HIZA_MID
.L_FD81C:
    no_move
.L_FD820:
    try .L_FD834
      held FORWARD
      do_move M_TYOHATU_B
.L_FD834:
    try .L_FD848
      held BACK
      do_move M_TYOHATU_G
.L_FD848:
    no_move
.L_FD84C:
    try .L_FD86C
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_FD86C:
    try .L_FD88C
      pressed BACK
      within 12
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_FD88C:
    try .L_FD8B4
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_FD8B4:
    held BACK + DOWN
    if_flag 8
    within 12
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_FD8D4:
    try .L_FD8EC
      if_mode 7
      do_move_flags M_DWN_ATK_FAILED, 0x700, 0x28000000
.L_FD8EC:
    then .L_FD900
    do_move_flags M_S_JUMP_GUITER, 0x700, 0x30000000
.L_FD900:
    is 1
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_JG2G_UPPER
.L_FD920:
    try .L_FD938
      if_noted 20
      if_action_bit 14
      do_move M_SUSO_DKKI
.L_FD938:
    try .L_FD954
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_FD954:
    try .L_FD96C
      if_noted 20
      do_move_flags M_JUS_SKI_DK1, 0x700, 0x20000000
.L_FD96C:
    or_else .L_FD984
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_FD984:
    try .L_FD998
      if_action_bit 14
      do_move M_SUSO_DKKI
.L_FD998:
    do_move_flags M_JUS_SKI_DK1, 0x700, 0x20000000
.L_FD9A4:
    do_move_flags M_BARU_JUMP, 0x700, 0x800000
.L_FD9B0:
    no_move
.L_FD9B4:
    try .L_FD9CC
      button_held BIT_DOWN
      do_move_in_air M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_FD9CC:
    do_move_in_air M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_FD9D8:
    try .L_FD9F0
      if_mode 7
      do_move_flags M_DWN_ATK_FAILED, 0x700, 0x28000000
.L_FD9F0:
    then .L_FD900
    do_move_flags M_L_JUMP_GUITER, 0x700, 0x10000000

    no_move
.L_FDA08:
    try .L_FDBA4
      if_not_noted 11
      try .L_FDA7C
        if_no_flag 30
        try .L_FDA54
          if_no_mode 0
          within 24
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          allow BACK + DOWN, 255
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          do_move M_HAZUSI_AIR, 0x700
.L_FDA54:
        within 24
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        allow BACK + DOWN, 255
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        do_move M_DMY_HAZUSI_AIR, 0x700
.L_FDA7C:
      no_move
.L_FDA80:
      do_move_flags M_JU_KI_START, 0x700, 0x0
.L_FDA8C:
      try .L_FDAC0
        held UP
        try .L_FDAB0
          if_noted 23
          do_move_flags M_KABE_MOON, 0x700, 0x2000000
.L_FDAB0:
        if_action_arg 8
        do_move_flags M_KABE_MOON, 0x700, 0x400000
.L_FDAC0:
      try .L_FDAF4
        held UP
        if_no_action_arg 8
        try .L_FDAE8
          if_not_noted 22
          do_move_flags 17843, 0x700, 0x1000000
.L_FDAE8:
        do_move_flags 16824, 0x700, 0x1000000
.L_FDAF4:
      try .L_FDBA4
        if_not_noted 11
        do_move_in_air M_SJU_PU_SH, 0x700, 0x10000000

        no_move
.L_FDB10:
        try .L_FDBA4
          if_not_noted 11
          try .L_FDB34
            button_held BIT_BACK
            do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_FDB34:
          try .L_FDB4C
            button_held BIT_FORWARD
            do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_FDB4C:
          try .L_FDB64
            button_held BIT_DOWN
            do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_FDB64:
          try .L_FDB78
            do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_FDB78:
          try .L_FDB90
            button_held BIT_DOWN
            do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_FDB90:
          try .L_FDBA4
            do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_FDBA4:
    no_move
.L_FDBA8:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_FDBB8:
    try .L_FDBDC
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_FDBDC:
    try .L_FDC00
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_FDC00:
    try .L_FDC14
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_FDC14:
    try .L_FDC28
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_FDC28:
    try .L_FDC3C
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_FDC3C:
    try .L_FDC50
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_FDC50:
    try .L_FDC64
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_FDC64:
    try .L_FDC78
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_FDC78:
    try .L_FDC8C
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_FDC8C:
    try .L_FDCA0
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_FDCA0:
    do_move_side 0, 0x1D80
.L_FDCA8:
    try .L_FDCBC
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_FDCBC:
    try .L_FDCD0
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_FDCD0:
    try .L_FDCE4
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_FDCE4:
    try .L_FDCF8
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_FDCF8:
    do_move_side 0, 0x1D40
.L_FDD00:
    try .L_FDD14
      if_answer 6
      goto .L_FDD24
.L_FDD14:
    no_move
.L_FDD18:
    try .L_FDE50
      if_answer 5
.L_FDD24:
      or_else .L_FDE4C
        if_no_answer 0
        try .L_FDD54
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_FDD54:
        try .L_FDD7C
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_FDD7C:
        try .L_FDD98
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_FDD98:
        try .L_FDDBC
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_FDDBC:
        try .L_FDDE4
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_FDDE4:
        try .L_FDE00
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_FDE00:
        try .L_FDE1C
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_FDE1C:
        try .L_FDE38
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_FDE38:
        try .L_FDE4C
          held_now 0
          if_answer 30
          do_answer
.L_FDE4C:
      no_move
.L_FDE50:
    no_move

# SANMAN
entry   sanman_command_script
    case 1, .L_FE05C
    case 2, .L_FE64C
    case 3, .L_FF028
    case 5, .L_FE870
    case 6, .L_FF1F4
    case 7, .L_FF2D8
    case 0, .L_FF4B4
    case 8, .L_FF49C
    case 0x20001, .L_FF53C
    case 0x20002, .L_FF560
    case 0x40001, .L_FF5D0
    case 0x40002, .L_FF5D4
    case 0x10001, .L_FF5F8
    case 0x10002, .L_FF698
    case 0x30001, .L_FF6A4
    case 0x30002, .L_FF6D8
    case 0x20005, .L_FF53C
    case 0x20006, .L_FF560
    case 0x40005, .L_FF5D0
    case 0x40006, .L_FF5D4
    case 0x10005, .L_FF5F8
    case 0x10006, .L_FF698
    case 0x30005, .L_FF6A4
    case 0x30006, .L_FF6D8
    case 0x20003, .L_FF53C
    case 0x40003, .L_FF5D0
    case 0x10003, .L_FF5F8
    case 0x30003, .L_FF6A4
    case 0x20007, .L_FF53C
    case 0x40007, .L_FF5D0
    case 0x10007, .L_FF5F8
    case 0x30007, .L_FF620
    case 0x50005, .L_FF8C8
    case 0x50007, .L_FF8E0
    case 0x90007, .L_FF780
    case 0xa0000, .L_FF870
    case 0x60001, .L_FE05C
    case 0x60002, .L_FE64C
    case 0x60003, .L_FF028
    case 0x60005, .L_FE870
    case 0x60006, .L_FF1F4
    case 0x60007, .L_FF2D8
    case 0x30000, .L_FF770
    no_move
.L_FE05C:
    or_else .L_FE0A0
      if_status 28
      then .L_FE078
      do_move M_RUN_BODY_ATTACK
.L_FE078:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_FE304
      do_move M_BODY_ROBO_PU
.L_FE0A0:
    or_else .L_FE104
      if_mode 0
.L_FE0AC:
      try .L_FE0C0
        held DOWN
        do_move M_SY_RPU
.L_FE0C0:
      then .L_FE0D0
      do_move M_RPU_00
.L_FE0D0:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_FE4F8
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_01
.L_FE104:
    by_stick .L_FE114, .L_FE37C, .L_FE418
.L_FE114:
    try .L_FE134
      within 24
      pressed FORWARD
      held 0
      held FORWARD
      do_move M_TA_ELB_STAMP
.L_FE134:
    try .L_FE178
      within 16
      held FORWARD
      allow BACK, 255
      held BACK
      held 0
      then .L_FE160
      do_move M_TA_SPU_DK2
.L_FE160:
      is 1
      wait_frame 0x1A2E
      do_move M_TA_SPU_DK2_02
.L_FE178:
    try .L_FE1E0
      within 8
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      then .L_FE1A0
      do_move M_TA_UPPER_HEI1
.L_FE1A0:
      is 1
      wait_frame 0x1A2E
      then .L_FE1C0
      do_move M_TA_UPPER_HEI2
.L_FE1C0:
      is 2
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      do_move M_TA_UPPER_HIP_EP
.L_FE1E0:
    try .L_FE374
      within 6
      pressed FORWARD
      then .L_FE200
      do_move M_TA_ROBO_PU00
.L_FE200:
      case 1, .L_FE2EC
      case 3, .L_FE220
      look_again .L_FE200
.L_FE220:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_FE240
      do_move M_ROBOPU_URAPU
.L_FE240:
      case 1, .L_FE260
      case 3, .L_FE260
      look_again .L_FE240
.L_FE260:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      follow 1, 10, .L_FE284
      do_move M_URAPU_DBPU
.L_FE284:
      is 5
      try .L_FE2E4
        if_no_mode 1
        within 31
        held FORWARD + DOWN
        allow FORWARD + DOWN, 4
        held 0
        allow FORWARD + DOWN, 4
        held FORWARD + DOWN
        allow FORWARD + DOWN, 4
        held 0
        wait_frame 0x1A2E, 6
        before_frame 0x1A2E, 10
        forget_follow
        load_foe_w 0x6C
        case_bits 0x80A0000, .L_FE2E4
        do_move M_COMBO_PILE_N, 0xC00
.L_FE2E4:
      forget_follow
      no_move
.L_FE2EC:
      wait_frame 0x1A2E
      then .L_FE304
      do_move M_TA_ROBO_PU01
.L_FE304:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_FE32C
      do_move M_TA_ROBO_PU02
.L_FE32C:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_FE354
      do_move M_TA_ROBO_PU01
.L_FE354:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_TA_ROBO_PU02
.L_FE374:
    goto .L_FE418
.L_FE37C:
    try .L_FE3EC
      held BACK + DOWN
      then .L_FE3A4
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAS_JINGI
.L_FE3A4:
      case 1, .L_FE3B8
      look_again .L_FE3A4
.L_FE3B8:
      try .L_FE3E8
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_FE3A4
        count_hit 0x6076
        do_move M_GAS_JINGI
.L_FE3E8:
      no_move
.L_FE3EC:
    try .L_FE418
      button_free BIT_DOWN
      held BACK
      then .L_FE4F8
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_00
.L_FE418:
    try .L_FE434
      if_mode 7
      within 8
      pressed DOWN
      do_move M_DOWN_HEAD
.L_FE434:
    try .L_FE448
      button_held BIT_DOWN
      do_move M_SY_PU_SYO_L_2
.L_FE448:
    try .L_FE45C
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_FE45C:
    try .L_FE488
      nearer_than 1.3
      then .L_FE4F8
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_00
.L_FE488:
    try .L_FE4B0
      held FORWARD
      then .L_FE4F8
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_02
.L_FE4B0:
    try .L_FE4DC
      farther_than 2.0
      then .L_FE4F8
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_02
.L_FE4DC:
    then .L_FE4F8
    follow_throw 0x1, 0x2C
    do_move M_TA_PUNCH_01
.L_FE4F8:
    case 1, .L_FE548
    case 2, .L_FE518
    look_again .L_FE4F8
.L_FE518:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    then .L_FE538
    do_move M_TA_SAN_PUKI
.L_FE538:
    is 128
    do_move_forget M_CAN_PK, 0x1A00
.L_FE548:
    try .L_FE5A8
      within 8
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      wait_frame 0x1A2E
      then .L_FE578
      do_move M_TA_L_UPPER01
.L_FE578:
      is 2
      wait_frame 0x1A2E
      then .L_FE598
      do_move M_KICK_YAKUZA01
.L_FE598:
      is 128
      do_move_forget M_CAN_PP_TOE2, 0x1A00
.L_FE5A8:
    wait_frame 0x1A2E
    then .L_FE5C0
    do_move M_SAN_PP
.L_FE5C0:
    case 1, .L_FE610
    case 2, .L_FE620
    look_again .L_FE5C0

    try .L_FE60C
      if_throw 24
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_throw M_PG_NG_MIS_00, 0x2F01, M_KOSURI_2_N, 0xC00, 0x8
.L_FE60C:
    no_move
.L_FE610:
    wait_frame 0x1A2E
    do_move M_SAN_PPP
.L_FE620:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_FE73C
    load 0
    store_b 0x6076
    store_h 0x6074
    do_move M_TA_GU_HIP_EP
.L_FE64C:
    or_else .L_FE674
      if_mode 7
      try .L_FE674
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_DAT_FUMITUKE, 0x1F00
.L_FE674:
    or_else .L_FE69C
      if_status 28
      try .L_FE694
        button_held BIT_DOWN
        do_move M_SLIDING_00
.L_FE694:
      do_move M_RUN_HIP_ATTACK
.L_FE69C:
    or_else .L_FE6CC
      if_mode 0
.L_FE6A8:
      try .L_FE6BC
        button_held BIT_DOWN
        do_move M_SY_RKI_00
.L_FE6BC:
      try .L_FE6CC
        do_move M_RKI_00
.L_FE6CC:
    by_stick .L_FE6DC, .L_FE710, .L_FE7E0
.L_FE6DC:
    try .L_FE708
      held FORWARD + DOWN
      then .L_FE6F8
      do_move M_KICK_YAKUZA
.L_FE6F8:
      is 128
      do_move_forget M_CAN_TOE_KICK, 0x1A00
.L_FE708:
    goto .L_FE7E0
.L_FE710:
    try .L_FE7E0
      button_free BIT_DOWN
      held BACK
      then .L_FE73C
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_HIP_EP
.L_FE73C:
      case 2, .L_FE75C
      case 7, .L_FE794
      look_again .L_FE73C
.L_FE75C:
      try .L_FE790
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_FE73C
        count_hit 0x6076
        do_move M_TA_GU_HIP_EP
.L_FE790:
      no_move
.L_FE794:
      try .L_FE7DC
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_FF3B4
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_FE7DC:
      no_move
.L_FE7E0:
    try .L_FE834
      button_held BIT_DOWN
      then .L_FE7FC
      do_move M_SY_KI_SYO_L
.L_FE7FC:
      case 1, .L_FE810
      look_again .L_FE7FC
.L_FE810:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      follow 1, 10, .L_FE284
      do_move M_SY_KI_MDPU00
.L_FE834:
    try .L_FE850
      held FORWARD
      then .L_FE860
      do_move M_TA_SAN_KI_L
.L_FE850:
    then .L_FE860
    do_move M_TA_SAN_KI
.L_FE860:
    is 128
    do_move_forget M_CAN_TOE_KICK, 0x1A00
.L_FE870:
    or_else .L_FE8F8
      if_throw 22
      try .L_FE8A4
        held UP
        then .L_FE898
        do_move M_DMY_JAS_IWA_N, 0xC00
.L_FE898:
        is 128
        do_action_45
.L_FE8A4:
      try .L_FE8C0
        held DOWN
        then .L_FE898
        do_move M_DMY_SAN_DIVE_N, 0xC00
.L_FE8C0:
      try .L_FE8DC
        button_held BIT_FORWARD
        then .L_FE898
        do_move M_DMY_BOWL_N, 0xC00
.L_FE8DC:
      try .L_FE8F8
        button_held BIT_BACK
        then .L_FE898
        do_move M_DMY_BACK_BST_N, 0xC00
.L_FE8F8:
    or_else .L_FE90C
      if_status 28
      do_move M_RUN_BODY_ATTACK
.L_FE90C:
    try .L_FE920
      if_throw 6
      do_move M_BACK_DROP_N, 0xC80
.L_FE920:
    try .L_FE934
      if_throw 7
      do_move M_BACK_DROP_SHA_N, 0xC80
.L_FE934:
    try .L_FE984
      try .L_FE964
        if_throw 2
        try .L_FE95C
          if_flag 1
          do_move M_R_KAKAE_N, 0xC08
.L_FE95C:
        do_move M_DMY_R_KAKAE_N, 0xC08
.L_FE964:
      if_throw 4
      try .L_FE97C
        if_flag 1
        do_move M_L_SUIHEY_N, 0xC04
.L_FE97C:
      do_move M_DMY_L_SUIHEY_N, 0xC04
.L_FE984:
    or_else .L_FE998
      if_mode 0
      goto .L_FE0AC
.L_FE998:
    try .L_FEA9C
      within 24
      held BACK
      allow FORWARD, 255
      held FORWARD
      held 0
      then .L_FE9CC
      do_throw M_PG_NG_MIS_00, 0x2F00, M_SABAORI_N, 0xC00, 0x80000000
.L_FE9CC:
      is 5
      load_w 0x2330
      is 1
      try .L_FEA14
        within 24
        held BACK
        held 0
        held BACK
        held 0
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_SABAORI2_N, 0xC00
.L_FEA14:
      try .L_FEA50
        within 24
        pressed FORWARD
        allow BACK, 255
        held BACK
        held 0
        wait_frame 0x1A2E
        before_frame 0x1A2E
        then .L_FEA54
        do_move M_SORI_COMBO_N, 0xC00
.L_FEA50:
      no_move
.L_FEA54:
      is 5
      try .L_FEA98
        within 40
        held FORWARD
        held FORWARD + DOWN
        held DOWN
        held BACK + DOWN
        held BACK
        held 0
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_COMBO_JAS_N, 0xC00
.L_FEA98:
      no_move
.L_FEA9C:
    try .L_FEAC8
      within 16
      if_throw 24
      held FORWARD
      allow BACK, 255
      held BACK
      do_throw M_PG_NG_MIS_00, 0x2F00, M_PBOM_WAL1_N, 0x1E01, 0x8
.L_FEAC8:
    try .L_FEB00
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, M_PILE_SY_N, 0xC00, 0x40000000
.L_FEB00:
    try .L_FEB50
      if_mode 7
      held FORWARD
      within 40
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      try .L_FEB40
        if_no_foe_status 23
        do_throw M_JAS_NSTART, 0x2F01, M_JAS_NAGE_DOWN, 0xC00, 0x80000
.L_FEB40:
      do_throw M_JAS_NSTART, 0x2F01, M_TOM_NAGE2_06_N, 0xC00, 0x40000
.L_FEB50:
    try .L_FEB84
      held FORWARD
      within 26
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_JAS_IWA_N, 0xC00, 0x80000000
.L_FEB84:
    try .L_FEBD4
      if_mode 7
      held BACK
      within 40
      held BACK + DOWN
      held DOWN
      held FORWARD + DOWN
      held FORWARD
      try .L_FEBC4
        if_no_foe_status 23
        do_throw M_TOM_NSTART, 0x2F01, M_TOM_FB_N, 0xC80, 0x200000
.L_FEBC4:
      do_throw M_TOM_NSTART, 0x2F01, M_TOM_FB_05_N, 0xC00, 0x100000
.L_FEBD4:
    try .L_FEC04
      within 31
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_SAN_DIVE_N, 0xC00, 0x80000000
.L_FEC04:
    try .L_FEC20
      held BACK + DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BACK_BST_N, 0xC00, 0x80000000
.L_FEC20:
    try .L_FEC5C
      within 31
      pressed FORWARD
      held 0
      held FORWARD
      allow BACK, 255
      held BACK
      held 0
      then .L_FEC94
      do_throw M_PG_NG_MIS_00, 0x2F00, M_TOM_NAGE_02_N, 0xC00, 0x80000000
.L_FEC5C:
    try .L_FEF84
      within 31
      held BACK
      held BACK + DOWN
      held DOWN
      held FORWARD + DOWN
      held FORWARD
      then .L_FEC94
      do_throw M_PG_NG_MIS_00, 0x2F00, M_TOM_NAGE_N, 0xC00, 0x80000000
.L_FEC94:
      is 5
      load_w 0x2330
      is 1
      try .L_FECE0
        within 12
        held FORWARD
        allow BACK, 255
        held BACK
        wait_frame 0x1A2E
        before_frame 0x1A2E
        then .L_FEDCC
        do_move M_TOM_FB_N, 0xC00
.L_FECE0:
      try .L_FED18
        within 12
        held BACK
        allow FORWARD, 255
        held FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E
        then .L_FEEAC
        do_move M_TOM_FB_02_N, 0xC00
.L_FED18:
      try .L_FED54
        within 12
        held UP
        allow FORWARD + BACK + UP, 255
        held DOWN
        held 0
        wait_frame 0x1A2E
        before_frame 0x1A2E
        then .L_FEEE8
        do_move M_TOM_FB_03_N, 0xC00
.L_FED54:
      try .L_FED8C
        within 31
        held BACK
        held BACK + DOWN
        held DOWN
        held FORWARD + DOWN
        held FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TOM_FB_04_N, 0xC00
.L_FED8C:
      try .L_FEDC8
        within 12
        held DOWN
        allow FORWARD + BACK + UP, 255
        held UP
        held 0
        wait_frame 0x1A2E
        before_frame 0x1A2E
        then .L_FEDCC
        do_move M_TOM_NAGE2_N, 0xC00
.L_FEDC8:
      no_move
.L_FEDCC:
      is 5
      try .L_FEE1C
        within 32
        held FORWARD
        held FORWARD + UP
        held UP
        held BACK + UP
        held BACK
        held BACK + DOWN
        held DOWN
        held FORWARD + DOWN
        held FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TOM_NAGE2_N, 0xC00
.L_FEE1C:
      try .L_FEE54
        within 12
        held FORWARD
        allow BACK, 255
        held BACK
        wait_frame 0x1A2E
        before_frame 0x1A2E
        then .L_FEE58
        do_move M_TOM_FB_N, 0xC00
.L_FEE54:
      no_move
.L_FEE58:
      is 5
      try .L_FEEA8
        within 24
        held FORWARD
        held FORWARD + UP
        held UP
        held BACK + UP
        held BACK
        held BACK + DOWN
        held DOWN
        held FORWARD + DOWN
        held FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TOM_NAGE2_N, 0xC00
.L_FEEA8:
      no_move
.L_FEEAC:
      is 5
      try .L_FEEE4
        within 12
        held FORWARD
        allow BACK, 255
        held BACK
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TOM_NAGE2_02_N, 0xC00
.L_FEEE4:
      no_move
.L_FEEE8:
      is 5
      try .L_FEF20
        within 12
        held FORWARD
        allow BACK, 255
        held BACK
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TOM_NAGE2_03_N, 0xC00
.L_FEF20:
      try .L_FEF50
        within 12
        held BACK
        allow FORWARD, 255
        held FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TOM_NAGE2_04_N, 0xC00
.L_FEF50:
      try .L_FEF80
        within 12
        held UP
        allow DOWN, 255
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TOM_NAGE2_05_N, 0xC00
.L_FEF80:
      no_move
.L_FEF84:
    try .L_FEFA4
      button_held BIT_DOWN
      if_throw 24
      do_throw M_PKG_NG_MIS_00, 0x2F00, M_GANMEN_SY_F_NA, 0x1E01, 0x4
.L_FEFA4:
    try .L_FEFB8
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_FEFB8:
    try .L_FEFD4
      held FORWARD
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BOWL_N, 0xC00, 0x80000000
.L_FEFD4:
    try .L_FF024
      try .L_FEFF8
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_BUTUKE_N, 0xC00, 0x8
.L_FEFF8:
      try .L_FF014
        if_throw 24
        do_throw M_PG_NG_MIS_00, 0x2F00, M_KOSURI_N, 0x1E01, 0x8
.L_FF014:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BOWL_N, 0xC00, 0x80000000
.L_FF024:
    no_move
.L_FF028:
    or_else .L_FF03C
      if_status 28
      do_move M_RUN_BODY_ATTACK
.L_FF03C:
    or_else .L_FF050
      if_mode 0
      goto .L_FE0AC
.L_FF050:
    by_stick .L_FF060, .L_FF0FC, .L_FF18C
.L_FF060:
    try .L_FF0F4
      held FORWARD
      then .L_FF07C
      do_move M_FO_FO
.L_FF07C:
      case 1, .L_FF09C
      case 3, .L_FF09C
      look_again .L_FF07C
.L_FF09C:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      then .L_FF0BC
      do_move M_FO_FO_URA
.L_FF0BC:
      case 1, .L_FF0DC
      case 3, .L_FF0DC
      look_again .L_FF0BC
.L_FF0DC:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 18
      do_move M_FO_FO_URA_UP
.L_FF0F4:
    goto .L_FF18C
.L_FF0FC:
    try .L_FF18C
      held BACK + DOWN
      then .L_FF118
      do_move M_TA_HIP_ATTACK
.L_FF118:
      case 3, .L_FF12C
      look_again .L_FF118
.L_FF12C:
      try .L_FF188
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TA_HIP_ATTACKX
.L_FF14C:
        case 3, .L_FF160
        look_again .L_FF14C
.L_FF160:
        try .L_FF188
          wait_frame 0x1A2E, 1
          before_frame 0x1A2E, 1
          then .L_FF14C
          do_move M_TA_HIP_ATTACKX
.L_FF188:
      no_move
.L_FF18C:
    try .L_FF1EC
      within 6
      pressed DOWN
      then .L_FF1AC
      do_move M_D_KNACKLE_DK
.L_FF1AC:
      case 1, .L_FF1DC
      case 3, .L_FF1CC
      look_again .L_FF1AC
.L_FF1CC:
      wait_frame 0x1A2E
      do_move M_D_KNACKLE_CHABU
.L_FF1DC:
      wait_frame 0x1A2E
      do_move M_D_KNACKLE_X2
.L_FF1EC:
    do_move M_CHABU_PUNCH
.L_FF1F4:
    or_else .L_FF208
      if_status 28
      do_move M_RUN_HIP_ATTACK
.L_FF208:
    or_else .L_FF21C
      if_mode 0
      goto .L_FE6A8
.L_FF21C:
    by_stick .L_FF22C, .L_FF270, .L_FF298
.L_FF22C:
    try .L_FF268
      held FORWARD
      then .L_FF248
      do_move M_DASH_HI_KICK
.L_FF248:
      is 2
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_DHK_KKT
.L_FF268:
    goto .L_FF298
.L_FF270:
    try .L_FF298
      if_throw 25
      within 8
      pressed BACK
      within 16
      held 0
      pressed BACK
      do_move M_SANMAN_KABE_NIGE01
.L_FF298:
    try .L_FF2B4
      nearer_than 1.4
      button_held BIT_DOWN
      do_move M_KI_LOW_YOKO
.L_FF2B4:
    try .L_FF2C8
      button_held BIT_DOWN
      do_move M_KI_LOW_YOKO_FAR
.L_FF2C8:
    then .L_FE860
    do_move M_TA_SAN_KI_L
.L_FF2D8:
    or_else .L_FF2EC
      if_status 28
      do_move M_RUN_HIP_ATTACK
.L_FF2EC:
    or_else .L_FF300
      if_mode 0
      goto .L_FE0AC
.L_FF300:
    try .L_FF34C
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_FF344
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_FF344:
      do_move M_HAZUSI_A2
.L_FF34C:
    try .L_FF36C
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_SKO_HIP_ATTACK
.L_FF36C:
    try .L_FF388
      then .L_FF3B4
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_FF388:
    try .L_FF498
      then .L_FF3B4
      try .L_FF3AC
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_FF3AC:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_FF3B4:
      case 1, .L_FF474
      case 2, .L_FF47C
      case 7, .L_FF3E0
      look_again .L_FF3B4
.L_FF3E0:
      try .L_FF430
        if_no_flag 1
        try .L_FF414
          if_no_flag 6
          try .L_FF40C
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_FF40C:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_FF414:
        try .L_FF428
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_FF428:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_FF430:
      try .L_FF458
        if_no_flag 6
        try .L_FF450
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_FF450:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_FF458:
      try .L_FF46C
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_FF46C:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_FF474:
      do_after_shift M_GA_UPPER
.L_FF47C:
      try .L_FF490
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_FF490:
      do_after_shift M_GA_HIZA_MID
.L_FF498:
    no_move
.L_FF49C:
    try .L_FF4B0
      held BACK
      do_move M_TYOHATU_J
.L_FF4B0:
    no_move
.L_FF4B4:
    try .L_FF4D4
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_FF4D4:
    try .L_FF4F4
      pressed BACK
      within 12
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_FF4F4:
    try .L_FF51C
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_FF51C:
    held BACK + DOWN
    if_flag 8
    within 12
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_FF53C:
    try .L_FF554
      if_mode 7
      do_move_flags M_DAT_HIP2_MISS, 0x700, 0x28000000
.L_FF554:
    do_move_flags M_JUS_D_KNACKLE_DK, 0x700, 0x20000000
.L_FF560:
    try .L_FF57C
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_FF57C:
    try .L_FF594
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_FF594:
    or_else .L_FF5AC
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_FF5AC:
    try .L_FF5C4
      if_action_bit 15
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_FF5C4:
    do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_FF5D0:
    no_move
.L_FF5D4:
    try .L_FF5EC
      button_held BIT_DOWN
      do_move_in_air M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_FF5EC:
    do_move_in_air M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_FF5F8:
    try .L_FF610
      if_mode 7
      do_move_flags M_DAT_HIP2_MISS, 0x700, 0x28000000
.L_FF610:
    do_move_flags M_FLYING_BP_MIS, 0x700, 0x0

    no_move
.L_FF620:
    try .L_FF76C
      if_not_noted 11
      try .L_FF694
        if_no_flag 30
        try .L_FF66C
          if_no_mode 0
          within 24
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          allow BACK + DOWN, 255
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          do_move M_HAZUSI_AIR, 0x700
.L_FF66C:
        within 24
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        allow BACK + DOWN, 255
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        do_move M_DMY_HAZUSI_AIR, 0x700
.L_FF694:
      no_move
.L_FF698:
      do_move_flags M_JU_KI_START, 0x700, 0x0
.L_FF6A4:
      try .L_FF76C
        if_not_noted 11
        try .L_FF6C8
          button_held BIT_FORWARD
          do_move_in_air M_SJU_PU_DH, 0x700, 0x10000000
.L_FF6C8:
        do_move_in_air M_FLYING_BP_MIS, 0x700, 0x10000000

        no_move
.L_FF6D8:
        try .L_FF76C
          if_not_noted 11
          try .L_FF6FC
            button_held BIT_BACK
            do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_FF6FC:
          try .L_FF714
            button_held BIT_FORWARD
            do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_FF714:
          try .L_FF72C
            button_held BIT_DOWN
            do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_FF72C:
          try .L_FF740
            do_move_in_air M_RAIDEN_D_MISS, 0x700, 0x0
.L_FF740:
          try .L_FF758
            button_held BIT_DOWN
            do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_FF758:
          try .L_FF76C
            do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_FF76C:
    no_move
.L_FF770:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_FF780:
    try .L_FF7A4
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_FF7A4:
    try .L_FF7C8
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_FF7C8:
    try .L_FF7DC
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_FF7DC:
    try .L_FF7F0
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_FF7F0:
    try .L_FF804
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_FF804:
    try .L_FF818
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_FF818:
    try .L_FF82C
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_FF82C:
    try .L_FF840
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_FF840:
    try .L_FF854
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_FF854:
    try .L_FF868
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_FF868:
    do_move_side 0, 0x1D80
.L_FF870:
    try .L_FF884
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_FF884:
    try .L_FF898
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_FF898:
    try .L_FF8AC
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_FF8AC:
    try .L_FF8C0
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_FF8C0:
    do_move_side 0, 0x1D40
.L_FF8C8:
    try .L_FF8DC
      if_answer 6
      goto .L_FF8EC
.L_FF8DC:
    no_move
.L_FF8E0:
    try .L_FFA18
      if_answer 5
.L_FF8EC:
      or_else .L_FFA14
        if_no_answer 0
        try .L_FF91C
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_FF91C:
        try .L_FF944
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_FF944:
        try .L_FF960
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_FF960:
        try .L_FF984
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_FF984:
        try .L_FF9AC
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_FF9AC:
        try .L_FF9C8
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_FF9C8:
        try .L_FF9E4
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_FF9E4:
        try .L_FFA00
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_FFA00:
        try .L_FFA14
          held_now 0
          if_answer 30
          do_answer
.L_FFA14:
      no_move
.L_FFA18:
    no_move

# TOKIO
entry   tokio_command_script
    case 1, .L_FFC24
    case 2, .L_100144
    case 3, .L_10095C
    case 5, .L_1006A0
    case 6, .L_1009CC
    case 7, .L_100D60
    case 0, .L_100FC8
    case 8, .L_100FB0
    case 0x20001, .L_101050
    case 0x20002, .L_10107C
    case 0x40001, .L_101118
    case 0x40002, .L_101128
    case 0x10001, .L_10114C
    case 0x10002, .L_1011EC
    case 0x30001, .L_1011F8
    case 0x30002, .L_101214
    case 0x20005, .L_101050
    case 0x20006, .L_10107C
    case 0x40005, .L_101118
    case 0x40006, .L_101128
    case 0x10005, .L_10114C
    case 0x10006, .L_1011EC
    case 0x30005, .L_1011F8
    case 0x30006, .L_101214
    case 0x20003, .L_101050
    case 0x40003, .L_101118
    case 0x10003, .L_10114C
    case 0x30003, .L_1011F8
    case 0x20007, .L_101050
    case 0x40007, .L_101118
    case 0x10007, .L_10114C
    case 0x30007, .L_101174
    case 0x50005, .L_101404
    case 0x50007, .L_10141C
    case 0x90007, .L_1012BC
    case 0xa0000, .L_1013AC
    case 0x60001, .L_FFC24
    case 0x60002, .L_100144
    case 0x60003, .L_10095C
    case 0x60005, .L_1006A0
    case 0x60006, .L_1009CC
    case 0x60007, .L_100D60
    case 0x30000, .L_1012AC
    no_move
.L_FFC24:
    or_else .L_FFC38
      if_status 28
      do_move M_TA_PU_BODY_03
.L_FFC38:
    or_else .L_FFCD0
      if_mode 0
.L_FFC44:
      try .L_FFC58
        held FORWARD + DOWN
        do_move M_RUPPER_00
.L_FFC58:
      try .L_FFC70
        held DOWN
        if_no_flag 8
        do_move M_TS_SLANT_R
.L_FFC70:
      try .L_FFC84
        held DOWN
        do_move M_SY_RPU
.L_FFC84:
      then .L_FFC94
      do_move M_RPU_00
.L_FFC94:
      case 1, .L_FFCB0
      case 2, .L_10012C
      no_move
.L_FFCB0:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_10009C
      do_move M_TA_PUNCH_01
.L_FFCD0:
    by_stick .L_FFCE0, .L_FFF84, .L_FFFA0
.L_FFCE0:
    try .L_FFCF8
      if_flag 8
      held FORWARD + DOWN
      do_move M_ST_UPPER_TKO
.L_FFCF8:
    try .L_FFD0C
      held FORWARD + DOWN
      do_move M_TA_UPPER_TKO
.L_FFD0C:
    try .L_FFEA4
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      then .L_FFD38
      do_move M_TA_MID_STRAIGHT
.L_FFD38:
      case 2, .L_FFD4C
      look_again .L_FFD38
.L_FFD4C:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_FFD6C
      do_move M_MDSTR_DBKICK00
.L_FFD6C:
      case 2, .L_FFD80
      look_again .L_FFD6C
.L_FFD80:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 4
      then .L_FFDA0
      do_move M_MDSTR_DBKICK01
.L_FFDA0:
      case 2, .L_FFE44
      case 7, .L_FFDC0
      look_again .L_FFDA0
.L_FFDC0:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_FFDE0
      do_move M_MSTR_DBK_YOKE
.L_FFDE0:
      case 2, .L_FFDF4
      look_again .L_FFDE0
.L_FFDF4:
      try .L_FFE18
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 4
        do_move M_DBK_YOKE_LOW
.L_FFE18:
      try .L_FFE40
        wait_frame 0x1A2E
        before_frame 0x1A2E, 4
        then .L_100488
        do_move M_DBK_YOKE_MID
.L_FFE40:
      no_move
.L_FFE44:
      try .L_FFE68
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 8
        do_move M_MDSTR_DBKICK_LOW
.L_FFE68:
      try .L_FFE8C
        button_held BIT_FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E, 8
        do_move M_MDSTR_DBKICK_MID
.L_FFE8C:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_MDSTR_DBKICK3
.L_FFEA4:
    try .L_FFF7C
      within 6
      pressed FORWARD
      then .L_FFEC4
      do_move M_TA_PU_TKO_00
.L_FFEC4:
      case 1, .L_FFED8
      look_again .L_FFEC4
.L_FFED8:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_FFEF8
      do_move M_TA_PU_TKO_01
.L_FFEF8:
      case 1, .L_FFF34
      case 2, .L_FFF18
      look_again .L_FFEF8
.L_FFF18:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move_flags M_JU_KI_START, 0x700, 0x80000000
.L_FFF34:
      try .L_FFF64
        within 16
        held FORWARD
        allow FORWARD + DOWN, 4
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TA_PU_TKO_02
.L_FFF64:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TA_HIJI_JYAI
.L_FFF7C:
    goto .L_FFFA0
.L_FFF84:
    try .L_FFFA0
      held BACK
      then .L_10009C
      do_move M_TA_PUNCH_00
.L_FFFA0:
    try .L_10001C
      button_held BIT_DOWN
      then .L_FFFBC
      do_move M_SY_PU_SYO_L_2
.L_FFFBC:
      is 1
      wait_frame 0x1A2E
      before_frame 0x1A2E, 4
      then .L_FFFE4
      do_move M_SY_PU_HIJI
.L_FFFE4:
      is 1
      within 20
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      allow BACK + DOWN, 4
      held 0
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      do_move M_HIJI_STR_TKO
.L_10001C:
    try .L_100030
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_100030:
    try .L_100050
      nearer_than 1.3
      then .L_10009C
      do_move M_TA_PUNCH_00
.L_100050:
    try .L_10006C
      held FORWARD
      then .L_10009C
      do_move M_TA_PUNCH_02
.L_10006C:
    try .L_10008C
      farther_than 2.0
      then .L_10009C
      do_move M_TA_PUNCH_02
.L_10008C:
    then .L_10009C
    do_move M_TA_PUNCH_01
.L_10009C:
    case 1, .L_1000DC
    case 2, .L_1000BC
    look_again .L_10009C
.L_1000BC:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_100CDC
    do_move M_TA_DSKI_00
.L_1000DC:
    wait_frame 0x1A2E
    then .L_1000F4
    do_move M_PP_TKO
.L_1000F4:
    case 1, .L_100114
    case 2, .L_10012C
    look_again .L_1000F4
.L_100114:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_TA_PU_TKO_01
.L_10012C:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_TA_PU_USKI
.L_100144:
    or_else .L_10016C
      if_mode 7
      try .L_10016C
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_DAT_KAKATO_JAP
.L_10016C:
    or_else .L_100194
      if_status 28
      try .L_10018C
        button_held BIT_DOWN
        do_move M_SLIDING_00
.L_10018C:
      do_move M_TA_DRAGON_KICK
.L_100194:
    or_else .L_100224
      if_mode 0
.L_1001A0:
      try .L_1001B4
        button_held BIT_DOWN
        do_move M_SY_RKI_00
.L_1001B4:
      try .L_100224
        then .L_1001CC
        do_move M_RSKI_00
.L_1001CC:
        case 1, .L_10020C
        case 2, .L_1001EC
        look_again .L_1001CC
.L_1001EC:
        try .L_100208
          button_held BIT_DOWN
          wait_frame 0x1A2E
          do_move M_RSKI_KAKATO
.L_100208:
        no_move
.L_10020C:
        wait_frame 0x1A2E
        then .L_100B50
        do_move M_RSKI_PU
.L_100224:
    by_stick .L_100234, .L_1002F4, .L_100434
.L_100234:
    try .L_10024C
      within 6
      pressed FORWARD
      do_move M_TA_KI_HIZA_L
.L_10024C:
    from_frame 0
    try .L_1002EC
      held FORWARD + DOWN
      then .L_10026C
      do_move M_DMY_TA_KI_MID_B
.L_10026C:
      case 2, .L_100280
      look_again .L_10026C
.L_100280:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      follow 3, 10, .L_1002A4
      do_move M_TA_KI_MID_MDKI
.L_1002A4:
      case 2, .L_1002B8
      look_again .L_1002A4
.L_1002B8:
      try .L_1002E4
        button_held BIT_FORWARD
        button_free BIT_DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        forget_follow
        do_move M_TA_KSM_SJKI
.L_1002E4:
      forget_follow
      no_move
.L_1002EC:
    goto .L_100434
.L_1002F4:
    try .L_100364
      held BACK + DOWN
      then .L_10031C
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAS_LOW_SPKI
.L_10031C:
      case 2, .L_100330
      look_again .L_10031C
.L_100330:
      try .L_100360
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_10031C
        count_hit 0x6076
        do_move M_GAS_LOW_SPKI
.L_100360:
      no_move
.L_100364:
    try .L_100434
      button_free BIT_DOWN
      held BACK
      then .L_100390
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_SKICK
.L_100390:
      case 2, .L_1003B0
      case 7, .L_1003E8
      look_again .L_100390
.L_1003B0:
      try .L_1003E4
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_100390
        count_hit 0x6076
        do_move M_TA_GU_SKICK
.L_1003E4:
      no_move
.L_1003E8:
      try .L_100430
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_100EB4
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_100430:
      no_move
.L_100434:
    try .L_100458
      within 32
      held DOWN
      allow UP, 255
      held UP
      held 0
      do_move M_TA_KI_KAKATO
.L_100458:
    try .L_10046C
      button_held BIT_DOWN
      do_move M_SY_SKI_LOW
.L_10046C:
    try .L_1004F0
      if_flag 8
      then .L_100488
      do_move M_KICK_TOE_00
.L_100488:
      case 2, .L_1004B0
      case 128, .L_1004A8
      look_again .L_100488
.L_1004A8:
      do_move_forget M_CAN_TOE_KICK, 0x1A00
.L_1004B0:
      try .L_1004D8
        within 8
        pressed DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 8
        do_move M_TOE_KI_KAKATO
.L_1004D8:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 12
      do_move M_KICK_TKO_01
.L_1004F0:
    try .L_10051C
      held FORWARD
      then .L_10050C
      do_move M_TA_KI_JAP_L
.L_10050C:
      is 128
      do_move_forget M_CAN_KICK, 0x1A00
.L_10051C:
    then .L_10052C
    do_move M_TA_USKI_00
.L_10052C:
    case 1, .L_10056C
    case 2, .L_10054C
    look_again .L_10052C
.L_10054C:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_100488
    do_move M_USKI_TOE_KI
.L_10056C:
    try .L_100590
      held 0
      wait_frame 0x1A2E
      then .L_100594
      do_move M_TA_USKI_PU
.L_100590:
    no_move
.L_100594:
    case 1, .L_1005C4
    case 2, .L_1005B4
    look_again .L_100594
.L_1005B4:
    wait_frame 0x1A2E
    do_move M_TA_PU_USKI
.L_1005C4:
    wait_frame 0x1A2E
    then .L_1005DC
    do_move M_TA_PUNCH_G12
.L_1005DC:
    case 1, .L_100628
    case 2, .L_1005FC
    look_again .L_1005DC
.L_1005FC:
    try .L_100618
      button_held BIT_BACK
      wait_frame 0x1A2E
      do_move M_TA_SUSO_KI
.L_100618:
    wait_frame 0x1A2E
    do_move M_TA_PU_USKI
.L_100628:
    wait_frame 0x1A2E
    then .L_100640
    do_move M_JACKY_PU_11
.L_100640:
    case 2, .L_100654
    look_again .L_100640
.L_100654:
    try .L_100670
      button_held BIT_BACK
      wait_frame 0x1A2E
      do_move M_TA_SUSO_KI
.L_100670:
    try .L_10068C
      held DOWN
      wait_frame 0x1A2E
      do_move M_TS_PU_DSKI
.L_10068C:
    wait_frame 0x1A2E
    do_move M_TA_PU_USKI

    no_move
.L_1006A0:
    or_else .L_100728
      if_throw 22
      try .L_1006D4
        held UP
        then .L_1006C8
        do_move M_DMY_ARM_DRIVE_N, 0xC00
.L_1006C8:
        is 128
        do_action_45
.L_1006D4:
      try .L_1006F0
        held DOWN
        then .L_1006C8
        do_move M_DMY_TOMOENA_N, 0xC00
.L_1006F0:
      try .L_10070C
        button_held BIT_FORWARD
        then .L_1006C8
        do_move M_DMY_JUDO_OG_NA, 0xC00
.L_10070C:
      try .L_100728
        button_held BIT_BACK
        then .L_1006C8
        do_move M_DMY_BUNNAGE_N, 0xC00
.L_100728:
    or_else .L_10073C
      if_status 28
      do_move M_TACKLE_N
.L_10073C:
    try .L_100750
      if_throw 6
      do_move M_HASE_N, 0xC80
.L_100750:
    try .L_100764
      if_throw 7
      do_move M_HASE_SYA_N, 0xC80
.L_100764:
    try .L_1007B4
      try .L_100794
        if_throw 2
        try .L_10078C
          if_flag 1
          do_move M_R_WAKI_N, 0xC08
.L_10078C:
        do_move M_DMY_R_WAKI_N, 0xC08
.L_100794:
      if_throw 4
      try .L_1007AC
        if_flag 1
        do_move M_L_SIHO_N, 0xC04
.L_1007AC:
      do_move M_DMY_L_SIHO_N, 0xC04
.L_1007B4:
    or_else .L_1007C8
      if_mode 0
      goto .L_FFC44
.L_1007C8:
    try .L_100800
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, M_DEF_SY_NAGE_N, 0xC00, 0x40000000
.L_100800:
    try .L_100830
      within 31
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_ARM_DRIVE_N, 0xC00, 0x80000000
.L_100830:
    try .L_10085C
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_JUDO_OG_NA, 0xC00, 0x80000000
.L_10085C:
    try .L_100890
      within 40
      held BACK
      held BACK + DOWN
      held DOWN
      held FORWARD + DOWN
      held FORWARD
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BUNNAGE_N, 0xC00, 0x80000000
.L_100890:
    try .L_1008BC
      within 24
      held BACK
      allow FORWARD, 255
      held FORWARD
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_TA_NG_IP_N, 0xC00, 0x80000000
.L_1008BC:
    try .L_1008E4
      within 10
      held BACK + DOWN
      allow BACK + DOWN, 4
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_TOMOENA_N, 0xC00, 0x80000000
.L_1008E4:
    try .L_100900
      held BACK
      do_throw M_PG_NG_MIS_00, 0x2F00, M_TAIOTOSHI_N, 0xC00, 0x80000000
.L_100900:
    try .L_100914
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_100914:
    try .L_100930
      if_throw 25
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BUTUKE_N, 0xC00, 0x8
.L_100930:
    try .L_10094C
      if_throw 24
      do_throw M_PG_NG_MIS_00, 0x2F00, M_WAL_ELB_N, 0x1E01, 0x8
.L_10094C:
    do_throw M_PG_NG_MIS_00, 0x2F00, M_TKO_FURI_N, 0xC00, 0x80000000
.L_10095C:
    or_else .L_100970
      if_status 28
      do_move M_TA_PU_BODY_03
.L_100970:
    or_else .L_100984
      if_mode 0
      goto .L_FFC44
.L_100984:
    by_stick .L_100994, .L_100994, .L_100994
.L_100994:
    then .L_1009A4
    do_move M_TA_CHOP_UPPER
.L_1009A4:
    case 1, .L_1009B8
    look_again .L_1009A4
.L_1009B8:
    wait_frame 0x1A2E
    do_move M_TA_CHUP_STR

    no_move
.L_1009CC:
    or_else .L_1009E0
      if_status 28
      do_move M_TA_DRAGON_KICK
.L_1009E0:
    or_else .L_100A10
      if_mode 0
      try .L_100A08
        button_held BIT_DOWN
        then .L_100B10
        do_move M_SY_DSKI_00R
.L_100A08:
      goto .L_1001A0
.L_100A10:
    by_stick .L_100A20, .L_100A90, .L_100AF4
.L_100A20:
    try .L_100A4C
      within 16
      if_throw 24
      held FORWARD
      allow BACK, 255
      held BACK
      do_throw M_PG_NG_MIS_00, 0x2F00, M_HIZAW_N, 0x1E01, 0x8
.L_100A4C:
    try .L_100A88
      held FORWARD + DOWN
      follow 3, 10, .L_1002A4
      then .L_100A74
      do_move M_TA_KI_SYO_MID
.L_100A74:
      is 128
      forget_follow
      do_move_forget M_CAN_KICK, 0x1A00
.L_100A88:
    goto .L_100AF4
.L_100A90:
    try .L_100AB8
      if_throw 25
      within 8
      pressed BACK
      within 16
      held 0
      pressed BACK
      do_move M_TOKIO_KABE_NIGE01
.L_100AB8:
    try .L_100AF4
      held BACK
      then .L_100AD4
      do_move M_TA_HIKI_R
.L_100AD4:
      is 2
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_TA_HIKI01_R
.L_100AF4:
    try .L_100CCC
      button_held BIT_DOWN
      then .L_100B10
      do_move M_SY_DSKI_00
.L_100B10:
      case 1, .L_100B30
      case 2, .L_100BFC
      look_again .L_100B10
.L_100B30:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_100B50
      do_move M_SY_DSKI_PU
.L_100B50:
      case 1, .L_100B80
      case 2, .L_100B70
      look_again .L_100B50
.L_100B70:
      wait_frame 0x1A2E
      do_move M_TA_PU_USKI
.L_100B80:
      wait_frame 0x1A2E
      then .L_100B98
      do_move M_JACKY_PU_11
.L_100B98:
      case 1, .L_100BE4
      case 2, .L_100BB8
      look_again .L_100B98
.L_100BB8:
      try .L_100BD4
        button_held BIT_BACK
        wait_frame 0x1A2E
        do_move M_TA_SUSO_KI
.L_100BD4:
      wait_frame 0x1A2E
      do_move M_TA_PU_USKI
.L_100BE4:
      wait_frame 0x1A2E
      then .L_100640
      do_move M_TA_PUNCH_G12
.L_100BFC:
      try .L_100C5C
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 16
        then .L_100C28
        do_move M_SY_DSKI_01
.L_100C28:
        case 2, .L_100C3C
        look_again .L_100C28
.L_100C3C:
        try .L_100C5C
          wait_frame 0x1A2E
          before_frame 0x1A2E
          do_move M_SY_DSKI_02
.L_100C5C:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_100C7C
      do_move M_ST_DSKI_01
.L_100C7C:
      case 2, .L_100C90
      look_again .L_100C7C
.L_100C90:
      try .L_100CB4
        button_held BIT_DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_TA_DSKI_02D
.L_100CB4:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TA_DSKI_02
.L_100CCC:
    then .L_100CDC
    do_move M_TA_DSKI_00
.L_100CDC:
    case 2, .L_100CF0
    look_again .L_100CDC
.L_100CF0:
    try .L_100D14
      held DOWN
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TS_DSKI_01
.L_100D14:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_100D34
    do_move M_TA_DSKI_01
.L_100D34:
    case 2, .L_100D48
    look_again .L_100D34
.L_100D48:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_TA_DSKI_02M
.L_100D60:
    or_else .L_100D74
      if_status 28
      do_move M_TA_DRAGON_KICK
.L_100D74:
    try .L_100DEC
      within 32
      held DOWN
      allow FORWARD + DOWN, 8
      held FORWARD
      held 0
      then .L_100DA0
      do_move M_EX_STEP2
.L_100DA0:
      case 1, .L_100DC0
      case 2, .L_100DDC
      look_again .L_100DA0
.L_100DC0:
      try .L_100DD8
        wait_frame 0x1A2E
        do_move M_SFV_TA_STRAIGHT
.L_100DD8:
      no_move
.L_100DDC:
      wait_frame 0x1A2E
      do_move M_EX_STEP_KICK
.L_100DEC:
    or_else .L_100E00
      if_mode 0
      goto .L_FFC44
.L_100E00:
    try .L_100E4C
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_100E44
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_100E44:
      do_move M_HAZUSI_A2
.L_100E4C:
    try .L_100E6C
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_SKO_DKICK
.L_100E6C:
    try .L_100E88
      then .L_100EB4
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_100E88:
    try .L_100FAC
      then .L_100EB4
      try .L_100EAC
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_100EAC:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_100EB4:
      case 1, .L_100F74
      case 2, .L_100F90
      case 7, .L_100EE0
      look_again .L_100EB4
.L_100EE0:
      try .L_100F30
        if_no_flag 1
        try .L_100F14
          if_no_flag 6
          try .L_100F0C
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_100F0C:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_100F14:
        try .L_100F28
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_100F28:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_100F30:
      try .L_100F58
        if_no_flag 6
        try .L_100F50
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_100F50:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_100F58:
      try .L_100F6C
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_100F6C:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_100F74:
      try .L_100F88
        held FORWARD
        do_after_shift M_GA_STRAIGHT
.L_100F88:
      do_after_shift M_GA_UPPER
.L_100F90:
      try .L_100FA4
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_100FA4:
      do_after_shift M_GA_SKICK
.L_100FAC:
    no_move
.L_100FB0:
    try .L_100FC4
      held BACK
      do_move M_TYOHATU_A_EP
.L_100FC4:
    no_move
.L_100FC8:
    try .L_100FE8
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_100FE8:
    try .L_101008
      pressed BACK
      within 12
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_101008:
    try .L_101030
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_101030:
    held BACK + DOWN
    if_flag 8
    within 12
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_101050:
    try .L_101068
      if_mode 7
      do_move_flags M_DAT_BAHN_MISS, 0x700, 0x28000000
.L_101068:
    then .L_10009C
    do_move_flags M_SJU_PU_SH, 0x700, 0x30000000
.L_10107C:
    try .L_101094
      if_noted 20
      if_action_bit 14
      do_move M_TA_SUSO_KI
.L_101094:
    try .L_1010B0
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_1010B0:
    try .L_1010C8
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_1010C8:
    or_else .L_1010E0
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_1010E0:
    try .L_1010F4
      if_action_bit 14
      do_move M_TA_SUSO_KI
.L_1010F4:
    try .L_10110C
      if_action_bit 15
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_10110C:
    do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_101118:
    do_move_in_air M_SJU_PU_00, 0x700, 0x30000000

    no_move
.L_101128:
    try .L_101140
      button_held BIT_DOWN
      do_move_in_air M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_101140:
    do_move_in_air M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_10114C:
    try .L_101164
      if_mode 7
      do_move_flags M_DAT_VEGA_MISS, 0x700, 0x28000000
.L_101164:
    do_move_flags M_JU_PU_SH, 0x700, 0x10000000

    no_move
.L_101174:
    try .L_1012A8
      if_not_noted 11
      try .L_1011E8
        if_no_flag 30
        try .L_1011C0
          if_no_mode 0
          within 24
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          allow BACK + DOWN, 255
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          do_move M_HAZUSI_AIR, 0x700
.L_1011C0:
        within 24
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        allow BACK + DOWN, 255
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        do_move M_DMY_HAZUSI_AIR, 0x700
.L_1011E8:
      no_move
.L_1011EC:
      do_move_flags M_JU_KI_START, 0x700, 0x0
.L_1011F8:
      try .L_1012A8
        if_not_noted 11
        do_move_in_air M_SJU_PU_SH, 0x700, 0x10000000

        no_move
.L_101214:
        try .L_1012A8
          if_not_noted 11
          try .L_101238
            button_held BIT_BACK
            do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_101238:
          try .L_101250
            button_held BIT_FORWARD
            do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_101250:
          try .L_101268
            button_held BIT_DOWN
            do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_101268:
          try .L_10127C
            do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_10127C:
          try .L_101294
            button_held BIT_DOWN
            do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_101294:
          try .L_1012A8
            do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_1012A8:
    no_move
.L_1012AC:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_1012BC:
    try .L_1012E0
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_1012E0:
    try .L_101304
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_101304:
    try .L_101318
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_101318:
    try .L_10132C
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_10132C:
    try .L_101340
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_101340:
    try .L_101354
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_101354:
    try .L_101368
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_101368:
    try .L_10137C
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_10137C:
    try .L_101390
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_101390:
    try .L_1013A4
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_1013A4:
    do_move_side 0, 0x1D80
.L_1013AC:
    try .L_1013C0
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_1013C0:
    try .L_1013D4
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_1013D4:
    try .L_1013E8
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_1013E8:
    try .L_1013FC
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_1013FC:
    do_move_side 0, 0x1D40
.L_101404:
    try .L_101418
      if_answer 6
      goto .L_101428
.L_101418:
    no_move
.L_10141C:
    try .L_101554
      if_answer 5
.L_101428:
      or_else .L_101550
        if_no_answer 0
        try .L_101458
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_101458:
        try .L_101480
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_101480:
        try .L_10149C
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_10149C:
        try .L_1014C0
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_1014C0:
        try .L_1014E8
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_1014E8:
        try .L_101504
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_101504:
        try .L_101520
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_101520:
        try .L_10153C
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_10153C:
        try .L_101550
          held_now 0
          if_answer 30
          do_answer
.L_101550:
      no_move
.L_101554:
    no_move

# CHARLIE
entry   charlie_command_script
    case 1, .L_1017B4
    case 2, .L_101BE8
    case 3, .L_102258
    case 5, .L_101FC4
    case 6, .L_1023AC
    case 7, .L_102434
    case 0, .L_102624
    case 8, .L_10260C
    case 0x101, .L_102A28
    case 0x102, .L_10294C
    case 0x103, .L_102A88
    case 0x105, .L_102A90
    case 0x106, .L_10294C
    case 0x107, .L_102AB0
    case 0x100, .L_102BF4
    case 0x20001, .L_1026D8
    case 0x20002, .L_102704
    case 0x40001, .L_102790
    case 0x40002, .L_102794
    case 0x10001, .L_1027B8
    case 0x10002, .L_1027E0
    case 0x30001, .L_1027EC
    case 0x30002, .L_102808
    case 0x20005, .L_1026D8
    case 0x20006, .L_102704
    case 0x40005, .L_102790
    case 0x40006, .L_102794
    case 0x10005, .L_1027B8
    case 0x10006, .L_1027E0
    case 0x30005, .L_1027EC
    case 0x30006, .L_102808
    case 0x20003, .L_1026D8
    case 0x40003, .L_102790
    case 0x10003, .L_1027B8
    case 0x30003, .L_1027EC
    case 0x20007, .L_1026D8
    case 0x40007, .L_102790
    case 0x10007, .L_1027B8
    case 0x30007, .L_1028A0
    case 0x50005, .L_102DE8
    case 0x50007, .L_102E00
    case 0x90007, .L_102CA0
    case 0xa0000, .L_102D90
    case 0x60001, .L_1017B4
    case 0x60002, .L_101BE8
    case 0x60003, .L_102258
    case 0x60005, .L_101FC4
    case 0x60006, .L_1023AC
    case 0x60007, .L_102434
    case 0x30000, .L_10293C
    no_move
.L_1017B4:
    or_else .L_1017C8
      if_status 28
      do_move M_TA_PU_BODY_03
.L_1017C8:
    or_else .L_1017F8
      if_mode 0
.L_1017D4:
      try .L_1017E8
        held DOWN
        do_move M_SY_RPU
.L_1017E8:
      then .L_101828
      do_move M_MUE_REV_ELBO
.L_1017F8:
    by_stick .L_101808, .L_101934, .L_101A48
.L_101808:
    try .L_1018C8
      within 6
      pressed FORWARD
      then .L_101828
      do_move M_MUE_TEE_SOOK
.L_101828:
      case 1, .L_10183C
      look_again .L_101828
.L_10183C:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      then .L_10185C
      do_move M_MUE_TEE_TEE
.L_10185C:
      case 2, .L_101870
      look_again .L_10185C
.L_101870:
      try .L_101894
        button_held BIT_FORWARD
        wait_frame 0x1A2E
        before_frame 0x1A2E, 10
        do_move M_TEE_TEE_DROP
.L_101894:
      try .L_1018B8
        button_held BIT_BACK
        wait_frame 0x1A2E
        before_frame 0x1A2E, 10
        do_move M_TEE_TEE_DROP_R
.L_1018B8:
      wait_frame 0x1A2E
      do_move M_MUE_TEE_TEE_HIZA
.L_1018C8:
    try .L_101910
      held FORWARD + DOWN
      then .L_1018E4
      do_move M_CHA_UPPER
.L_1018E4:
      case 2, .L_1018F8
      look_again .L_1018E4
.L_1018F8:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      do_move M_CHA_UPPER_KICK
.L_101910:
    try .L_10192C
      held FORWARD
      then .L_101A80
      do_move M_MUE_RP
.L_10192C:
    goto .L_101A48
.L_101934:
    try .L_101A48
      button_free BIT_DOWN
      held BACK
      then .L_101960
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_UPPER
.L_101960:
      case 1, .L_10198C
      case 2, .L_1019C4
      case 7, .L_1019FC
      look_again .L_101960
.L_10198C:
      try .L_1019C0
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_101960
        count_hit 0x6076
        do_move M_TA_GU_UPPER
.L_1019C0:
      no_move
.L_1019C4:
      try .L_1019F8
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_101960
        count_hit 0x6076
        do_move M_TA_GU_HIZA
.L_1019F8:
      no_move
.L_1019FC:
      try .L_101A44
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_102524
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_101A44:
      no_move
.L_101A48:
    try .L_101A5C
      button_held BIT_DOWN
      do_move M_SY_PU_SYO_L_2
.L_101A5C:
    try .L_101A70
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_101A70:
    then .L_101A80
    do_move M_CHA_PUNCH_00
.L_101A80:
    case 1, .L_101A94
    look_again .L_101A80
.L_101A94:
    try .L_101AC0
      held FORWARD
      wait_frame 0x1A2E
      before_frame 0x1A2E, 3
      then .L_101B04
      do_move M_MUE_RPLF
.L_101AC0:
    try .L_101AEC
      held FORWARD
      wait_frame 0x1A2E, 4
      before_frame 0x1A2E, 14
      then .L_101B04
      do_move M_DI_MUE_RPLF
.L_101AEC:
    wait_frame 0x1A2E
    then .L_101B88
    do_move M_CHA_PUNCH_10
.L_101B04:
    case 1, .L_101B24
    case 7, .L_101B44
    look_again .L_101B04
.L_101B24:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 1
    then .L_101B5C
    do_move M_MUE_RPLFRU
.L_101B44:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 1
    do_move M_MUE_RPLF_CANCEL
.L_101B5C:
    case 2, .L_101B70
    look_again .L_101B5C
.L_101B70:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 1
    do_move M_MUE_RPLFRUKA
.L_101B88:
    case 1, .L_101B9C
    look_again .L_101B88
.L_101B9C:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 10
    then .L_101BBC
    do_move M_CHA_PUNCH_20
.L_101BBC:
    case 2, .L_101BD0
    look_again .L_101BBC
.L_101BD0:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 10
    do_move M_CHA_PPPK
.L_101BE8:
    or_else .L_101C80
      if_mode 7
      try .L_101C80
        within 6
        button_held BIT_DOWN
        held 0
        then .L_101C18
        do_move M_DOWN_LK_EP, 0x1F00
.L_101C18:
        case 2, .L_101C2C
        look_again .L_101C18
.L_101C2C:
        if_mode 7
        wait_frame 0x1A2E
        before_frame 0x1A2E, 10
        then .L_101C50
        do_move M_DOWN_LKRK_EP, 0x1F00
.L_101C50:
        case 2, .L_101C64
        look_again .L_101C50
.L_101C64:
        if_mode 7
        wait_frame 0x1A2E, 2
        before_frame 0x1A2E, 7
        do_move M_DOWN_LKRKMS_EP, 0x1F00
.L_101C80:
    or_else .L_101CA8
      if_status 28
      try .L_101CA0
        button_held BIT_DOWN
        do_move M_B_SLIDING
.L_101CA0:
      do_move M_TA_KI_HIZA_RUN
.L_101CA8:
    or_else .L_101D04
      if_mode 0
.L_101CB4:
      try .L_101CC8
        button_held BIT_DOWN
        do_move M_SY_RKI_00
.L_101CC8:
      then .L_101CD8
      do_move M_MUE_REV_HIZA
.L_101CD8:
      case 2, .L_101CEC
      look_again .L_101CD8
.L_101CEC:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      do_move M_MUE_REV_HIZA_HIZA
.L_101D04:
    by_stick .L_101D14, .L_101E2C, .L_101EC8
.L_101D14:
    from_frame 1
    try .L_101D38
      within 32
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      do_move M_TA_SKI_HI2_DK
.L_101D38:
    try .L_101D4C
      held FORWARD
      do_move M_MUE_MAEK
.L_101D4C:
    from_frame 0
    try .L_101E24
      held FORWARD + DOWN
      then .L_101D6C
      do_move M_INSIDE_MIDDLE
.L_101D6C:
      case 2, .L_101D80
      look_again .L_101D6C
.L_101D80:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_101DA0
      do_move M_INSIDE_MDL_HI
.L_101DA0:
      case 1, .L_101DC0
      case 2, .L_101DD8
      look_again .L_101DA0
.L_101DC0:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      do_move M_TOE_TOE_ELBO
.L_101DD8:
      try .L_101DFC
        button_held BIT_DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_INSIDE_MDL_HI_LO
.L_101DFC:
      try .L_101E20
        button_held BIT_DOWN
        wait_frame 0x1A2E, 30
        before_frame 0x1A2E, 30
        do_move M_INSIDE_MDL_HI_LO2
.L_101E20:
      no_move
.L_101E24:
    goto .L_101EC8
.L_101E2C:
    try .L_101E9C
      held BACK + DOWN
      then .L_101E54
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAS_LOW_SPKI
.L_101E54:
      case 2, .L_101E68
      look_again .L_101E54
.L_101E68:
      try .L_101E98
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_101E54
        count_hit 0x6076
        do_move M_GAS_LOW_SPKI
.L_101E98:
      no_move
.L_101E9C:
    try .L_101EC8
      button_free BIT_DOWN
      held BACK
      then .L_101960
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_HIZA
.L_101EC8:
    try .L_101EEC
      within 32
      held DOWN
      allow UP, 255
      held UP
      held 0
      do_move M_KICK_NERI
.L_101EEC:
    try .L_101F34
      button_held BIT_DOWN
      then .L_101F08
      do_move M_MUE_LOWKICK
.L_101F08:
      case 2, .L_101F1C
      look_again .L_101F08
.L_101F1C:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_MUE_LOW_HI
.L_101F34:
    try .L_101F90
      if_flag 8
      then .L_101F50
      do_move M_KICK_TOE_00
.L_101F50:
      case 6, .L_101F6C
      case 128, .L_101F88
      no_move
.L_101F6C:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      forget_follow
      do_move M_KICK_CHAGI
.L_101F88:
      do_move_forget M_CAN_TOE_KICK, 0x1A00
.L_101F90:
    then .L_101FA0
    do_move M_CHA_HIZA_S
.L_101FA0:
    case 2, .L_101FB4
    look_again .L_101FA0
.L_101FB4:
    wait_frame 0x1A2E
    do_move M_CHA_KK
.L_101FC4:
    or_else .L_10204C
      if_throw 22
      try .L_101FF8
        held UP
        then .L_101FEC
        do_move M_DMY_CHARRY_TOMOE_N, 0xC00
.L_101FEC:
        is 128
        do_action_45
.L_101FF8:
      try .L_102014
        held DOWN
        then .L_101FEC
        do_move M_DMY_ROLL_DDT_N, 0xC00
.L_102014:
      try .L_102030
        button_held BIT_FORWARD
        then .L_101FEC
        do_move M_DMY_BRAIN_BOM_N, 0xC00
.L_102030:
      try .L_10204C
        button_held BIT_BACK
        then .L_101FEC
        do_move M_DMY_TURN_BOM_N, 0xC00
.L_10204C:
    or_else .L_102060
      if_status 28
      do_move M_TACKLE_N
.L_102060:
    try .L_102074
      if_throw 6
      do_move M_HASE_N, 0xC80
.L_102074:
    try .L_102088
      if_throw 7
      do_move M_HASE_SYA_N, 0xC80
.L_102088:
    try .L_1020D8
      try .L_1020B8
        if_throw 2
        try .L_1020B0
          if_flag 1
          do_move M_R_KUBIKUBI_N, 0xC08
.L_1020B0:
        do_move M_DMY_R_KUBIKUBI_N, 0xC08
.L_1020B8:
      if_throw 4
      try .L_1020D0
        if_flag 1
        do_move M_L_HIJI_N, 0xC04
.L_1020D0:
      do_move M_DMY_L_HIJI_N, 0xC04
.L_1020D8:
    or_else .L_1020EC
      if_mode 0
      goto .L_1017D4
.L_1020EC:
    try .L_102158
      within 31
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      then .L_10212C
      do_throw M_PKG_NG_MIS_00, 0x2F00, M_CR_FLY_N, 0xC00, 0x40000000
.L_10212C:
      is 7
      load_w 0x2330
      is 1
      wait_frame 0x1A2C
      before_frame 0x1A2C
      do_move M_C_BRIDGE_N, 0xC00
.L_102158:
    try .L_10218C
      within 40
      held BACK
      held BACK + DOWN
      held DOWN
      held FORWARD + DOWN
      held FORWARD
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_CHARRY_TOMOE_N, 0xC00, 0x80000000
.L_10218C:
    try .L_1021AC
      within 6
      pressed BACK
      do_throw M_PG_NG_MIS_00, 0x2F00, M_TURN_BOM_N, 0xC00, 0x80000000
.L_1021AC:
    try .L_1021CC
      within 6
      pressed DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_ROLL_DDT_N, 0xC00, 0x80000000
.L_1021CC:
    try .L_1021FC
      within 20
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      allow BACK + DOWN, 4
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BRAIN_BOM_N, 0xC00, 0x80000000
.L_1021FC:
    try .L_102210
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_102210:
    try .L_10222C
      if_throw 25
      do_throw M_PG_NG_MIS_00, 0x2F00, M_B_TSUBUSI_N, 0x1E02, 0x8
.L_10222C:
    try .L_102248
      if_throw 24
      do_throw M_PG_NG_MIS_00, 0x2F00, M_SHOL_WAL_N, 0x1E01, 0x8
.L_102248:
    do_throw M_PG_NG_MIS_00, 0x2F00, M_TENAG_N, 0xC00, 0x80000000
.L_102258:
    or_else .L_10226C
      if_status 28
      do_move M_TA_PU_BODY_03
.L_10226C:
    or_else .L_102280
      if_mode 0
      goto .L_1017D4
.L_102280:
    try .L_102294
      held BACK
      do_move M_MUE_GAI_P
.L_102294:
    try .L_1022EC
      button_held BIT_DOWN
      then .L_1022B0
      do_move M_MUE_WILD_FOOK
.L_1022B0:
      case 2, .L_1022C4
      look_again .L_1022B0
.L_1022C4:
      try .L_1022E8
        button_held BIT_DOWN
        wait_frame 0x1A2E, 13
        before_frame 0x1A2E, 25
        do_move M_MUE_WILD_FOOK_LK
.L_1022E8:
      no_move
.L_1022EC:
    then .L_1022FC
    do_move M_FURIMAWA
.L_1022FC:
    case 1, .L_10231C
    case 3, .L_10231C
    look_again .L_1022FC
.L_10231C:
    wait_frame 0x1A2E, 8
    before_frame 0x1A2E, 18
    then .L_10233C
    do_move M_FURIMAWA_WALK, 0x2800
.L_10233C:
    case 64, .L_102350
    look_again .L_10233C
.L_102350:
    try .L_10237C
      history_least 0x8, 0
      history_bit 31
      wait_frame 0x1A2C, -86
      before_frame 0x1A2C, -20
      do_move M_FURI_FURIMAWA
.L_10237C:
    try .L_1023A8
      history_least 0xA, 0
      history_bit 30
      wait_frame 0x1A2C, -86
      before_frame 0x1A2C, -20
      do_move M_FURI_FURIMAWA
.L_1023A8:
    no_move
.L_1023AC:
    or_else .L_1023D4
      if_status 28
      try .L_1023CC
        button_held BIT_DOWN
        do_move M_B_SLIDING
.L_1023CC:
      do_move M_TA_KI_HIZA_RUN
.L_1023D4:
    or_else .L_1023E8
      if_mode 0
      goto .L_101CB4
.L_1023E8:
    try .L_1023FC
      held BACK + DOWN
      do_move M_CHARRY_SAMMER2_ANC
.L_1023FC:
    try .L_102410
      held BACK
      do_move M_CHARRY_SAMMER
.L_102410:
    try .L_10242C
      button_held BIT_DOWN
      then .L_101F08
      do_move M_MUE_LOWKICK
.L_10242C:
    do_move M_CHA_HIZA
.L_102434:
    or_else .L_10245C
      if_status 28
      try .L_102454
        button_held BIT_DOWN
        do_move M_B_SLIDING
.L_102454:
      do_move M_TA_KI_HIZA_RUN
.L_10245C:
    or_else .L_102470
      if_mode 0
      goto .L_1017D4
.L_102470:
    try .L_1024BC
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_1024B4
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_1024B4:
      do_move M_HAZUSI_A2
.L_1024BC:
    try .L_1024DC
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_SUPERMAN
.L_1024DC:
    try .L_1024F8
      then .L_102524
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_1024F8:
    try .L_102608
      then .L_102524
      try .L_10251C
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_10251C:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_102524:
      case 1, .L_1025E4
      case 2, .L_1025EC
      case 7, .L_102550
      look_again .L_102524
.L_102550:
      try .L_1025A0
        if_no_flag 1
        try .L_102584
          if_no_flag 6
          try .L_10257C
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_10257C:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_102584:
        try .L_102598
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_102598:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_1025A0:
      try .L_1025C8
        if_no_flag 6
        try .L_1025C0
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_1025C0:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_1025C8:
      try .L_1025DC
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_1025DC:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_1025E4:
      do_after_shift M_GA_UPPER
.L_1025EC:
      try .L_102600
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_102600:
      do_after_shift M_GA_HIZA_MID
.L_102608:
    no_move
.L_10260C:
    try .L_102620
      held BACK
      do_move M_TYOHATU_M
.L_102620:
    no_move
.L_102624:
    try .L_102644
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_102644:
    try .L_102664
      pressed BACK
      within 12
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_102664:
    try .L_10268C
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_10268C:
    try .L_1026B4
      held BACK + DOWN
      if_flag 8
      within 12
      button_free BIT_FORWARD
      button_free BIT_BACK
      held BACK + DOWN
      do_move_keep 0, 0x1300
.L_1026B4:
    try .L_1026D4
      pressed DOWN
      within 12
      held 0
      pressed DOWN
      do_move M_BIKE_RIDE
.L_1026D4:
    no_move
.L_1026D8:
    try .L_1026F0
      if_mode 7
      do_move_flags M_SENTONE, 0x700, 0x28000000
.L_1026F0:
    then .L_101A80
    do_move_flags M_SJU_PU_SH, 0x700, 0x30000000
.L_102704:
    or_else .L_10271C
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_10271C:
    try .L_102788
      if_action_bit 14
      then .L_102738
      do_move M_SAMMER_RIDE
.L_102738:
      case 2, .L_102758
      case 6, .L_102770
      look_again .L_102738
.L_102758:
      wait_frame 0x1A2E, 2
      before_frame 0x1A2E, 2
      do_move M_SAMMER_RIDEB
.L_102770:
      wait_frame 0x1A2E, 2
      before_frame 0x1A2E, 2
      do_move M_SAMMER_RIDEC
.L_102788:
    do_move M_TA_ROLL_NERI_S
.L_102790:
    no_move
.L_102794:
    try .L_1027AC
      button_held BIT_DOWN
      do_move_in_air M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_1027AC:
    do_move_in_air M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_1027B8:
    try .L_1027D0
      if_mode 7
      do_move_flags M_SENTONE, 0x700, 0x28000000
.L_1027D0:
    do_move_flags M_JU_PU_SH, 0x700, 0x10000000

    no_move
.L_1027E0:
    do_move_flags M_JU_KI_START, 0x700, 0x0
.L_1027EC:
    try .L_102804
      if_not_noted 11
      do_move_in_air M_SJU_PU_SH, 0x700, 0x10000000
.L_102804:
    no_move
.L_102808:
    try .L_10289C
      if_not_noted 11
      try .L_10282C
        button_held BIT_BACK
        do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_10282C:
      try .L_102844
        button_held BIT_FORWARD
        do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_102844:
      try .L_10285C
        button_held BIT_DOWN
        do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_10285C:
      try .L_102870
        do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_102870:
      try .L_102888
        button_held BIT_DOWN
        do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_102888:
      try .L_10289C
        do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_10289C:
    no_move
.L_1028A0:
    try .L_102938
      if_not_noted 11
      try .L_102914
        if_no_flag 30
        try .L_1028EC
          if_no_mode 0
          within 24
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          allow BACK + DOWN, 255
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          do_move M_HAZUSI_AIR, 0x700
.L_1028EC:
        within 24
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        allow BACK + DOWN, 255
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        do_move M_DMY_HAZUSI_AIR, 0x700
.L_102914:
      try .L_10292C
        if_throw 16
        held BACK
        do_move 18111, 0x2200
.L_10292C:
      do_move_in_air M_SJU_PU_SH, 0x700, 0x0
.L_102938:
    no_move
.L_10293C:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_10294C:
    or_else .L_1029AC
      if_mode 0
      try .L_1029AC
        held FORWARD
        then .L_102974
        do_move M_RIDE_B_MK
.L_102974:
        case 0x102, .L_102988
        look_again .L_102974
.L_102988:
        try .L_1029A8
          wait_frame 0x1A2E
          before_frame 0x1A2E
          do_move M_RIDE_B_MKMK
.L_1029A8:
        no_move
.L_1029AC:
    try .L_1029C0
      held FORWARD
      do_move M_L_F_JUMP_KICK
.L_1029C0:
    try .L_1029D4
      held BACK
      do_move M_L_B_JUMP_KICK
.L_1029D4:
    then .L_1029E4
    do_move M_WHELEE_SAMMER, 0x2800
.L_1029E4:
    case 64, .L_1029F8
    look_again .L_1029E4
.L_1029F8:
    try .L_102A24
      history_least 0xA, 0
      history_bit 30
      wait_frame 0x1A2C, -54
      before_frame 0x1A2C, -10
      do_move M_WHELEE_SAMMER2
.L_102A24:
    no_move
.L_102A28:
    try .L_102A40
      if_mode 7
      if_status 28
      do_move M_B_HIKI_AO
.L_102A40:
    try .L_102A58
      within 6
      pressed FORWARD
      do_move M_JUMP_FAN
.L_102A58:
    try .L_102A6C
      held FORWARD + DOWN
      do_move M_HOLDING_HAMMER
.L_102A6C:
    try .L_102A80
      button_held BIT_DOWN
      do_move M_THIRTY_SIXTY_01
.L_102A80:
    do_move M_RIDE_LP
.L_102A88:
    do_move M_BIKE_ATTACK
.L_102A90:
    try .L_102AA8
      if_throw 24
      if_throw 28
      do_move M_CHA_WALL_N, 0xC00
.L_102AA8:
    do_move M_B_L_JUMP
.L_102AB0:
    try .L_102AC4
      held BACK + DOWN
      do_move M_RIDE_OFF
.L_102AC4:
    try .L_102AD8
      button_held BIT_DOWN
      do_move M_HOLD_TA_SY_TA
.L_102AD8:
    then .L_102AE8
    do_move M_BACK_TURN_RIDE
.L_102AE8:
    case 0x101, .L_102B14
    case 0x102, .L_102B90
    case 0x106, .L_102B90
    look_again .L_102AE8
.L_102B14:
    try .L_102B74
      button_held BIT_FORWARD
      wait_frame 0x1A2E
      before_frame 0x1A2E, 30
      then .L_102B40
      do_move M_SPIRING_BIKE
.L_102B40:
      case 1, .L_102B54
      look_again .L_102B40
.L_102B54:
      wait_frame 0x1A2E, 3
      before_frame 0x1A2E, 6
      then .L_1022FC
      do_move M_SPIRING_FURIMAWA
.L_102B74:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 30
    do_move M_ROLLER

    no_move
.L_102B90:
    try .L_102BB4
      held BACK + UP
      wait_frame 0x1A2E
      before_frame 0x1A2E, 30
      do_move M_BACK_TRICK2
.L_102BB4:
    try .L_102BD8
      button_held BIT_DOWN
      wait_frame 0x1A2E
      before_frame 0x1A2E, 30
      do_move M_BACK_RIDE_LK
.L_102BD8:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 30
    do_move M_AIRPLANE_KICK

    no_move
.L_102BF4:
    try .L_102C08
      held FORWARD + UP
      do_move M_L_F_JUMP
.L_102C08:
    try .L_102C1C
      held BACK + UP
      do_move M_L_B_JUMP
.L_102C1C:
    try .L_102C30
      held UP
      do_move M_B_L_JUMP
.L_102C30:
    try .L_102C54
      within 12
      pressed DOWN
      within 20
      held 0
      pressed DOWN
      do_move M_RIDE_OFF
.L_102C54:
    try .L_102C74
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move 0, 0x32A1
.L_102C74:
    try .L_102C94
      pressed BACK
      within 24
      held 0
      pressed BACK
      do_move 0, 0x32A3
.L_102C94:
    no_move

    do_move M_RIDE_OFF
.L_102CA0:
    try .L_102CC4
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_102CC4:
    try .L_102CE8
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_102CE8:
    try .L_102CFC
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_102CFC:
    try .L_102D10
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_102D10:
    try .L_102D24
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_102D24:
    try .L_102D38
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_102D38:
    try .L_102D4C
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_102D4C:
    try .L_102D60
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_102D60:
    try .L_102D74
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_102D74:
    try .L_102D88
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_102D88:
    do_move_side 0, 0x1D80
.L_102D90:
    try .L_102DA4
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_102DA4:
    try .L_102DB8
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_102DB8:
    try .L_102DCC
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_102DCC:
    try .L_102DE0
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_102DE0:
    do_move_side 0, 0x1D40
.L_102DE8:
    try .L_102DFC
      if_answer 6
      goto .L_102E0C
.L_102DFC:
    no_move
.L_102E00:
    try .L_102F38
      if_answer 5
.L_102E0C:
      or_else .L_102F34
        if_no_answer 0
        try .L_102E3C
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_102E3C:
        try .L_102E64
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_102E64:
        try .L_102E80
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_102E80:
        try .L_102EA4
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_102EA4:
        try .L_102ECC
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_102ECC:
        try .L_102EE8
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_102EE8:
        try .L_102F04
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_102F04:
        try .L_102F20
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_102F20:
        try .L_102F34
          held_now 0
          if_answer 30
          do_answer
.L_102F34:
      no_move
.L_102F38:
    no_move

# DELSOL
entry   delsol_command_script
    case 1, .L_103144
    case 2, .L_103688
    case 3, .L_103E1C
    case 5, .L_103928
    case 6, .L_103F10
    case 7, .L_1040F8
    case 0, .L_1042E8
    case 8, .L_1042D0
    case 0x20001, .L_104390
    case 0x20002, .L_1043D8
    case 0x40001, .L_104498
    case 0x40002, .L_1044A8
    case 0x10001, .L_1044CC
    case 0x10002, .L_1044F4
    case 0x30001, .L_104500
    case 0x30002, .L_104580
    case 0x20005, .L_104390
    case 0x20006, .L_104438
    case 0x40005, .L_104498
    case 0x40006, .L_1044A8
    case 0x10005, .L_1044CC
    case 0x10006, .L_1044F4
    case 0x30005, .L_104500
    case 0x30006, .L_104580
    case 0x20003, .L_104390
    case 0x40003, .L_104498
    case 0x10003, .L_1044CC
    case 0x30003, .L_104500
    case 0x20007, .L_104390
    case 0x40007, .L_104498
    case 0x10007, .L_1044CC
    case 0x30007, .L_104618
    case 0x50005, .L_10480C
    case 0x50007, .L_104824
    case 0x90007, .L_1046C4
    case 0xa0000, .L_1047B4
    case 0x60001, .L_103144
    case 0x60002, .L_103688
    case 0x60003, .L_103E1C
    case 0x60005, .L_103928
    case 0x60006, .L_103F10
    case 0x60007, .L_1040F8
    case 0x30000, .L_1046B4
    no_move
.L_103144:
    or_else .L_103158
      if_status 28
      do_move M_TA_PU_BODY_03
.L_103158:
    or_else .L_1031C8
      if_mode 0
.L_103164:
      try .L_103178
        held DOWN
        do_move M_SY_RPU
.L_103178:
      then .L_103188
      do_move M_RPU_00
.L_103188:
      case 1, .L_10319C
      look_again .L_103188
.L_10319C:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_103598
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_01
.L_1031C8:
    by_stick .L_1031D8, .L_103348, .L_1034B8
.L_1031D8:
    try .L_103250
      within 40
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      held 0
      then .L_10320C
      do_move M_TAIYO_KEN, 0x2800
.L_10320C:
      case 64, .L_103220
      look_again .L_10320C
.L_103220:
      try .L_10324C
        history_least 0x8, 0
        history_bit 31
        wait_frame 0x1A2C, -42
        before_frame 0x1A2C, -21
        do_move M_TAIYO_KEN50
.L_10324C:
      no_move
.L_103250:
    try .L_1032AC
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      then .L_10327C
      do_move M_SOL_TURN
.L_10327C:
      case 1, .L_103290
      look_again .L_10327C
.L_103290:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 10
      do_move_flags M_MOONTWIST_EP, 0x700, 0x28000000
.L_1032AC:
    try .L_1032C0
      held FORWARD + DOWN
      do_move M_TA_GUI_UPPER
.L_1032C0:
    try .L_103340
      within 6
      pressed FORWARD
      then .L_1032E0
      do_move M_SLIP_ELBO
.L_1032E0:
      case 1, .L_1032F4
      look_again .L_1032E0
.L_1032F4:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      then .L_103314
      do_move M_SLIP_ELBO_ELBO
.L_103314:
      case 1, .L_103328
      look_again .L_103314
.L_103328:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_SLIP_ELBO_ELBO_DP
.L_103340:
    goto .L_1034B8
.L_103348:
    try .L_1033E8
      if_throw 25
      within 8
      pressed BACK
      within 16
      held 0
      pressed BACK
      then .L_103378
      do_move M_SPIDER
.L_103378:
      case 1, .L_103398
      case 2, .L_1033C0
      look_again .L_103378
.L_103398:
      try .L_1033BC
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move_flags M_SPIDER_DIVE, 0x700, 0x28000000
.L_1033BC:
      no_move
.L_1033C0:
      try .L_1033E4
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move_flags M_SPIDER_MISSILE, 0x700, 0x28000000
.L_1033E4:
      no_move
.L_1033E8:
    try .L_1034B8
      button_free BIT_DOWN
      held BACK
      then .L_103414
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_DEL_TA_GU_STRAIGHT
.L_103414:
      case 1, .L_103434
      case 7, .L_10346C
      look_again .L_103414
.L_103434:
      try .L_103468
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_103414
        count_hit 0x6076
        do_move M_TA_GU_STRAIGHT
.L_103468:
      no_move
.L_10346C:
      try .L_1034B4
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_1041D4
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_1034B4:
      no_move
.L_1034B8:
    try .L_1034D4
      if_mode 7
      within 8
      pressed DOWN
      do_move M_DOWN_ELBO
.L_1034D4:
    try .L_1034E8
      button_held BIT_DOWN
      do_move M_SY_PU_SYO_L_2
.L_1034E8:
    try .L_1034FC
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_1034FC:
    try .L_103528
      nearer_than 1.3
      then .L_103598
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_00
.L_103528:
    try .L_103550
      held FORWARD
      then .L_103598
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_02
.L_103550:
    try .L_10357C
      farther_than 2.0
      then .L_103598
      follow_throw 0x1, 0x2C
      do_move M_TA_PUNCH_02
.L_10357C:
    then .L_103598
    follow_throw 0x1, 0x2C
    do_move M_TA_PUNCH_01
.L_103598:
    case 1, .L_103604
    case 2, .L_1035B8
    look_again .L_103598
.L_1035B8:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    then .L_1035D8
    do_move M_PK
.L_1035D8:
    case 1, .L_1035EC
    look_again .L_1035D8
.L_1035EC:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_TA_KI_UPPER
.L_103604:
    wait_frame 0x1A2E
    then .L_10361C
    do_move M_MAH_PP
.L_10361C:
    case 1, .L_10363C
    case 2, .L_103670
    look_again .L_10361C
.L_10363C:
    try .L_103660
      held FORWARD
      wait_frame 0x1A2E, 8
      before_frame 0x1A2E, 8
      do_move M_TA_PU_BODY_03
.L_103660:
    wait_frame 0x1A2E
    do_move M_BM_BB_UPPER
.L_103670:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_TA_2PUKI_00
.L_103688:
    or_else .L_1036B0
      if_mode 7
      try .L_1036B0
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_DAT_ONIFUMI, 0x1F00
.L_1036B0:
    or_else .L_1036D8
      if_status 28
      try .L_1036D0
        button_held BIT_DOWN
        do_move M_DEL_SLIDING_00
.L_1036D0:
      do_move M_TA_KI_HIZA_RUN
.L_1036D8:
    or_else .L_103710
      if_mode 0
.L_1036E4:
      try .L_1036F8
        button_held BIT_DOWN
        do_move M_REV_LK
.L_1036F8:
      try .L_103710
        then .L_1038D0
        do_move M_REV_HK
.L_103710:
    by_stick .L_103720, .L_103784, .L_1037F4
.L_103720:
    from_frame 1
    from_frame 0
    try .L_10377C
      held FORWARD + DOWN
      then .L_103744
      do_move M_TA_SKI_MID_BM
.L_103744:
      case 2, .L_103758
      look_again .L_103744
.L_103758:
      try .L_103778
        wait_frame 0x1A2E, 8
        before_frame 0x1A2E, 8
        do_move M_TA_SKI_HI_BM2
.L_103778:
      no_move
.L_10377C:
    goto .L_1037F4
.L_103784:
    try .L_1037F4
      held BACK + DOWN
      then .L_1037AC
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_DEL_GAS_LOW_SPKI
.L_1037AC:
      case 2, .L_1037C0
      look_again .L_1037AC
.L_1037C0:
      try .L_1037F0
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_1037AC
        count_hit 0x6076
        do_move M_GAS_LOW_SPKI
.L_1037F0:
      no_move
.L_1037F4:
    try .L_10383C
      button_held BIT_DOWN
      then .L_103810
      do_move M_SY_KI_SYO_L
.L_103810:
      case 2, .L_103824
      look_again .L_103810
.L_103824:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_LOW_HIKICK
.L_10383C:
    try .L_1038C0
      held FORWARD
      follow 1, 10, .L_10385C
      do_move M_ASTEKA_KIC_EP
.L_10385C:
      case 5, .L_103870
      forget_follow
      no_move
.L_103870:
      try .L_1038B8
        within 20
        pressed BACK
        allow FORWARD, 255
        held FORWARD
        held 0
        wait_frame 0x1A2E
        before_frame 0x1A2E, 8
        forget_follow
        load_foe_w 0x6C
        case_bits 0x80A0000, .L_1038B8
        do_move M_ASTEKA_DRV_N_EP, 0xC00
.L_1038B8:
      forget_follow
      no_move
.L_1038C0:
    then .L_1038D0
    do_move M_TA_KI_SYO_L
.L_1038D0:
    case 1, .L_1038F0
    case 2, .L_103910
    look_again .L_1038D0
.L_1038F0:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    then .L_103598
    do_move M_SA_HKI_STP
.L_103910:
    wait_frame 0x1A2E
    before_frame 0x1A2E
    do_move M_HIKI_MDKI01
.L_103928:
    or_else .L_1039B0
      if_throw 22
      try .L_10395C
        held UP
        then .L_103950
        do_move M_DMY_DEATH_F_04_N, 0xC00
.L_103950:
        is 128
        do_action_45
.L_10395C:
      try .L_103978
        held DOWN
        then .L_103950
        do_move M_DMY_V_BRAIN_N, 0xC00
.L_103978:
      try .L_103994
        button_held BIT_FORWARD
        then .L_103950
        do_move M_DMY_WHIP_N, 0xC00
.L_103994:
      try .L_1039B0
        button_held BIT_BACK
        then .L_103950
        do_move M_DMY_FACE_S_N, 0xC00
.L_1039B0:
    or_else .L_1039C4
      if_status 28
      do_move M_RUN_SHOULDER
.L_1039C4:
    try .L_1039FC
      if_mode 7
      within 40
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      held 0
      do_throw M_DWN_TSUKAMI, 0x2F01, M_D_FACE_N, 0xC00, 0x80000
.L_1039FC:
    try .L_103A14
      if_throw 6
      held BACK
      do_move M_B_HIZA_04_N, 0xC80
.L_103A14:
    try .L_103A28
      if_throw 6
      do_move M_GMS_N, 0xC80
.L_103A28:
    try .L_103A3C
      if_throw 7
      do_move M_GMS_SYA_N, 0xC80
.L_103A3C:
    try .L_103A8C
      try .L_103A6C
        if_throw 2
        try .L_103A64
          if_flag 1
          do_move M_R_MAKI_NAGE_N, 0xC08
.L_103A64:
        do_move M_DMY_R_MAKI_NAGE_N, 0xC08
.L_103A6C:
      if_throw 4
      try .L_103A84
        if_flag 1
        do_move M_L_MAKI_NAGE_N, 0xC04
.L_103A84:
      do_move M_DMY_L_MAKI_NAGE_N, 0xC04
.L_103A8C:
    or_else .L_103AA0
      if_mode 0
      goto .L_103164
.L_103AA0:
    try .L_103AD4
      within 24
      held BACK
      allow FORWARD, 255
      held FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BM_NAGE_N, 0xC00, 0x80000000
.L_103AD4:
    try .L_103B0C
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, 17786, 0xC00, 0x40000000
.L_103B0C:
    try .L_103BD8
      within 40
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      held BACK + DOWN
      held BACK
      held 0
      then .L_103B48
      do_throw M_PG_NG_MIS_00, 0x2F00, M_V_ROMERO_A_N, 0xC00, 0x80000000
.L_103B48:
      is 5
      load_w 0x2330
      is 1
      try .L_103B98
        within 32
        held DOWN
        allow UP, 255
        held UP
        held 0
        wait_frame 0x1A2E
        before_frame 0x1A2E
        then .L_103B9C
        do_move M_V_ROMERO_B_58_N, 0xC00
.L_103B98:
      no_move
.L_103B9C:
      is 5
      load_w 0x2330
      is 1
      try .L_103BD4
        held BACK
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_V_ROMERO_C_140_N, 0xC00
.L_103BD4:
      no_move
.L_103BD8:
    try .L_103C08
      within 20
      held FORWARD
      held FORWARD + DOWN
      held DOWN
      allow BACK + DOWN, 4
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_PNUT_CRASH_N, 0xC00, 0x80000000
.L_103C08:
    try .L_103C3C
      within 40
      held BACK
      held BACK + DOWN
      held DOWN
      held FORWARD + DOWN
      held FORWARD
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_WIND_BRK_N, 0xC00, 0x80000000
.L_103C3C:
    try .L_103CFC
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      if_throw 24
      then .L_103C74
      do_throw M_PG_NG_MIS_00, 0x2F00, M_DIVERS_SUPLEX_N, 0x1E01, 0x8
.L_103C74:
      is 5
      load_w 0x2330
      is 1
      try .L_103CC0
        within 22
        held UP
        held FORWARD + UP
        held FORWARD
        held FORWARD + DOWN
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_SUPERDIVERS_N2, 0xC00
.L_103CC0:
      try .L_103CF8
        within 22
        held UP
        held BACK + UP
        held BACK
        held BACK + DOWN
        held DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E
        do_move M_SUPERDIVERS_N2, 0xC00
.L_103CF8:
      no_move
.L_103CFC:
    try .L_103D28
      within 12
      pressed DOWN
      within 20
      held 0
      pressed DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_J_BRAIN_N, 0xC00, 0x80000000
.L_103D28:
    try .L_103D44
      held BACK + DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_DEATH_F_04_N, 0xC00, 0x80000000
.L_103D44:
    try .L_103D60
      button_held BIT_DOWN
      do_throw M_PG_NG_MIS_00, 0x2F00, M_V_BRAIN_N, 0xC00, 0x80000000
.L_103D60:
    try .L_103D7C
      button_held BIT_FORWARD
      do_throw M_PG_NG_MIS_00, 0x2F00, M_WHIP_N, 0xC00, 0x80000000
.L_103D7C:
    try .L_103DB4
      button_held BIT_BACK
      try .L_103DA4
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_BWALL_FACE_N, 0x1E02, 0x8
.L_103DA4:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_FACE_S_N, 0xC00, 0x80000000
.L_103DB4:
    try .L_103DC8
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_103DC8:
    try .L_103E1C
      button_free BIT_DOWN
      try .L_103DF0
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_WALL_BACK3_N, 0x1E02, 0x8
.L_103DF0:
      try .L_103E0C
        if_throw 24
        do_throw M_PG_NG_MIS_00, 0x2F00, M_KABE_HEAD_N, 0x1E01, 0x8
.L_103E0C:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_ATAMA_N, 0xC00, 0x80000000
.L_103E1C:
    or_else .L_103E30
      if_status 28
      do_move M_TA_PU_BODY_03
.L_103E30:
    or_else .L_103E44
      if_mode 0
      goto .L_103164
.L_103E44:
    by_stick .L_103ED4, .L_103E54, .L_103ED4
.L_103E54:
    try .L_103ED4
      held BACK
      then .L_103E70
      do_move M_NAGU
.L_103E70:
      case 1, .L_103E98
      case 128, .L_103E90
      look_again .L_103E70
.L_103E90:
      do_move M_CAN_NAGU
.L_103E98:
      wait_frame 0x1A2E
      then .L_103EB0
      do_move M_NAGU_NAGU
.L_103EB0:
      case 1, .L_103EC4
      look_again .L_103EB0
.L_103EC4:
      wait_frame 0x1A2E
      do_move M_NAGU_NAGU_NAGU
.L_103ED4:
    then .L_103EE4
    do_move M_L_HOOK
.L_103EE4:
    case 1, .L_103EF8
    look_again .L_103EE4
.L_103EF8:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    do_move M_L_HOOK2UPPER
.L_103F10:
    or_else .L_103F24
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_103F24:
    or_else .L_103F38
      if_mode 0
      goto .L_1036E4
.L_103F38:
    by_stick .L_103F48, .L_104088, .L_1040DC
.L_103F48:
    try .L_103F5C
      held FORWARD + DOWN
      do_move M_MAWA_MK
.L_103F5C:
    try .L_103F80
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      do_move M_MAWA_HK
.L_103F80:
    try .L_104088
      held FORWARD
      then .L_103F9C
      do_move M_MYO_PANDE_NERYOCHAGI
.L_103F9C:
      case 2, .L_103FBC
      case 6, .L_103FBC
      look_again .L_103F9C
.L_103FBC:
      try .L_103FE8
        button_held BIT_DOWN
        wait_frame 0x1A2E, 5
        before_frame 0x1A2E, 10
        then .L_103FEC
        do_move M_NERYO_SUIK
.L_103FE8:
      no_move
.L_103FEC:
      case 2, .L_10400C
      case 6, .L_10400C
      look_again .L_103FEC
.L_10400C:
      wait_frame 0x1A2E, 12
      before_frame 0x1A2E, 16
      then .L_10402C
      do_move M_NERYO_SUIK_HIK
.L_10402C:
      case 2, .L_10404C
      case 6, .L_10404C
      look_again .L_10402C
.L_10404C:
      try .L_104070
        held FORWARD + DOWN
        wait_frame 0x1A2E
        before_frame 0x1A2E, 8
        do_move M_NERYO_SUIK_HIK_MIK
.L_104070:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      do_move M_NERYO_SUIK_HIK_HIK
.L_104088:
    try .L_1040B0
      if_throw 25
      within 8
      pressed BACK
      within 16
      held 0
      pressed BACK
      do_move M_JANE_KABE_NIGE01
.L_1040B0:
    try .L_1040C4
      held BACK + DOWN
      do_move M_MAWA_LK
.L_1040C4:
    try .L_1040DC
      if_throw 25
      held BACK
      do_move M_FLYX_N
.L_1040DC:
    try .L_1040F0
      held DOWN
      do_move M_KNEELKICK
.L_1040F0:
    do_move M_SOKU_K
.L_1040F8:
    or_else .L_10410C
      if_status 28
      do_move M_RUN_SHOULDER
.L_10410C:
    or_else .L_104120
      if_mode 0
      goto .L_103164
.L_104120:
    try .L_10416C
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_104164
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_104164:
      do_move M_HAZUSI_A2
.L_10416C:
    try .L_10418C
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_MOROTE
.L_10418C:
    try .L_1041A8
      then .L_1041D4
      held BACK + DOWN
      do_move M_DEL_GA_START40_SY, 0x2B00
.L_1041A8:
    try .L_1042CC
      then .L_1041D4
      try .L_1041CC
        if_no_flag 30
        do_move M_DEL_GA_START40_EP, 0x2B00
.L_1041CC:
      do_move M_DEL_GA_START40_ORG_EP, 0x2B00
.L_1041D4:
      case 1, .L_104294
      case 2, .L_1042B0
      case 7, .L_104200
      look_again .L_1041D4
.L_104200:
      try .L_104250
        if_no_flag 1
        try .L_104234
          if_no_flag 6
          try .L_10422C
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_10422C:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_104234:
        try .L_104248
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_104248:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_104250:
      try .L_104278
        if_no_flag 6
        try .L_104270
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_104270:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_104278:
      try .L_10428C
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_10428C:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_104294:
      try .L_1042A8
        held BACK
        do_after_shift M_GA_UPPER
.L_1042A8:
      do_after_shift M_GA_STRAIGHT
.L_1042B0:
      try .L_1042C4
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_1042C4:
      do_after_shift M_GA_HIZA_MID
.L_1042CC:
    no_move
.L_1042D0:
    try .L_1042E4
      held BACK
      do_move M_TYOHATU_H
.L_1042E4:
    no_move
.L_1042E8:
    try .L_104308
      within 24
      held DOWN
      allow UP, 255
      held UP
      do_move_keep 0, 0x2400
.L_104308:
    try .L_104328
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_104328:
    try .L_104348
      pressed BACK
      within 24
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_104348:
    try .L_104370
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_104370:
    held BACK + DOWN
    if_flag 8
    within 24
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_104390:
    try .L_1043A8
      if_mode 7
      do_move_flags M_DOUBLE_FEET_SFAIL, 0x700, 0x28000000
.L_1043A8:
    try .L_1043C4
      if_mode 0
      if_action_bit 15
      do_move_flags M_MOONTWIST_EP, 0x700, 0x28000000
.L_1043C4:
    then .L_103598
    do_move_flags M_SJU_PU_SH, 0x700, 0x30000000
.L_1043D8:
    try .L_1043F4
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_1043F4:
    try .L_10440C
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_10440C:
    or_else .L_104424
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_104424:
    try .L_104438
      do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_104438:
    try .L_104454
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_104454:
    try .L_10446C
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_10446C:
    or_else .L_104484
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_104484:
    try .L_104498
      do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_104498:
    do_move_in_air M_SJU_PU_00, 0x700, 0x30000000

    no_move
.L_1044A8:
    try .L_1044C0
      button_held BIT_DOWN
      do_move_flags M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_1044C0:
    do_move_flags M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_1044CC:
    try .L_1044E4
      if_mode 7
      do_move_flags M_DOUBLE_FEET_SFAIL, 0x700, 0x28000000
.L_1044E4:
    do_move_flags M_JU_PU_SH, 0x700, 0x10000000

    no_move
.L_1044F4:
    do_move_flags M_JU_KI_START, 0x700, 0x0
.L_104500:
    try .L_10451C
      held UP
      if_noted 23
      do_move_flags M_DOUBLE_FEET_SFAIL, 0x700, 0x2000000
.L_10451C:
    try .L_10454C
      held UP
      try .L_104540
        if_not_noted 22
        do_move_flags 17843, 0x700, 0x1000000
.L_104540:
      do_move_flags 16824, 0x700, 0x1000000
.L_10454C:
    try .L_1046B0
      if_not_noted 11
      try .L_104570
        button_held BIT_FORWARD
        do_move_in_air M_SJU_PU_SH, 0x700, 0x10000000
.L_104570:
      do_move_in_air M_SJU_PU_SH, 0x700, 0x10000000

      no_move
.L_104580:
      try .L_1046B0
        if_not_noted 11
        try .L_1045A4
          button_held BIT_BACK
          do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_1045A4:
        try .L_1045BC
          button_held BIT_FORWARD
          do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_1045BC:
        try .L_1045D4
          button_held BIT_DOWN
          do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_1045D4:
        try .L_1045E8
          do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_1045E8:
        try .L_104600
          button_held BIT_DOWN
          do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_104600:
        try .L_104614
          do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_104614:
        no_move
.L_104618:
        try .L_1046B0
          if_not_noted 11
          try .L_10468C
            if_no_flag 30
            try .L_104664
              if_no_mode 0
              within 24
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              allow BACK + DOWN, 255
              held BACK
              allow FORWARD + DOWN, 255
              held FORWARD
              do_move M_HAZUSI_AIR, 0x700
.L_104664:
            within 24
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            allow BACK + DOWN, 255
            held BACK
            allow FORWARD + DOWN, 255
            held FORWARD
            do_move M_DMY_HAZUSI_AIR, 0x700
.L_10468C:
          try .L_1046A4
            if_throw 16
            held BACK
            do_move 16956, 0x2200
.L_1046A4:
          do_move_flags M_SJU_PU_DH, 0x700, 0x0
.L_1046B0:
    no_move
.L_1046B4:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_1046C4:
    try .L_1046E8
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_1046E8:
    try .L_10470C
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_10470C:
    try .L_104720
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_104720:
    try .L_104734
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_104734:
    try .L_104748
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_104748:
    try .L_10475C
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_10475C:
    try .L_104770
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_104770:
    try .L_104784
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_104784:
    try .L_104798
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_104798:
    try .L_1047AC
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_1047AC:
    do_move_side 0, 0x1D80
.L_1047B4:
    try .L_1047C8
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_1047C8:
    try .L_1047DC
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_1047DC:
    try .L_1047F0
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_1047F0:
    try .L_104804
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_104804:
    do_move_side 0, 0x1D40
.L_10480C:
    try .L_104820
      if_answer 6
      goto .L_104830
.L_104820:
    no_move
.L_104824:
    try .L_10497C
      if_answer 5
.L_104830:
      if_no_answer 0
      try .L_104850
        held 0
        keep_answer
        if_answer 4
        if_answer 30
        do_answer
.L_104850:
      or_else .L_104978
        if_no_answer 0
        try .L_104880
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_104880:
        try .L_1048A8
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_1048A8:
        try .L_1048C4
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_1048C4:
        try .L_1048E8
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_1048E8:
        try .L_104910
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_104910:
        try .L_10492C
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_10492C:
        try .L_104948
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_104948:
        try .L_104964
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_104964:
        try .L_104978
          held_now 0
          if_answer 30
          do_answer
.L_104978:
      no_move
.L_10497C:
    no_move

# KUHN (13)
entry   kuhn13_command_script
    case 1, .L_104B88
    case 2, .L_10500C
    case 3, .L_105478
    case 5, .L_105218
    case 6, .L_105758
    case 7, .L_105800
    case 0, .L_105A04
    case 8, .L_1059EC
    case 0x20001, .L_105AAC
    case 0x20002, .L_105B08
    case 0x40001, .L_105BA4
    case 0x40002, .L_105BB4
    case 0x10001, .L_105BEC
    case 0x10002, .L_105C14
    case 0x30001, .L_105C98
    case 0x30002, .L_105CD4
    case 0x20005, .L_105ACC
    case 0x20006, .L_105B08
    case 0x40005, .L_105BA4
    case 0x40006, .L_105BB4
    case 0x10005, .L_105BEC
    case 0x10006, .L_105C14
    case 0x30005, .L_105C98
    case 0x30006, .L_105CD4
    case 0x20003, .L_105AAC
    case 0x40003, .L_105BA4
    case 0x10003, .L_105BEC
    case 0x30003, .L_105C98
    case 0x20007, .L_105AAC
    case 0x40007, .L_105BA4
    case 0x10007, .L_105BEC
    case 0x30007, .L_105C20
    case 0x50005, .L_105EC4
    case 0x50007, .L_105EDC
    case 0x90007, .L_105D7C
    case 0xa0000, .L_105E6C
    case 0x60001, .L_104B88
    case 0x60002, .L_10500C
    case 0x60003, .L_105478
    case 0x60005, .L_105218
    case 0x60006, .L_105758
    case 0x60007, .L_105800
    case 0x30000, .L_105D6C
    no_move
.L_104B88:
    or_else .L_104B9C
      if_status 28
      do_move M_DMY_LAU_D_HAND
.L_104B9C:
    or_else .L_104BF4
      if_mode 0
.L_104BA8:
      try .L_104BBC
        held DOWN
        do_move M_SY_RPU
.L_104BBC:
      then .L_104BCC
      do_move M_RPU_00
.L_104BCC:
      case 1, .L_104BDC
      no_move
.L_104BDC:
      wait_frame 0x1A2E
      before_frame 0x1A2E
      do_move M_TA_PUNCH_J01
.L_104BF4:
    by_stick .L_104C04, .L_104E10, .L_104F20
.L_104C04:
    try .L_104C70
      within 31
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      then .L_104C3C
      do_move M_DMY_LAU_SYAKA_LL
.L_104C3C:
      case 1, .L_104C50
      look_again .L_104C3C
.L_104C50:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_104F74
      do_move M_DMY_LAU_SYAJOLL_PU
.L_104C70:
    try .L_104C90
      within 16
      held FORWARD + DOWN
      allow FORWARD + BACK + DOWN, 255
      held BACK + DOWN
      do_move M_DMY_WOLF_SY_RARI
.L_104C90:
    try .L_104CB8
      within 31
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held BACK
      held 0
      do_move M_DMY_TOU_SENSIPPO_UNDER
.L_104CB8:
    try .L_104CDC
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      do_move M_DMY_ST_PU_05_M_VF3
.L_104CDC:
    try .L_104D30
      if_flag 8
      held FORWARD + DOWN
      then .L_104CFC
      do_move M_DMY_LAU_SYAJO_L
.L_104CFC:
      case 1, .L_104D10
      look_again .L_104CFC
.L_104D10:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 8
      then .L_104F74
      do_move M_DMY_LAU_SYAJO_PU
.L_104D30:
    try .L_104D9C
      held FORWARD + DOWN
      then .L_104D4C
      do_move M_DMY_PAI_SY_PUKI01
.L_104D4C:
      case 1, .L_104D60
      look_again .L_104D4C
.L_104D60:
      wait_frame 0x1A2E
      then .L_104D78
      do_move M_DMY_PAI_SY_PUKI02
.L_104D78:
      case 1, .L_104D8C
      look_again .L_104D78
.L_104D8C:
      wait_frame 0x1A2E
      do_move M_DMY_PAI_SY_PUKI_03
.L_104D9C:
    try .L_104DC0
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_move M_DMY_TOU_SENSIPPO
.L_104DC0:
    try .L_104E08
      within 6
      if_no_flag 8
      pressed FORWARD
      then .L_104DE4
      do_move M_DMY_SARAH_HIJI_LL_01
.L_104DE4:
      case 2, .L_104FE0
      look_again .L_104DE4

      wait_frame 0x1A2E
      do_move M_DMY_TA_HIJI_HIZA_00
.L_104E08:
    goto .L_104F20
.L_104E10:
    try .L_104E50
      held BACK + DOWN
      then .L_104E2C
      do_move M_DMY_AI_PU_H_CHOP_01
.L_104E2C:
      case 1, .L_104E40
      look_again .L_104E2C
.L_104E40:
      wait_frame 0x1A2E
      do_move M_DMY_AI_PU_H_CHOP_02
.L_104E50:
    try .L_104F20
      button_free BIT_DOWN
      held BACK
      then .L_104E7C
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_TA_GU_STRAIGHT
.L_104E7C:
      case 1, .L_104E9C
      case 7, .L_104ED4
      look_again .L_104E7C
.L_104E9C:
      try .L_104ED0
        if_foe_status 30
        if_status 2
        button_free BIT_DOWN
        held BACK
        wait_frame 0x1A2E
        then .L_104E7C
        count_hit 0x6076
        do_move M_TA_GU_STRAIGHT
.L_104ED0:
      no_move
.L_104ED4:
      try .L_104F1C
        if_foe_status 30
        if_status 2
        load_b 0x6076
        is_least 6
        button_free BIT_DOWN
        held FORWARD
        wait_frame 0x1A2E
        then .L_1058DC
        load 0
        store_b 0x6076
        store_h 0x6074
        do_move M_GA_START40, 0x2B00
.L_104F1C:
      no_move
.L_104F20:
    try .L_104F3C
      if_mode 7
      within 8
      pressed DOWN
      do_move M_DAT_PUNCH_00
.L_104F3C:
    try .L_104F50
      button_held BIT_DOWN
      do_move M_SY_PU_SYO_L_2
.L_104F50:
    try .L_104F64
      if_flag 8
      do_move M_ST_UPPER_DEF
.L_104F64:
    then .L_104F74
    do_move M_DMY_JACKY_PU_01_VF3
.L_104F74:
    case 1, .L_104F88
    look_again .L_104F74
.L_104F88:
    wait_frame 0x1A2E
    then .L_104FA0
    do_move M_DMY_JACKY_PU_03_VF3
.L_104FA0:
    case 1, .L_104FB4
    look_again .L_104FA0
.L_104FB4:
    wait_frame 0x1A2E
    then .L_104FCC
    do_move M_DMY_JACKY_PP_HIJI
.L_104FCC:
    case 2, .L_104FE0
    look_again .L_104FCC
.L_104FE0:
    try .L_104FFC
      held BACK + UP
      wait_frame 0x1A2E
      do_move M_SUSO_DKKI
.L_104FFC:
    wait_frame 0x1A2E
    do_move M_DMY_TA_HIJI_HIZA_00
.L_10500C:
    or_else .L_105034
      if_mode 7
      try .L_105034
        within 6
        button_held BIT_DOWN
        held 0
        do_move M_DAT_KAKATO_JAP, 0x1F00
.L_105034:
    or_else .L_10505C
      if_status 28
      try .L_105054
        button_held BIT_DOWN
        do_move M_SLIDING_00
.L_105054:
      do_move M_TA_KI_HIZA_RUN
.L_10505C:
    or_else .L_10508C
      if_mode 0
.L_105068:
      try .L_10507C
        button_held BIT_DOWN
        do_move M_SY_RKI_00
.L_10507C:
      try .L_10508C
        do_move M_RKI_00
.L_10508C:
    by_stick .L_10509C, .L_1050F8, .L_105168
.L_10509C:
    try .L_1050C0
      within 10
      pressed FORWARD
      within 16
      held 0
      pressed FORWARD
      do_move M_DMY_S_KERI
.L_1050C0:
    from_frame 0
    try .L_1050F0
      held FORWARD + DOWN
      then .L_1050E0
      do_move M_TA_MKI_JAP
.L_1050E0:
      is 128
      do_move_forget M_CAN_TOE_KICK, 0x1A00
.L_1050F0:
    goto .L_105168
.L_1050F8:
    try .L_105168
      held BACK + DOWN
      then .L_105120
      load 0
      store_b 0x6076
      store_h 0x6074
      do_move M_GAS_LOW_SPKI
.L_105120:
      case 2, .L_105134
      look_again .L_105120
.L_105134:
      try .L_105164
        if_foe_status 30
        if_status 2
        held BACK + DOWN
        wait_frame 0x1A2E
        then .L_105120
        count_hit 0x6076
        do_move M_GAS_LOW_SPKI
.L_105164:
      no_move
.L_105168:
    try .L_1051CC
      button_held BIT_DOWN
      then .L_105184
      do_move M_DMY_TOU_TP_351_01
.L_105184:
      case 2, .L_1051A4
      case 6, .L_1051BC
      look_again .L_105184
.L_1051A4:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      do_move M_DMY_LION_DKK
.L_1051BC:
      wait_frame 0x1A2E
      do_move M_DMY_LION_DKKG
.L_1051CC:
    try .L_1051F8
      held FORWARD
      then .L_1051E8
      do_move M_TA_BAHN_KI_L
.L_1051E8:
      is 128
      do_move_forget M_CAN_KICK, 0x1A00
.L_1051F8:
    then .L_105208
    do_move M_TA_BAHN_KI
.L_105208:
    is 128
    do_move_forget M_CAN_KICK, 0x1A00
.L_105218:
    or_else .L_1052A0
      if_throw 22
      try .L_10524C
        held UP
        then .L_105240
        do_move M_DMY_KU_BA_02_N, 0xC00
.L_105240:
        is 128
        do_action_45
.L_10524C:
      try .L_105268
        held DOWN
        then .L_105240
        do_move M_DMY_KU_TA_EBI_NAGE, 0xC00
.L_105268:
      try .L_105284
        button_held BIT_FORWARD
        then .L_105240
        do_move M_DMY_KU_JEF_INO_3P_NA, 0xC00
.L_105284:
      try .L_1052A0
        button_held BIT_BACK
        then .L_105240
        do_move M_DMY_KU_TSST_N, 0xC00
.L_1052A0:
    or_else .L_1052B4
      if_status 28
      do_move M_TACKLE_N
.L_1052B4:
    try .L_1052C8
      if_throw 6
      do_move M_ATOM_N, 0xC80
.L_1052C8:
    try .L_1052DC
      if_throw 7
      do_move M_ATOM_SY_N, 0xC80
.L_1052DC:
    try .L_10532C
      try .L_10530C
        if_throw 2
        try .L_105304
          if_flag 1
          do_move M_SARHA_RYK_NA, 0xC08
.L_105304:
        do_move M_DMY_SARHA_RYK_NA, 0xC08
.L_10530C:
      if_throw 4
      try .L_105324
        if_flag 1
        do_move M_SARHA_LYK_NA, 0xC04
.L_105324:
      do_move M_DMY_SARHA_LYK_NA, 0xC04
.L_10532C:
    or_else .L_105340
      if_mode 0
      goto .L_104BA8
.L_105340:
    try .L_105378
      within 28
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      allow FORWARD + DOWN, 4
      held FORWARD + DOWN
      allow FORWARD + DOWN, 4
      held 0
      do_throw M_PKG_NG_MIS_00, 0x2F00, M_HIZAGERI3_N_WA, 0xC00, 0x40000000
.L_105378:
    try .L_1053A4
      within 32
      held DOWN
      allow UP, 255
      held UP
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_TA_EBI_NAGE, 0xC00, 0x80000000
.L_1053A4:
    try .L_1053D4
      within 31
      pressed FORWARD
      allow BACK + DOWN, 4
      held BACK + DOWN
      allow BACK + DOWN, 4
      held 0
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BA_02_N, 0xC00, 0x80000000
.L_1053D4:
    try .L_1053F4
      within 6
      pressed FORWARD
      do_throw M_PG_NG_MIS_00, 0x2F00, M_JEF_INO_3P_NA, 0xC00, 0x80000000
.L_1053F4:
    try .L_105410
      held BACK
      do_throw M_PG_NG_MIS_00, 0x2F00, M_TSST_N, 0xC00, 0x80000000
.L_105410:
    try .L_105424
      if_throw 22
      do_move M_CATCH_OFF_NA, 0xC00
.L_105424:
    try .L_105474
      try .L_105448
        if_throw 25
        do_throw M_PG_NG_MIS_00, 0x2F00, M_BUTUKE_N, 0xC00, 0x8
.L_105448:
      try .L_105464
        if_throw 24
        do_throw M_PG_NG_MIS_00, 0x2F00, M_KOSURI_N, 0x1E01, 0x8
.L_105464:
      do_throw M_PG_NG_MIS_00, 0x2F00, M_BAN_FURI_N, 0xC00, 0x80000000
.L_105474:
    no_move
.L_105478:
    or_else .L_10548C
      if_status 28
      do_move M_DMY_LAU_D_HAND
.L_10548C:
    or_else .L_1054A0
      if_mode 0
      goto .L_104BA8
.L_1054A0:
    by_stick .L_1054B0, .L_10551C, .L_10567C
.L_1054B0:
    try .L_1054E4
      held FORWARD + DOWN
      then .L_1054CC
      do_move M_DMY_JEF_NISHI_DA_N
.L_1054CC:
      is 1
      wait_frame 0x1A2E
      do_move M_DMY_JEF_NISHI_DA_F
.L_1054E4:
    try .L_105508
      within 24
      pressed FORWARD
      allow BACK, 255
      held BACK
      held 0
      do_move M_DMY_AK_WHAND
.L_105508:
    try .L_10551C
      held FORWARD
      do_move M_DMY_KAGE_HIJI_ROLL
.L_10551C:
    try .L_1055FC
      held BACK + DOWN
      then .L_105538
      do_move M_DMY_JACKY_RISE_KI_01
.L_105538:
      is 2
      wait_frame 0x1A2E
      before_frame 0x1A2E, 5
      then .L_105560
      do_move M_DMY_JACKY_RISE_KI_02
.L_105560:
      is 2
      wait_frame 0x1A2E, 1
      before_frame 0x1A2E, 6
      then .L_105588
      do_move M_DMY_JACKY_RISE_KI_03
.L_105588:
      is 2
      wait_frame 0x1A2E, 1
      before_frame 0x1A2E, 6
      then .L_1055B0
      do_move M_DMY_JACKY_RISE_KI_04
.L_1055B0:
      case 2, .L_1055C0
      no_move
.L_1055C0:
      try .L_1055E4
        button_held BIT_DOWN
        wait_frame 0x1A2E, 1
        before_frame 0x1A2E, 6
        do_move M_DMY_JACKY_RISE_KI_05_UNDER
.L_1055E4:
      wait_frame 0x1A2E, 1
      before_frame 0x1A2E, 6
      do_move M_DMY_JACKY_RISE_KI_05
.L_1055FC:
    try .L_10567C
      held BACK
      then .L_105618
      do_move M_DMY_SUI_SUFA_010_01
.L_105618:
      case 1, .L_105638
      case 3, .L_105638
      look_again .L_105618
.L_105638:
      wait_frame 0x1A2E
      before_frame 0x1A2E, 12
      then .L_105658
      do_move M_DMY_SUI_SUFA_010_02
.L_105658:
      case 2, .L_10566C
      look_again .L_105658
.L_10566C:
      wait_frame 0x1A2E
      do_move M_DMY_SUI_SUFA_010_03
.L_10567C:
    try .L_105730
      held DOWN
      then .L_105698
      do_move M_DMY_JACKY_LITE_KI_01
.L_105698:
      is 2
      wait_frame 0x1A2E
      before_frame 0x1A2E, 5
      then .L_1056C0
      do_move M_DMY_JACKY_LITE_KI_02
.L_1056C0:
      is 2
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      then .L_1056E8
      do_move M_DMY_JACKY_LITE_KI_03
.L_1056E8:
      is 2
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      then .L_105710
      do_move M_DMY_JACKY_LITE_KI_04
.L_105710:
      is 2
      wait_frame 0x1A2E
      before_frame 0x1A2E, 6
      do_move M_DMY_JACKY_LITE_KI_05
.L_105730:
    then .L_105740
    do_move M_DMY_BEAT_NUCKLE_00
.L_105740:
    is 1
    wait_frame 0x1A2E
    do_move M_DMY_BEAT_NUCKLE_01
.L_105758:
    or_else .L_10576C
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_10576C:
    or_else .L_105780
      if_mode 0
      goto .L_105068
.L_105780:
    by_stick .L_105790, .L_105790, .L_105790
.L_105790:
    then .L_1057A0
    do_move M_DMY_AK_TA_PUKI_01
.L_1057A0:
    case 1, .L_1057B4
    look_again .L_1057A0
.L_1057B4:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 12
    then .L_1057D4
    do_move M_DMY_AK_TA_PUKI_02
.L_1057D4:
    case 3, .L_1057E8
    look_again .L_1057D4
.L_1057E8:
    wait_frame 0x1A2E
    before_frame 0x1A2E, 8
    do_move M_TETSUZAN
.L_105800:
    or_else .L_105814
      if_status 28
      do_move M_TA_KI_HIZA_RUN
.L_105814:
    or_else .L_105828
      if_mode 0
      goto .L_104BA8
.L_105828:
    try .L_105874
      if_no_flag 30
      within 24
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      allow BACK + DOWN, 255
      held BACK
      allow FORWARD + DOWN, 255
      held FORWARD
      try .L_10586C
        if_no_armor_flag 0xC
        do_move M_HAZUSI_A
.L_10586C:
      do_move M_HAZUSI_A2
.L_105874:
    try .L_105894
      if_flag 30
      if_flag 20
      within 8
      pressed FORWARD
      do_move M_SKO_STRAIGHT
.L_105894:
    try .L_1058B0
      then .L_1058DC
      held BACK + DOWN
      do_move M_GA_START40_SY, 0x2B00
.L_1058B0:
    try .L_1059E8
      then .L_1058DC
      try .L_1058D4
        if_no_flag 30
        do_move M_GA_START40_EP, 0x2B00
.L_1058D4:
      do_move M_GA_START40_ORG_EP, 0x2B00
.L_1058DC:
      case 1, .L_10599C
      case 2, .L_1059CC
      case 7, .L_105908
      look_again .L_1058DC
.L_105908:
      try .L_105958
        if_no_flag 1
        try .L_10593C
          if_no_flag 6
          try .L_105934
            button_held BIT_UP
            do_after_shift M_YOKE_L30_EP, 0x2
.L_105934:
          do_after_shift M_YOKE_R30_EP, 0x2
.L_10593C:
        try .L_105950
          button_held BIT_UP
          do_after_shift M_YOKE_R30_EP, 0x2
.L_105950:
        do_after_shift M_YOKE_L30_EP, 0x2
.L_105958:
      try .L_105980
        if_no_flag 6
        try .L_105978
          button_held BIT_DOWN
          do_after_shift M_YOKE_L30_EP, 0x2
.L_105978:
        do_after_shift M_YOKE_R30_EP, 0x2
.L_105980:
      try .L_105994
        button_held BIT_DOWN
        do_after_shift M_YOKE_R30_EP, 0x2
.L_105994:
      do_after_shift M_YOKE_L30_EP, 0x2
.L_10599C:
      try .L_1059B0
        held FORWARD
        do_after_shift M_GA_STRAIGHT
.L_1059B0:
      try .L_1059C4
        held BACK
        do_after_shift M_GA_UPPER
.L_1059C4:
      do_after_shift M_GA_HIJI
.L_1059CC:
      try .L_1059E0
        held DOWN
        do_after_shift M_GA_SKI_LOW
.L_1059E0:
      do_after_shift M_GA_HIZA_MID
.L_1059E8:
    no_move
.L_1059EC:
    try .L_105A00
      held BACK
      do_move M_TYOHATU_I
.L_105A00:
    no_move
.L_105A04:
    try .L_105A24
      pressed DOWN
      within 12
      held 0
      pressed DOWN
      do_move M_TA_CHANGE_LR
.L_105A24:
    try .L_105A44
      pressed FORWARD
      within 24
      held 0
      pressed FORWARD
      do_move_keep 0, 0x32A1
.L_105A44:
    try .L_105A64
      pressed BACK
      within 12
      held 0
      pressed BACK
      do_move_keep 0, 0x32A3
.L_105A64:
    try .L_105A8C
      if_flag 8
      held FORWARD + DOWN
      within 24
      button_free BIT_FORWARD
      button_free BIT_BACK
      held FORWARD + DOWN
      do_move_keep 0, 0x1200
.L_105A8C:
    held BACK + DOWN
    if_flag 8
    within 12
    button_free BIT_FORWARD
    button_free BIT_BACK
    held BACK + DOWN
    do_move_keep 0, 0x1300
.L_105AAC:
    try .L_105AC4
      if_mode 7
      do_move_flags M_HEAD_ATTACK_1_NG, 0x700, 0x28000000
.L_105AC4:
    do_move M_DMY_TOU_TP_502_03_VF3
.L_105ACC:
    try .L_105AE8
      if_action_bit 15
      do_throw M_DMY_SARA_FACNEK_MISS, 0x2F00, M_DMY_SARA_FACNEK_NA, 0xC00, 0x80000000
.L_105AE8:
    try .L_105B00
      if_mode 7
      do_move_flags M_DMY_HEAD_ATTACK_1_NG, 0x700, 0x28000000
.L_105B00:
    do_move M_DMY_TOU_TP_502_03_VF3
.L_105B08:
    try .L_105B20
      if_noted 20
      if_action_bit 14
      do_move M_SUSO_DKKI
.L_105B20:
    try .L_105B3C
      if_noted 20
      if_action_bit 15
      do_move_flags M_DMY_JUS_KI_DK_B, 0x700, 0x20000000
.L_105B3C:
    try .L_105B54
      if_noted 20
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_105B54:
    or_else .L_105B6C
      if_mode 0
      do_move_flags M_JUS_BRKI_DK, 0x700, 0x20000000
.L_105B6C:
    try .L_105B80
      if_action_bit 14
      do_move M_SUSO_DKKI
.L_105B80:
    try .L_105B98
      if_action_bit 15
      do_move_flags M_JUS_SKI_DK2, 0x700, 0x20000000
.L_105B98:
    do_move_flags M_JUS_SKI_DK, 0x700, 0x20000000
.L_105BA4:
    do_move_in_air M_SJU_PU_00, 0x700, 0x30000000

    no_move
.L_105BB4:
    try .L_105BC8
      do_move_in_air M_JUS_DKMKI_01, 0x700, 0x20000000
.L_105BC8:
    try .L_105BE0
      button_held BIT_DOWN
      do_move_in_air M_JUS_SY_LANDKI_DK, 0x700, 0x30000000
.L_105BE0:
    do_move_in_air M_JUS_LANDKI_DK, 0x700, 0x30000000
.L_105BEC:
    try .L_105C04
      if_mode 7
      do_move_flags M_HEAD_ATTACK_1_NG, 0x700, 0x28000000
.L_105C04:
    do_move_in_air M_JU_PU_DH, 0x700, 0x0

    no_move
.L_105C14:
    do_move_flags M_JU_KI_START, 0x700, 0x0
.L_105C20:
    try .L_105D68
      if_not_noted 11
      try .L_105C94
        if_no_flag 30
        try .L_105C6C
          if_no_mode 0
          within 24
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          allow BACK + DOWN, 255
          held BACK
          allow FORWARD + DOWN, 255
          held FORWARD
          do_move M_HAZUSI_AIR, 0x700
.L_105C6C:
        within 24
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        allow BACK + DOWN, 255
        held BACK
        allow FORWARD + DOWN, 255
        held FORWARD
        do_move M_DMY_HAZUSI_AIR, 0x700
.L_105C94:
      no_move
.L_105C98:
      try .L_105D68
        if_not_noted 11
        try .L_105CBC
          button_held BIT_DOWN
          do_move_on_landing M_JUS_D_KNACKLE_DK, 0x700, 0x0
.L_105CBC:
        try .L_105CD0
          do_move_in_air M_SJU_PU_DH, 0x700, 0x10000000
.L_105CD0:
        no_move
.L_105CD4:
        try .L_105D68
          if_not_noted 11
          try .L_105CF8
            button_held BIT_BACK
            do_move_in_air M_JU_BKI_SYO_S, 0x700, 0x10000000
.L_105CF8:
          try .L_105D10
            button_held BIT_FORWARD
            do_move_in_air M_JU_BKI_SYO_DK6, 0x700, 0x10000000
.L_105D10:
          try .L_105D28
            button_held BIT_DOWN
            do_move_in_air M_JU_DKAKI_01, 0x700, 0x0
.L_105D28:
          try .L_105D3C
            do_move_in_air M_JU_DKAKI_02, 0x700, 0x0
.L_105D3C:
          try .L_105D54
            button_held BIT_DOWN
            do_move_in_air M_JU_DKKI_01, 0x700, 0x10000000
.L_105D54:
          try .L_105D68
            do_move_in_air M_JU_DKLKI_01, 0x700, 0x10000000
.L_105D68:
    no_move
.L_105D6C:
    if_not_noted 18
    if_not_noted 17
    note 13
    no_move
.L_105D7C:
    try .L_105DA0
      within 12
      pressed DOWN
      within 16
      held 0
      pressed DOWN
      do_move_side 0, 0x1D90
.L_105DA0:
    try .L_105DC4
      within 12
      pressed UP
      within 16
      held 0
      pressed UP
      do_move_side 0, 0x1DA0
.L_105DC4:
    try .L_105DD8
      held FORWARD + UP
      do_move_side 0, 0x1D89
.L_105DD8:
    try .L_105DEC
      held BACK + UP
      do_move_side 0, 0x1D8A
.L_105DEC:
    try .L_105E00
      held FORWARD + DOWN
      do_move_side 0, 0x1D85
.L_105E00:
    try .L_105E14
      held BACK + DOWN
      do_move_side 0, 0x1D86
.L_105E14:
    try .L_105E28
      button_held BIT_FORWARD
      do_move_side 0, 0x1D81
.L_105E28:
    try .L_105E3C
      button_held BIT_BACK
      do_move_side 0, 0x1D82
.L_105E3C:
    try .L_105E50
      button_held BIT_DOWN
      do_move_side 0, 0x1D84
.L_105E50:
    try .L_105E64
      button_held BIT_UP
      do_move_side 0, 0x1D88
.L_105E64:
    do_move_side 0, 0x1D80
.L_105E6C:
    try .L_105E80
      button_held BIT_FORWARD
      do_move_side 0, 0x1D41
.L_105E80:
    try .L_105E94
      button_held BIT_BACK
      do_move_side 0, 0x1D42
.L_105E94:
    try .L_105EA8
      button_held BIT_DOWN
      do_move_side 0, 0x1D44
.L_105EA8:
    try .L_105EBC
      button_held BIT_UP
      do_move_side 0, 0x1D48
.L_105EBC:
    do_move_side 0, 0x1D40
.L_105EC4:
    try .L_105ED8
      if_answer 6
      goto .L_105EE8
.L_105ED8:
    no_move
.L_105EDC:
    try .L_106014
      if_answer 5
.L_105EE8:
      or_else .L_106010
        if_no_answer 0
        try .L_105F18
          within 10
          held FORWARD + DOWN
          allow FORWARD + DOWN, 4
          held 0
          keep_answer
          if_answer 14
          do_answer
.L_105F18:
        try .L_105F40
          within 10
          allow FORWARD + UP, 4
          held FORWARD + UP
          allow FORWARD + UP, 4
          held 0
          keep_answer
          if_answer 15
          do_answer
.L_105F40:
        try .L_105F5C
          within 6
          pressed FORWARD
          keep_answer
          if_answer 18
          do_answer
.L_105F5C:
        try .L_105F80
          within 10
          held BACK + DOWN
          allow BACK + DOWN, 4
          held 0
          keep_answer
          if_answer 12
          do_answer
.L_105F80:
        try .L_105FA8
          within 10
          allow BACK + UP, 4
          held BACK + UP
          allow BACK + UP, 4
          held 0
          keep_answer
          if_answer 13
          do_answer
.L_105FA8:
        try .L_105FC4
          within 6
          pressed BACK
          keep_answer
          if_answer 19
          do_answer
.L_105FC4:
        try .L_105FE0
          within 6
          pressed UP
          keep_answer
          if_answer 16
          do_answer
.L_105FE0:
        try .L_105FFC
          within 6
          pressed DOWN
          keep_answer
          if_answer 17
          do_answer
.L_105FFC:
        try .L_106010
          held_now 0
          if_answer 30
          do_answer
.L_106010:
      no_move
.L_106014:
    no_move

