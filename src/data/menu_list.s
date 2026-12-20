/* RODATA 0x79F58 */
# List of the debug windows, and the words they show
#
# The windows themselves are in menus.s. A line of a window can show a number as a word from one of
# these lists.

    .include "asm.inc"

    .section .rodata

# The windows by number.
# Used by windows_init, windows_draw, windows_call_front, windows_keys, window_pick_line,
# window_open and 15 more.
entry   D_79F58
    .4byte  D_115A6C, D_115EC0, D_115F54, D_116188, D_1161BC, D_1161F0
    .4byte  D_116384, D_1167F8, D_11690C, D_116A80, D_117334, D_1179C8
    .4byte  D_117B9C, D_117BD0, D_118064, D_118098, D_11838C, D_1183E0
    .4byte  D_118434, D_118488, D_1184DC, D_118530, D_118584, D_1185D8
    .4byte  D_11862C, D_118680, D_1186D4, D_118728, D_11877C, D_1187D0
    .4byte  D_118824, D_118878, D_1188CC, D_118920, D_118974, D_1189C8
    .4byte  D_118A1C, D_118A70, D_118AC4, D_118C38, D_118C6C, D_118E00
    .4byte  D_1192B4, D_119588, D_119A5C, D_119E10, D_11A364, D_11A798
    .4byte  D_11A7CC, D_11A800, D_11A834, D_11A868, D_11A89C, D_11A9D0
    .4byte  D_11AB04, D_11AC18, D_11AD2C, D_11ADE0, D_11AE54, D_11AEE8
    .4byte  D_11B09C, D_11B190, D_11B464, D_11B6F8, D_11BBCC, D_11BD40
    .4byte  D_11C034, D_11C1A8, D_11C1DC, D_11C210, D_11C324, D_11C438
    .4byte  D_11C4EC, D_11C540, D_11C574, D_11C5A8, D_11C89C, D_11C930
    .4byte  D_11CA24, D_11CFB8, D_11CFEC, D_11D240, D_11D814, D_11D848
    .4byte  D_11D89C, D_11D8F0, D_11DA64, D_11DC58, D_11DEEC, D_11E240
    .4byte  D_11E274, D_11E3C8, D_11E83C, D_11EAB0, D_11ED44, D_11EF58
    .4byte  D_11EFEC

# Words for "*SURVIVAL KANOU" in the window CONFIG.
entry   D_7A0DC
    .4byte  D_8B77D, D_8B781, D_8B784, D_8B787

# Words for "*SMOOTH" in the window CONFIG and in MOT_INFO.
entry   D_7A0EC
    .4byte  D_8B78B, D_8B792, D_8B79A, D_8B7A2

# Names of the 32 bits of "BIT" in the window ROB0_mot_kind and in ROB0_motd_kind, ROB1_mot_kind,
# ROB1_motd_kind.
entry   D_7A0FC
    .4byte  D_8B7A9, D_8B7B0, D_8B7B6, D_8B7BD, D_8B7C5, D_8B7C9
    .4byte  D_8B7CE, D_8B7D3, D_8B7D9, D_8B7E0, D_8B7E6, D_8B7EB
    .4byte  D_8B7F2, D_8B7F7, D_8B7FD, D_8B802, D_8B807, D_8B811
    .4byte  D_8B818, D_8B81D, D_8B826, D_8B82C, D_8B833, D_8B83B
    .4byte  D_8B840, D_8B846, D_7AA58, D_8B850, D_8B855, D_8B859
    .4byte  D_8B862, D_8B86A

# Names of the 32 bits of "BIT" in the window ROB0_mot_kind2 and in ROB1_mot_kind2.
entry   D_7A17C
    .4byte  D_7AA58, D_7AA58, D_8B874, D_8B87B, D_8B888, D_8B88D
    .4byte  D_8B899, D_8B8A0, D_7AA58, D_8B8AA, D_8B8B5, D_8B8BE
    .4byte  D_8B8CD, D_8B8D5, D_8B8DF, D_8B8EC, D_8B8F2, D_8B8FD
    .4byte  D_8B902, D_8B909, D_8B90F, D_8B91B, D_8B922, D_8B931
    .4byte  D_7AA58, D_7AA58, D_8B939, D_8B940, D_8B948, D_8B951
    .4byte  D_7AA58, D_7AA58

# Names of the 32 bits of "BIT" in the window ROB0_rob_flag and in ROB1_rob_flag.
entry   D_7A1FC
    .4byte  D_8B95C, D_8B964, D_8B96E, D_8B977, D_8B985, D_8B98C
    .4byte  D_8B991, D_8B998, D_8B9A1, D_8B9AC, D_8B9B6, D_8B9C2
    .4byte  D_8B9CD, D_8B9DB, D_8B9E0, D_8B9E9, D_8B9F2, D_7AA58
    .4byte  D_8B9FB, D_8BA09, D_8BA15, D_8BA21, D_7AA58, D_7AA58
    .4byte  D_8BA2A, D_8BA35, D_8BA43, D_8BA50, D_8BA5C, D_8BA67
    .4byte  D_8BA76, D_8BA7D

# Names of the 32 bits of "BIT" in the window ROB0_en_flag and in ROB1_en_flag.
entry   D_7A27C
    .4byte  D_8BA83, D_8BA8F, D_8BA9B, D_8BA9F, D_8BAAA, D_8BAB7
    .4byte  D_8BAC5, D_8BAD3, D_8BADF, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58

# Names of the 32 bits of "BIT" in the window ROB0_en_nage_flag and in ROB0_en_touch_nage_flag,
# ROB1_en_nage_flag, ROB1_en_touch_nage_flag.
entry   D_7A2FC
    .4byte  D_8BAE5, D_8BAEE, D_8BAF6, D_8BAFC, D_8BB05, D_8BB0A
    .4byte  D_8BB12, D_8BB1A, D_8BB23, D_8BB2D, D_8BB31, D_8BB39
    .4byte  D_8BB42, D_8BB49, D_7AA58, D_7AA58, D_8BB51, D_8BB55
    .4byte  D_8BB5D, D_8BB62, D_8BB6B, D_8BB71, D_8BB7B, D_8BB83
    .4byte  D_8BB8F, D_8BB9F, D_8BBAE, D_8BBBD, D_8BBCD, D_8BBDB
    .4byte  D_8BBEC, D_7AA58

# Names of the 32 bits of "BIT" in the window ROB0_atk_res and in ROB1_atk_res.
entry   D_7A37C
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_8BBFE
    .4byte  D_8BC09, D_8BC0D, D_8BC15, D_7AA58, D_8BC1A, D_8BC24
    .4byte  D_8BC2F, D_8BC38, D_8BC3E, D_8BC4B, D_8BC55, D_8BC60
    .4byte  D_8BC6A, D_8BC77, D_8BC7D, D_8BC84, D_8BC8F, D_8BC98
    .4byte  D_8BCA0, D_8BCA4

# Names of the 32 bits of "BIT" in the window ROB0_sankaku and in ROB1_sankaku.
entry   D_7A3FC
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_8BCAA
    .4byte  D_8BCAF, D_8BCB5, D_8BCBB, D_8BCC1, D_8BCC5, D_8BCCD
    .4byte  D_8BCD2, D_8BCD7, D_8BCDE, D_8BCE2, D_8BCE9, D_8BCF1
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_8BCF9, D_8BCFE
    .4byte  D_8BD01, D_8BD06

# Words for "*CAM_MODE" in the window CONFIG and in CAMERA_INFO, CAMERA_TEST.
entry   D_7A47C
    .4byte  D_8BD0C, D_8BD10, D_8BD15, D_8BD1E, D_8BD22, D_8BD2B
    .4byte  D_8BD35, D_8BD3A, D_8BD45, D_8BD4E, D_8BD5B, D_8BD64
    .4byte  D_8BD6B, D_8BD78, D_8BD83, D_8BD8C, D_8BD94, D_8BD9E
    .4byte  D_8BDA3, D_8BDAD, D_8BDB6, D_8BDBF, D_8BDC6, D_8BDD6
    .4byte  D_8BDE1, D_8BDEA, D_8BDEE, D_8BDFC, D_8BE05, D_8BE0F
    .4byte  D_8BE14, D_8BE22, D_8BE2E, D_8BE3A, D_8BE41, D_8BE51
    .4byte  D_8BE5C, D_8BE68, D_8BE6F, D_8BE7B, D_8BE82, D_7AA58

# Names of the 32 bits of "BIT" in the window CPU0_flag and in CPU1_flag.
entry   D_7A524
    .4byte  D_8BE88, D_8BE91, D_8BE9C, D_8BEA5, D_8BEAE, D_8BEBA
    .4byte  D_8BEC7, D_8BED2, D_8BEDE, D_8BEE7, D_8BEF2, D_8BEFC
    .4byte  D_8BF0A, D_8BF14, D_8BF1D, D_8BF2C, D_8BF34, D_8BF3D
    .4byte  D_8BF48, D_8BF51, D_8BF60, D_8BF69, D_8BF72, D_8BF7A
    .4byte  D_8BF87, D_8BF99, D_8BFA4, D_8BFB2, D_7AA58, D_8BFBC
    .4byte  D_8BFC9, D_8BFD8

# Words for "mode_name" in the window ROB0_REPRAM and in CPU0.
entry   D_7A5A4
    .4byte  D_8BFE1, D_8BFED, D_8BFFB, D_8C008, D_8C016, D_8C020
    .4byte  D_8C02C, D_8C03B, D_8C045, D_8C051, D_8C05C, D_8C066
    .4byte  D_8C071, D_8C081, D_8C08C, D_8C098, D_7AA58

# Words for "MODE_NAME" in the window MODE_INFO.
entry   D_7A5E8
    .4byte  D_8C0A7, D_8C0B3, D_8C0BF, D_8C0C7, D_8C0CF, D_8C0D7
    .4byte  D_8C0DF, D_8C0E8, D_8C0F1, D_8C0FE, D_8C10B, D_8C117
    .4byte  D_8C123, D_8C12E, D_8C139, D_8C142, D_8C14B, D_8C157
    .4byte  D_8C163, D_8C16C, D_8C175, D_8C17E, D_8C187, D_8C192

# Words for "GAME_SUB_MODE" in the window MODE_INFO.
entry   D_7A648
    .4byte  D_8C19D, D_8C1AC, D_8C1BA, D_8C1C9, D_8C1D8, D_8C1E2
    .4byte  D_8C1EC, D_8C1F4, D_8C201, D_8C209, D_8C213, D_8C21D
    .4byte  D_8C227, D_8C231, D_8C237, D_8C241, D_8C24C, D_8C257
    .4byte  D_8C25F, D_8C267

# Words for "SEL_SUB_MODE" in the window MODE_INFO.
entry   D_7A698
    .4byte  D_8C275, D_8C27F, D_8C286, D_8C294, D_8C2A2, D_8C2AD
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58

# Words for "ADV_SUB_MODE" in the window MODE_INFO.
entry   D_7A6E8
    .4byte  D_8C2B8, D_8C2C9, D_8C2DA, D_8C2E7, D_8C2F4, D_8C302
    .4byte  D_8C310, D_8C320, D_8C32F, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58

# Words for "NAME_SUB_MODE" in the window MODE_INFO.
entry   D_7A738
    .4byte  D_8C33E, D_8C34E, D_8C35E, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58

# Names of the 32 bits of "BIT" in the window ROB0_tire_flag and in ROB1_tire_flag.
entry   D_7A788
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_7AA58
    .4byte  D_7AA58, D_7AA58, D_7AA58, D_7AA58, D_8C36E, D_8C37B
    .4byte  D_8C388, D_8C395

# Names of the 32 bits of "BIT" in the window ROB0_get_on and in ROB1_get_on.
entry   D_7A808
    .4byte  D_8C3A2, D_8C3A9, D_8C3B0, D_8C3B4, D_8C3BD, D_8C3C6
    .4byte  D_8C3CE, D_8C3D6, D_8C3DB, D_8C3E4, D_8C3ED, D_8C3F5
    .4byte  D_8C3FD, D_8C402, D_8C407, D_8C410, D_8C419, D_8C422
    .4byte  D_8C42B, D_8C434, D_8C43A, D_8C440, D_8C449, D_8C452
    .4byte  D_8C45B, D_8C464, D_8C46D, D_8C473, D_8C479, D_8C482
    .4byte  D_8C48B, D_8C494

# Words for "chute_type" in the window COIN.
entry   D_7A888
    .4byte  D_8C49D, D_8C4A4, D_8C4AF, D_8C4B6

# Words for "*zanzou_unit" in the window ZANZOU.
entry   D_7A898
    .4byte  D_8C4BD, D_8C4CC, D_8C4DB, D_8C4EB, D_8C4FB, D_8C50B
    .4byte  D_8C51B, D_8C52B, D_8C53B, D_8C549, D_8C559

# Words for "*cv_name" in the window CV_TEST.
entry   D_7A8C4
    .4byte  D_8C569, D_8C573, D_8C57D, D_8C587, D_8C591, D_8C59B
    .4byte  D_8C5A5, D_8C5AF, D_8C5B9, D_8C5C2, D_8C5CB, D_8C5D4
    .4byte  D_8C5DD, D_8C5E6, D_8C5EE, D_8C5F6, D_8C5FE, D_8C606
    .4byte  D_8C60E, D_8C618, D_8C61F

# Words for "*char_name" in the window CV_TEST.
entry   D_7A918
    .4byte  D_8C627, D_8C62D, D_8C632, D_8C638, D_8C63E, D_8C645
    .4byte  D_8C64A, D_8C650, D_8C656, D_8C65D, D_8C660, D_8C668
    .4byte  D_8C66F, D_8C675, D_8C67A, D_8C681

# Words for "act_name" in the window ROB0_INFO and in ROB0_REPRAM.
entry   D_7A958
    .4byte  D_8C686, D_8C68D, D_8C693, D_8C69B, D_8C6A0, D_8C6A6
    .4byte  D_8C6AE, D_8C6B7, D_8C6BC, D_8C6C5, D_8C6CE, D_8C6D3
    .4byte  D_8C6D8, D_8C6DD, D_8C6E6, D_8C6ED, D_8C6F3, D_8C6F7
    .4byte  D_8C6FC, D_8C708, D_8C710, D_8C717, D_8C720, D_8C728
    .4byte  D_8C733, D_8C738, D_8C73E, D_8C745, D_8C74B, D_8C753
    .4byte  D_8C759, D_8C763, D_8C76F, D_8C77A, D_8C78A, D_8C793
    .4byte  D_8C7A3, D_8C7AB, D_8C7B8, D_8C7C2, D_8C7D0, D_8C7DD
    .4byte  D_8C7EA, D_8C7F9, D_8C805, D_8C80D, D_8C819, D_8C829
    .4byte  D_8C834, D_8C83F, D_8C84B

# Words for "message" in the window DAMAGE_INFO.
entry   D_7AA24
    .4byte  D_7AA58, D_8C850, D_8C854, D_8C85E, D_8C868, D_8C870
    .4byte  D_8C875, D_8C882, D_8C88D, D_8C8A0, D_8C8AB

# Words for "*cam_fix?" in the window DEBUG_REPLAY.
entry   D_7AA50
    .4byte  D_8C8B6, D_8C8BD

entry   D_7AA58
    .asciz  "********"
    .balign 4
    .4byte  D_8C904, D_8C90A, D_8C910, D_8C916, D_8C91C, D_8C922
    .4byte  D_8C928, D_8C92E, D_8C934, D_8C93A, D_8C940, D_8C946
    .4byte  D_8C94C, D_8C952, D_8C958, D_8C95E

# Words for "*FONT" in the window CONFIG.
entry   D_7AAA4
    .4byte  D_8C8C4, D_8C8CD

# Words for "*COLOR 0" in the window CONFIG.
entry   D_7AAAC
    .4byte  D_8C8D4, D_8C8DA, D_8C8DE, D_8C8E3, D_8C8E8, D_8C8EE
    .4byte  D_8C8F7, D_8C8FE

# Bounds of a line of the debug windows, low and high.
entry   D_7AACC
    .space  4

entry   D_7AAD0
    .4byte  16
