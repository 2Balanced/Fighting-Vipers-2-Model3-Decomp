/* RODATA 0x8E000 */
# What the computer player does
#
# For each of the 684 sequences the buttons of its steps, then the frames each step lasts; then the
# entries that the lists in cpu.s point to: up to four sequences, ended by 0.

    .include "asm.inc"

    .section .rodata

entry   sequence_0_buttons
    .byte   255, 255

entry   sequence_1_buttons
    .byte   1, 255

entry   sequence_2_buttons
    .byte   1, 0, 1, 255

entry   sequence_3_buttons
    .byte   1, 0, 65, 255

entry   sequence_4_buttons
    .byte   1, 0, 65, 0, 1, 255

entry   sequence_5_buttons
    .byte   1, 0, 65, 0, 1, 0, 2, 255

entry   sequence_6_buttons
    .byte   1, 0, 81, 255

entry   sequence_7_buttons
    .byte   1, 0, 81, 0, 2, 255

entry   sequence_8_buttons
    .byte   1, 0, 81, 0, 2, 0, 4, 255

entry   sequence_9_buttons
    .byte   1, 0, 2, 255

entry   sequence_10_buttons
    .byte   1, 0, 2, 0, 1, 255

entry   sequence_11_buttons
    .byte   1, 0, 2, 0, 2, 255

entry   sequence_12_buttons
    .byte   1, 0, 2, 0, 18, 255

entry   sequence_13_buttons
    .byte   1, 0, 2, 0, 2, 0, 2, 255

entry   sequence_14_buttons
    .byte   1, 0, 2, 0, 4, 255

entry   sequence_15_buttons
    .byte   1, 0, 2, 0, 7, 255

entry   sequence_16_buttons
    .byte   1, 0, 18, 255

entry   sequence_17_buttons
    .byte   1, 0, 7, 255

entry   sequence_18_buttons
    .byte   1, 0, 1, 0, 1, 255

entry   sequence_19_buttons
    .byte   1, 0, 1, 0, 65, 255

entry   sequence_20_buttons
    .byte   1, 0, 1, 0, 65, 0, 2, 255

entry   sequence_21_buttons
    .byte   1, 0, 1, 0, 65, 0, 66, 255

entry   sequence_22_buttons
    .byte   1, 0, 1, 0, 65, 0, 162, 255

entry   sequence_23_buttons
    .byte   1, 0, 1, 0, 65, 0, 4, 255

entry   sequence_24_buttons
    .byte   1, 0, 1, 0, 65, 64, 65, 255

entry   sequence_25_buttons
    .byte   1, 0, 1, 0, 65, 0, 129, 255

entry   sequence_26_buttons
    .byte   1, 0, 1, 0, 129, 255

entry   sequence_27_buttons
    .byte   1, 0, 1, 0, 33, 255

entry   sequence_28_buttons
    .byte   1, 0, 1, 0, 17, 255

entry   sequence_29_buttons
    .byte   1, 0, 1, 0, 2, 255

entry   sequence_30_buttons
    .byte   1, 0, 1, 0, 2, 0, 2, 255

entry   sequence_31_buttons
    .byte   1, 0, 1, 0, 66, 255

entry   sequence_32_buttons
    .byte   1, 0, 1, 0, 66, 0, 2, 255

entry   sequence_33_buttons
    .byte   1, 0, 1, 0, 66, 0, 2, 255

entry   sequence_34_buttons
    .byte   1, 0, 1, 0, 66, 0, 1, 255

entry   sequence_35_buttons
    .byte   1, 0, 1, 0, 66, 0, 1, 0, 65, 255

entry   sequence_36_buttons
    .byte   1, 0, 1, 0, 66, 0, 1, 0, 65, 0, 128, 144, 16, 80, 65, 255

entry   sequence_37_buttons
    .byte   1, 0, 1, 0, 18, 255

entry   sequence_38_buttons
    .byte   1, 0, 1, 0, 18, 0, 2, 255

entry   sequence_39_buttons
    .byte   1, 0, 1, 0, 18, 0, 2, 255

entry   sequence_40_buttons
    .byte   1, 0, 1, 0, 18, 0, 4, 255

entry   sequence_41_buttons
    .byte   1, 0, 1, 0, 18, 0, 2, 0, 4, 255

entry   sequence_42_buttons
    .byte   1, 0, 1, 0, 1, 0, 2, 255

entry   sequence_43_buttons
    .byte   1, 0, 1, 0, 1, 0, 65, 255

entry   sequence_44_buttons
    .byte   1, 0, 1, 0, 1, 0, 2, 255

entry   sequence_45_buttons
    .byte   1, 0, 1, 0, 65, 0, 130, 255

entry   sequence_46_buttons
    .byte   1, 0, 1, 0, 129, 0, 2, 255

entry   sequence_47_buttons
    .byte   1, 0, 1, 0, 33, 0, 2, 255

entry   sequence_48_buttons
    .byte   1, 0, 1, 0, 1, 0, 66, 255

entry   sequence_49_buttons
    .byte   1, 0, 1, 0, 1, 0, 64, 0, 66, 255

entry   sequence_50_buttons
    .byte   1, 0, 1, 0, 1, 0, 130, 255

entry   sequence_51_buttons
    .byte   1, 0, 1, 0, 1, 0, 162, 255

entry   sequence_52_buttons
    .byte   1, 0, 1, 0, 1, 0, 162, 255

entry   sequence_53_buttons
    .byte   1, 0, 1, 0, 1, 0, 18, 255

entry   sequence_54_buttons
    .byte   1, 0, 1, 0, 1, 0, 18, 0, 4, 255

entry   sequence_55_buttons
    .byte   1, 0, 1, 0, 1, 0, 1, 255

entry   sequence_56_buttons
    .byte   1, 0, 1, 0, 1, 0, 1, 0, 1, 255

entry   sequence_57_buttons
    .byte   1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 255

entry   sequence_58_buttons
    .byte   1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 65, 255

entry   sequence_59_buttons
    .byte   65, 255

entry   sequence_60_buttons
    .byte   65, 0, 7, 255

entry   sequence_61_buttons
    .byte   65, 0, 81, 255

entry   sequence_62_buttons
    .byte   65, 64, 65, 255

entry   sequence_63_buttons
    .byte   65, 64, 65, 0, 4, 255

entry   sequence_64_buttons
    .byte   65, 0, 129, 255

entry   sequence_65_buttons
    .byte   65, 0, 128, 65, 255

entry   sequence_66_buttons
    .byte   65, 0, 1, 255

entry   sequence_67_buttons
    .byte   65, 0, 1, 0, 16, 65, 255

entry   sequence_68_buttons
    .byte   65, 0, 1, 0, 1, 255

entry   sequence_69_buttons
    .byte   65, 0, 1, 0, 1, 255

entry   sequence_70_buttons
    .byte   65, 0, 1, 0, 1, 0, 1, 255

entry   sequence_71_buttons
    .byte   65, 0, 1, 0, 1, 0, 1, 0, 1, 255

entry   sequence_72_buttons
    .byte   65, 0, 1, 0, 2, 255

entry   sequence_73_buttons
    .byte   65, 0, 1, 0, 66, 255

entry   sequence_74_buttons
    .byte   65, 0, 1, 0, 130, 255

entry   sequence_75_buttons
    .byte   65, 0, 1, 0, 18, 255

entry   sequence_76_buttons
    .byte   65, 0, 1, 0, 7, 255

entry   sequence_77_buttons
    .byte   65, 0, 1, 0, 1, 0, 2, 255

entry   sequence_78_buttons
    .byte   65, 0, 2, 255

entry   sequence_79_buttons
    .byte   65, 0, 2, 0, 1, 255

entry   sequence_80_buttons
    .byte   65, 0, 2, 0, 1, 0, 70, 255

entry   sequence_81_buttons
    .byte   65, 0, 2, 0, 1, 0, 22, 255

entry   sequence_82_buttons
    .byte   65, 0, 130, 255

entry   sequence_83_buttons
    .byte   65, 0, 162, 255

entry   sequence_84_buttons
    .byte   65, 0, 3, 255

entry   sequence_85_buttons
    .byte   65, 0, 3, 0, 1, 255

entry   sequence_86_buttons
    .byte   65, 0, 3, 0, 1, 0, 80, 0, 85, 255

entry   sequence_87_buttons
    .byte   129, 255

entry   sequence_88_buttons
    .byte   129, 0, 2, 255

entry   sequence_89_buttons
    .byte   129, 0, 1, 255

entry   sequence_90_buttons
    .byte   129, 0, 1, 0, 2, 255

entry   sequence_91_buttons
    .byte   17, 255

entry   sequence_92_buttons
    .byte   17, 0, 1, 255

entry   sequence_93_buttons
    .byte   17, 0, 1, 0, 16, 80, 65, 255

entry   sequence_94_buttons
    .byte   17, 0, 1, 0, 1, 255

entry   sequence_95_buttons
    .byte   17, 0, 1, 0, 1, 0, 1, 255

entry   sequence_96_buttons
    .byte   17, 0, 1, 0, 1, 0, 1, 0, 1, 255

entry   sequence_97_buttons
    .byte   17, 0, 2, 255

entry   sequence_98_buttons
    .byte   17, 0, 2, 255

entry   sequence_99_buttons
    .byte   33, 255

entry   sequence_100_buttons
    .byte   64, 65, 255

entry   sequence_101_buttons
    .byte   128, 129, 255

entry   sequence_102_buttons
    .byte   16, 17, 255

entry   sequence_103_buttons
    .byte   32, 33, 255

entry   sequence_104_buttons
    .byte   97, 255

entry   sequence_105_buttons
    .byte   97, 0, 1, 0, 18, 0, 2, 255

entry   sequence_106_buttons
    .byte   81, 255

entry   sequence_107_buttons
    .byte   81, 0, 2, 255

entry   sequence_108_buttons
    .byte   81, 0, 66, 255

entry   sequence_109_buttons
    .byte   81, 0, 3, 255

entry   sequence_110_buttons
    .byte   81, 0, 3, 0, 2, 255

entry   sequence_111_buttons
    .byte   81, 80, 81, 255

entry   sequence_112_buttons
    .byte   81, 80, 81, 80, 81, 255

entry   sequence_113_buttons
    .byte   81, 0, 1, 255

entry   sequence_114_buttons
    .byte   81, 0, 1, 0, 1, 255

entry   sequence_115_buttons
    .byte   81, 0, 1, 0, 1, 0, 1, 255

entry   sequence_116_buttons
    .byte   81, 0, 1, 0, 1, 0, 1, 0, 2, 255

entry   sequence_117_buttons
    .byte   81, 0, 1, 0, 1, 0, 1, 0, 64, 0, 66, 255

entry   sequence_118_buttons
    .byte   81, 0, 1, 0, 1, 0, 1, 0, 162, 255

entry   sequence_119_buttons
    .byte   81, 0, 1, 0, 65, 255

entry   sequence_120_buttons
    .byte   81, 0, 1, 0, 2, 255

entry   sequence_121_buttons
    .byte   81, 0, 1, 0, 1, 0, 2, 255

entry   sequence_122_buttons
    .byte   81, 0, 1, 0, 1, 0, 18, 255

entry   sequence_123_buttons
    .byte   81, 0, 1, 0, 1, 0, 64, 0, 66, 255

entry   sequence_124_buttons
    .byte   81, 0, 1, 0, 1, 0, 130, 255

entry   sequence_125_buttons
    .byte   81, 0, 1, 0, 1, 0, 66, 255

entry   sequence_126_buttons
    .byte   81, 0, 7, 255

entry   sequence_127_buttons
    .byte   81, 0, 7, 0, 1, 255

entry   sequence_128_buttons
    .byte   81, 0, 7, 0, 1, 0, 1, 255

entry   sequence_129_buttons
    .byte   161, 255

entry   sequence_130_buttons
    .byte   145, 255

entry   sequence_131_buttons
    .byte   145, 0, 1, 255

entry   sequence_132_buttons
    .byte   145, 0, 2, 255

entry   sequence_133_buttons
    .byte   145, 0, 1, 0, 1, 255

entry   sequence_134_buttons
    .byte   145, 0, 1, 0, 129, 255

entry   sequence_135_buttons
    .byte   145, 0, 1, 0, 2, 255

entry   sequence_136_buttons
    .byte   145, 0, 1, 0, 1, 0, 2, 255

entry   sequence_137_buttons
    .byte   145, 0, 1, 0, 1, 0, 2, 255

entry   sequence_138_buttons
    .byte   145, 0, 1, 0, 1, 0, 130, 255

entry   sequence_139_buttons
    .byte   145, 0, 1, 0, 1, 0, 162, 255

entry   sequence_140_buttons
    .byte   145, 0, 1, 0, 1, 0, 162, 255

entry   sequence_141_buttons
    .byte   145, 0, 1, 0, 129, 0, 2, 255

entry   sequence_142_buttons
    .byte   145, 0, 1, 0, 129, 0, 2, 255

entry   sequence_143_buttons
    .byte   145, 16, 18, 255

entry   sequence_144_buttons
    .byte   144, 145, 255

entry   sequence_145_buttons
    .byte   144, 145, 144, 145, 255

entry   sequence_146_buttons
    .byte   128, 65, 255

entry   sequence_147_buttons
    .byte   128, 65, 0, 1, 255

entry   sequence_148_buttons
    .byte   128, 65, 0, 1, 0, 1, 255

entry   sequence_149_buttons
    .byte   64, 129, 255

entry   sequence_150_buttons
    .byte   128, 0, 64, 0, 65, 255

entry   sequence_151_buttons
    .byte   64, 17, 255

entry   sequence_152_buttons
    .byte   128, 17, 255

entry   sequence_153_buttons
    .byte   128, 81, 255

entry   sequence_154_buttons
    .byte   128, 81, 0, 1, 255

entry   sequence_155_buttons
    .byte   144, 65, 255

entry   sequence_156_buttons
    .byte   64, 0, 65, 255

entry   sequence_157_buttons
    .byte   64, 0, 65, 0, 2, 255

entry   sequence_158_buttons
    .byte   64, 0, 65, 0, 2, 0, 2, 255

entry   sequence_159_buttons
    .byte   64, 0, 65, 0, 2, 0, 2, 0, 2, 255

entry   sequence_160_buttons
    .byte   64, 0, 65, 0, 2, 0, 2, 0, 18, 255

entry   sequence_161_buttons
    .byte   64, 0, 65, 0, 2, 0, 2, 0, 66, 255

entry   sequence_162_buttons
    .byte   64, 0, 65, 0, 2, 0, 2, 0, 7, 255

entry   sequence_163_buttons
    .byte   64, 0, 65, 0, 2, 0, 2, 0, 7, 0, 2, 255

entry   sequence_164_buttons
    .byte   64, 0, 65, 0, 2, 0, 2, 0, 7, 0, 2, 255

entry   sequence_165_buttons
    .byte   64, 0, 65, 0, 2, 0, 2, 0, 7, 0, 2, 255

entry   sequence_166_buttons
    .byte   64, 0, 65, 0, 2, 0, 2, 0, 7, 0, 18, 255

entry   sequence_167_buttons
    .byte   64, 0, 65, 0, 65, 255

entry   sequence_168_buttons
    .byte   64, 0, 65, 0, 65, 255

entry   sequence_169_buttons
    .byte   64, 0, 65, 0, 1, 255

entry   sequence_170_buttons
    .byte   64, 0, 65, 0, 1, 0, 1, 255

entry   sequence_171_buttons
    .byte   64, 0, 65, 0, 65, 255

entry   sequence_172_buttons
    .byte   128, 0, 129, 255

entry   sequence_173_buttons
    .byte   128, 0, 129, 0, 6, 255

entry   sequence_174_buttons
    .byte   128, 0, 129, 0, 3, 255

entry   sequence_175_buttons
    .byte   16, 0, 17, 255

entry   sequence_176_buttons
    .byte   80, 0, 81, 255

entry   sequence_177_buttons
    .byte   80, 0, 81, 0, 1, 255

entry   sequence_178_buttons
    .byte   80, 0, 81, 0, 1, 0, 1, 255

entry   sequence_179_buttons
    .byte   80, 0, 81, 0, 1, 0, 2, 255

entry   sequence_180_buttons
    .byte   80, 0, 81, 0, 1, 0, 7, 255

entry   sequence_181_buttons
    .byte   80, 0, 81, 0, 1, 0, 23, 255

entry   sequence_182_buttons
    .byte   80, 0, 81, 0, 1, 0, 1, 0, 1, 255

entry   sequence_183_buttons
    .byte   80, 0, 81, 0, 1, 0, 1, 0, 2, 255

entry   sequence_184_buttons
    .byte   80, 0, 81, 0, 1, 0, 1, 0, 1, 0, 2, 255

entry   sequence_185_buttons
    .byte   80, 0, 81, 0, 1, 0, 1, 0, 1, 0, 18, 255

entry   sequence_186_buttons
    .byte   80, 0, 81, 0, 1, 0, 1, 0, 1, 0, 64, 0, 66, 255

entry   sequence_187_buttons
    .byte   80, 0, 81, 0, 1, 0, 1, 0, 1, 0, 130, 255

entry   sequence_188_buttons
    .byte   80, 0, 81, 0, 1, 0, 1, 0, 1, 0, 162, 255

entry   sequence_189_buttons
    .byte   80, 0, 81, 0, 17, 255

entry   sequence_190_buttons
    .byte   80, 0, 81, 0, 17, 0, 1, 255

entry   sequence_191_buttons
    .byte   80, 0, 81, 0, 17, 0, 17, 255

entry   sequence_192_buttons
    .byte   80, 0, 81, 0, 2, 255

entry   sequence_193_buttons
    .byte   80, 0, 81, 0, 6, 255

entry   sequence_194_buttons
    .byte   64, 16, 81, 0, 6, 0, 135, 255

entry   sequence_195_buttons
    .byte   64, 16, 81, 0, 6, 0, 71, 255

entry   sequence_196_buttons
    .byte   144, 0, 145, 255

entry   sequence_197_buttons
    .byte   16, 65, 255

entry   sequence_198_buttons
    .byte   16, 128, 65, 255

entry   sequence_199_buttons
    .byte   16, 80, 65, 255

entry   sequence_200_buttons
    .byte   144, 80, 81, 255

entry   sequence_201_buttons
    .byte   144, 80, 81, 255

entry   sequence_202_buttons
    .byte   64, 16, 81, 255

entry   sequence_203_buttons
    .byte   64, 16, 81, 0, 64, 16, 81, 255

entry   sequence_204_buttons
    .byte   64, 16, 81, 0, 64, 0, 65, 255

entry   sequence_205_buttons
    .byte   64, 16, 81, 0, 2, 255

entry   sequence_206_buttons
    .byte   64, 16, 81, 0, 6, 255

entry   sequence_207_buttons
    .byte   64, 16, 81, 0, 4, 255

entry   sequence_208_buttons
    .byte   64, 16, 81, 0, 4, 0, 1, 255

entry   sequence_209_buttons
    .byte   64, 16, 81, 0, 4, 0, 2, 255

entry   sequence_210_buttons
    .byte   64, 16, 81, 0, 4, 0, 2, 255

entry   sequence_211_buttons
    .byte   64, 16, 81, 0, 4, 0, 18, 255

entry   sequence_212_buttons
    .byte   64, 16, 81, 0, 4, 0, 18, 0, 2, 255

entry   sequence_213_buttons
    .byte   128, 16, 145, 255

entry   sequence_214_buttons
    .byte   128, 16, 145, 0, 1, 255

entry   sequence_215_buttons
    .byte   128, 16, 145, 0, 64, 16, 81, 255

entry   sequence_216_buttons
    .byte   16, 128, 65, 255

entry   sequence_217_buttons
    .byte   16, 65, 255

entry   sequence_218_buttons
    .byte   16, 80, 65, 255

entry   sequence_219_buttons
    .byte   16, 80, 65, 128, 1, 255

entry   sequence_220_buttons
    .byte   128, 144, 16, 80, 65, 255

entry   sequence_221_buttons
    .byte   128, 144, 16, 80, 65, 16, 255

entry   sequence_222_buttons
    .byte   16, 0, 16, 0, 16, 0, 18, 255

entry   sequence_223_buttons
    .byte   16, 0, 16, 0, 16, 0, 16, 0, 18, 255

entry   sequence_224_buttons
    .byte   16, 0, 16, 0, 16, 0, 16, 0, 2, 1, 2, 255

entry   sequence_225_buttons
    .byte   16, 0, 16, 0, 16, 0, 16, 0, 2, 1, 18, 255

entry   sequence_226_buttons
    .byte   16, 0, 16, 0, 16, 0, 16, 0, 2, 1, 18, 0, 2, 255

entry   sequence_227_buttons
    .byte   16, 0, 16, 0, 16, 0, 16, 0, 2, 1, 18, 4, 255

entry   sequence_228_buttons
    .byte   16, 0, 16, 0, 16, 0, 16, 0, 2, 1, 18, 0, 2, 4, 255

entry   sequence_229_buttons
    .byte   16, 0, 16, 0, 16, 0, 16, 66, 255

entry   sequence_230_buttons
    .byte   16, 0, 16, 0, 16, 0, 16, 2, 1, 255

entry   sequence_231_buttons
    .byte   80, 81, 255

entry   sequence_232_buttons
    .byte   80, 81, 80, 83, 255

entry   sequence_233_buttons
    .byte   80, 81, 0, 1, 255

entry   sequence_234_buttons
    .byte   80, 81, 0, 1, 0, 1, 255

entry   sequence_235_buttons
    .byte   80, 81, 0, 1, 0, 2, 255

entry   sequence_236_buttons
    .byte   80, 81, 0, 1, 0, 1, 0, 1, 255

entry   sequence_237_buttons
    .byte   80, 81, 0, 1, 0, 1, 0, 2, 255

entry   sequence_238_buttons
    .byte   80, 81, 0, 1, 0, 1, 0, 1, 0, 2, 255

entry   sequence_239_buttons
    .byte   80, 81, 0, 1, 0, 1, 0, 1, 0, 18, 255

entry   sequence_240_buttons
    .byte   80, 81, 0, 1, 0, 1, 0, 1, 0, 130, 255

entry   sequence_241_buttons
    .byte   64, 80, 16, 144, 129, 255

entry   sequence_242_buttons
    .byte   64, 80, 16, 144, 129, 0, 1, 255

entry   sequence_243_buttons
    .byte   64, 80, 16, 144, 128, 3, 255

entry   sequence_244_buttons
    .byte   64, 80, 16, 144, 130, 255

entry   sequence_245_buttons
    .byte   164, 80, 81, 255

entry   sequence_246_buttons
    .byte   2, 255

entry   sequence_247_buttons
    .byte   2, 0, 4, 255

entry   sequence_248_buttons
    .byte   2, 0, 1, 255

entry   sequence_249_buttons
    .byte   2, 0, 1, 0, 1, 255

entry   sequence_250_buttons
    .byte   2, 0, 1, 0, 2, 255

entry   sequence_251_buttons
    .byte   2, 0, 1, 0, 2, 0, 1, 255

entry   sequence_252_buttons
    .byte   2, 0, 1, 0, 2, 0, 2, 255

entry   sequence_253_buttons
    .byte   2, 0, 1, 0, 2, 0, 4, 255

entry   sequence_254_buttons
    .byte   2, 0, 1, 0, 2, 0, 2, 255

entry   sequence_255_buttons
    .byte   2, 0, 1, 0, 18, 255

entry   sequence_256_buttons
    .byte   2, 0, 1, 0, 1, 0, 1, 255

entry   sequence_257_buttons
    .byte   2, 0, 1, 0, 1, 0, 2, 255

entry   sequence_258_buttons
    .byte   2, 0, 1, 0, 1, 0, 162, 255

entry   sequence_259_buttons
    .byte   2, 0, 1, 0, 1, 0, 1, 0, 1, 255

entry   sequence_260_buttons
    .byte   2, 0, 1, 0, 1, 0, 1, 0, 2, 255

entry   sequence_261_buttons
    .byte   2, 0, 1, 0, 1, 0, 1, 0, 18, 255

entry   sequence_262_buttons
    .byte   2, 0, 1, 0, 1, 0, 1, 0, 162, 255

entry   sequence_263_buttons
    .byte   2, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 255

entry   sequence_264_buttons
    .byte   2, 0, 2, 255

entry   sequence_265_buttons
    .byte   2, 0, 2, 255

entry   sequence_266_buttons
    .byte   2, 0, 2, 0, 2, 255

entry   sequence_267_buttons
    .byte   2, 0, 2, 0, 18, 255

entry   sequence_268_buttons
    .byte   2, 0, 18, 255

entry   sequence_269_buttons
    .byte   2, 0, 2, 0, 1, 255

entry   sequence_270_buttons
    .byte   2, 0, 2, 0, 17, 255

entry   sequence_271_buttons
    .byte   2, 0, 6, 255

entry   sequence_272_buttons
    .byte   2, 0, 6, 0, 2, 255

entry   sequence_273_buttons
    .byte   2, 0, 6, 0, 18, 255

entry   sequence_274_buttons
    .byte   2, 0, 162, 255

entry   sequence_275_buttons
    .byte   66, 255

entry   sequence_276_buttons
    .byte   66, 0, 2, 255

entry   sequence_277_buttons
    .byte   66, 0, 4, 255

entry   sequence_278_buttons
    .byte   66, 0, 7, 255

entry   sequence_279_buttons
    .byte   130, 255

entry   sequence_280_buttons
    .byte   130, 128, 129, 255

entry   sequence_281_buttons
    .byte   18, 255

entry   sequence_282_buttons
    .byte   18, 0, 1, 255

entry   sequence_283_buttons
    .byte   18, 0, 1, 0, 80, 0, 85, 255

entry   sequence_284_buttons
    .byte   18, 0, 2, 255

entry   sequence_285_buttons
    .byte   18, 0, 2, 0, 2, 255

entry   sequence_286_buttons
    .byte   18, 0, 2, 0, 17, 255

entry   sequence_287_buttons
    .byte   18, 0, 2, 0, 18, 255

entry   sequence_288_buttons
    .byte   18, 0, 18, 255

entry   sequence_289_buttons
    .byte   18, 0, 6, 255

entry   sequence_290_buttons
    .byte   18, 0, 6, 255

entry   sequence_291_buttons
    .byte   18, 0, 2, 255

entry   sequence_292_buttons
    .byte   18, 0, 6, 255

entry   sequence_293_buttons
    .byte   34, 255

entry   sequence_294_buttons
    .byte   34, 0, 2, 255

entry   sequence_295_buttons
    .byte   64, 66, 255

entry   sequence_296_buttons
    .byte   128, 130, 255

entry   sequence_297_buttons
    .byte   16, 18, 255

entry   sequence_298_buttons
    .byte   16, 18, 16, 18, 255

entry   sequence_299_buttons
    .byte   16, 18, 16, 18, 16, 18, 255

entry   sequence_300_buttons
    .byte   16, 18, 16, 18, 16, 18, 16, 22, 255

entry   sequence_301_buttons
    .byte   32, 34, 255

entry   sequence_302_buttons
    .byte   98, 255

entry   sequence_303_buttons
    .byte   98, 0, 33, 255

entry   sequence_304_buttons
    .byte   98, 0, 98, 255

entry   sequence_305_buttons
    .byte   98, 0, 162, 255

entry   sequence_306_buttons
    .byte   98, 0, 2, 255

entry   sequence_307_buttons
    .byte   82, 255

entry   sequence_308_buttons
    .byte   82, 0, 4, 255

entry   sequence_309_buttons
    .byte   82, 0, 1, 255

entry   sequence_310_buttons
    .byte   82, 0, 1, 0, 70, 255

entry   sequence_311_buttons
    .byte   82, 0, 1, 0, 22, 255

entry   sequence_312_buttons
    .byte   82, 0, 65, 255

entry   sequence_313_buttons
    .byte   82, 0, 65, 0, 128, 65, 255

entry   sequence_314_buttons
    .byte   82, 0, 2, 255

entry   sequence_315_buttons
    .byte   82, 0, 2, 0, 66, 255

entry   sequence_316_buttons
    .byte   82, 0, 2, 0, 66, 255

entry   sequence_317_buttons
    .byte   82, 0, 2, 0, 66, 255

entry   sequence_318_buttons
    .byte   82, 0, 2, 0, 130, 255

entry   sequence_319_buttons
    .byte   82, 0, 2, 0, 2, 255

entry   sequence_320_buttons
    .byte   82, 0, 2, 0, 1, 255

entry   sequence_321_buttons
    .byte   82, 0, 2, 0, 18, 255

entry   sequence_322_buttons
    .byte   82, 0, 18, 255

entry   sequence_323_buttons
    .byte   82, 0, 66, 255

entry   sequence_324_buttons
    .byte   82, 0, 64, 0, 66, 255

entry   sequence_325_buttons
    .byte   162, 255

entry   sequence_326_buttons
    .byte   162, 0, 66, 255

entry   sequence_327_buttons
    .byte   146, 255

entry   sequence_328_buttons
    .byte   146, 0, 2, 255

entry   sequence_329_buttons
    .byte   146, 0, 4, 255

entry   sequence_330_buttons
    .byte   146, 0, 2, 0, 4, 255

entry   sequence_331_buttons
    .byte   128, 66, 255

entry   sequence_332_buttons
    .byte   64, 130, 255

entry   sequence_333_buttons
    .byte   64, 18, 255

entry   sequence_334_buttons
    .byte   128, 18, 255

entry   sequence_335_buttons
    .byte   64, 0, 66, 255

entry   sequence_336_buttons
    .byte   64, 0, 66, 0, 4, 255

entry   sequence_337_buttons
    .byte   64, 0, 66, 0, 2, 0, 18, 255

entry   sequence_338_buttons
    .byte   64, 0, 66, 0, 2, 255

entry   sequence_339_buttons
    .byte   64, 0, 66, 0, 34, 255

entry   sequence_340_buttons
    .byte   128, 0, 130, 255

entry   sequence_341_buttons
    .byte   16, 0, 18, 255

entry   sequence_342_buttons
    .byte   80, 0, 82, 255

entry   sequence_343_buttons
    .byte   144, 0, 146, 255

entry   sequence_344_buttons
    .byte   16, 18, 255

entry   sequence_345_buttons
    .byte   16, 18, 0, 2, 255

entry   sequence_346_buttons
    .byte   16, 18, 0, 2, 0, 1, 255

entry   sequence_347_buttons
    .byte   16, 18, 0, 2, 0, 2, 255

entry   sequence_348_buttons
    .byte   16, 18, 0, 2, 0, 18, 255

entry   sequence_349_buttons
    .byte   16, 0, 2, 255

entry   sequence_350_buttons
    .byte   16, 0, 2, 0, 2, 255

entry   sequence_351_buttons
    .byte   16, 0, 2, 0, 162, 255

entry   sequence_352_buttons
    .byte   16, 0, 2, 0, 6, 255

entry   sequence_353_buttons
    .byte   16, 66, 255

entry   sequence_354_buttons
    .byte   16, 66, 0, 2, 255

entry   sequence_355_buttons
    .byte   16, 66, 0, 2, 255

entry   sequence_356_buttons
    .byte   16, 128, 66, 255

entry   sequence_357_buttons
    .byte   16, 80, 66, 255

entry   sequence_358_buttons
    .byte   16, 80, 66, 255

entry   sequence_359_buttons
    .byte   64, 16, 82, 255

entry   sequence_360_buttons
    .byte   128, 144, 16, 80, 66, 255

entry   sequence_361_buttons
    .byte   128, 144, 16, 80, 64, 18, 255

entry   sequence_362_buttons
    .byte   4, 36, 18, 255

entry   sequence_363_buttons
    .byte   4, 36, 18, 0, 34, 255

entry   sequence_364_buttons
    .byte   4, 36, 18, 0, 34, 0, 162, 255

entry   sequence_365_buttons
    .byte   4, 36, 18, 0, 2, 255

entry   sequence_366_buttons
    .byte   4, 36, 18, 0, 2, 0, 1, 255

entry   sequence_367_buttons
    .byte   4, 36, 18, 0, 2, 0, 18, 255

entry   sequence_368_buttons
    .byte   4, 255

entry   sequence_369_buttons
    .byte   4, 255

entry   sequence_370_buttons
    .byte   20, 255

entry   sequence_371_buttons
    .byte   3, 255

entry   sequence_372_buttons
    .byte   3, 0, 1, 255

entry   sequence_373_buttons
    .byte   3, 0, 1, 0, 1, 255

entry   sequence_374_buttons
    .byte   3, 0, 1, 0, 1, 0, 1, 255

entry   sequence_375_buttons
    .byte   3, 0, 1, 0, 1, 0, 1, 0, 1, 255

entry   sequence_376_buttons
    .byte   3, 0, 81, 255

entry   sequence_377_buttons
    .byte   3, 0, 1, 0, 2, 255

entry   sequence_378_buttons
    .byte   3, 0, 1, 0, 18, 255

entry   sequence_379_buttons
    .byte   3, 0, 1, 0, 7, 255

entry   sequence_380_buttons
    .byte   3, 0, 2, 255

entry   sequence_381_buttons
    .byte   3, 0, 18, 255

entry   sequence_382_buttons
    .byte   3, 0, 4, 255

entry   sequence_383_buttons
    .byte   3, 0, 4, 0, 1, 255

entry   sequence_384_buttons
    .byte   3, 0, 4, 0, 2, 255

entry   sequence_385_buttons
    .byte   3, 0, 3, 255

entry   sequence_386_buttons
    .byte   3, 0, 7, 255

entry   sequence_387_buttons
    .byte   3, 0, 7, 0, 1, 255

entry   sequence_388_buttons
    .byte   3, 0, 7, 0, 1, 0, 4, 255

entry   sequence_389_buttons
    .byte   3, 0, 7, 0, 1, 0, 4, 0, 1, 255

entry   sequence_390_buttons
    .byte   3, 0, 7, 0, 33, 255

entry   sequence_391_buttons
    .byte   3, 0, 7, 0, 33, 0, 6, 255

entry   sequence_392_buttons
    .byte   3, 0, 7, 0, 82, 255

entry   sequence_393_buttons
    .byte   19, 255

entry   sequence_394_buttons
    .byte   19, 16, 19, 255

entry   sequence_395_buttons
    .byte   19, 0, 1, 255

entry   sequence_396_buttons
    .byte   19, 0, 3, 255

entry   sequence_397_buttons
    .byte   19, 0, 18, 255

entry   sequence_398_buttons
    .byte   19, 0, 2, 255

entry   sequence_399_buttons
    .byte   19, 0, 2, 0, 2, 255

entry   sequence_400_buttons
    .byte   19, 0, 2, 0, 1, 255

entry   sequence_401_buttons
    .byte   19, 0, 2, 0, 2, 0, 2, 255

entry   sequence_402_buttons
    .byte   19, 0, 2, 0, 2, 0, 2, 0, 2, 255

entry   sequence_403_buttons
    .byte   35, 255

entry   sequence_404_buttons
    .byte   35, 0, 3, 255

entry   sequence_405_buttons
    .byte   35, 0, 6, 255

entry   sequence_406_buttons
    .byte   35, 0, 5, 255

entry   sequence_407_buttons
    .byte   35, 0, 2, 255

entry   sequence_408_buttons
    .byte   67, 255

entry   sequence_409_buttons
    .byte   67, 64, 65, 255

entry   sequence_410_buttons
    .byte   67, 64, 65, 0, 4, 255

entry   sequence_411_buttons
    .byte   67, 0, 1, 255

entry   sequence_412_buttons
    .byte   67, 0, 1, 0, 4, 0, 1, 255

entry   sequence_413_buttons
    .byte   67, 0, 1, 0, 4, 255

entry   sequence_414_buttons
    .byte   67, 0, 1, 0, 1, 255

entry   sequence_415_buttons
    .byte   67, 0, 1, 0, 18, 255

entry   sequence_416_buttons
    .byte   67, 0, 33, 255

entry   sequence_417_buttons
    .byte   67, 0, 33, 0, 6, 255

entry   sequence_418_buttons
    .byte   67, 0, 3, 255

entry   sequence_419_buttons
    .byte   80, 0, 83, 255

entry   sequence_420_buttons
    .byte   131, 255

entry   sequence_421_buttons
    .byte   131, 0, 1, 255

entry   sequence_422_buttons
    .byte   131, 0, 1, 0, 1, 255

entry   sequence_423_buttons
    .byte   131, 0, 1, 0, 2, 255

entry   sequence_424_buttons
    .byte   99, 255

entry   sequence_425_buttons
    .byte   163, 255

entry   sequence_426_buttons
    .byte   83, 255

entry   sequence_427_buttons
    .byte   83, 0, 1, 255

entry   sequence_428_buttons
    .byte   147, 255

entry   sequence_429_buttons
    .byte   147, 0, 1, 255

entry   sequence_430_buttons
    .byte   147, 0, 2, 255

entry   sequence_431_buttons
    .byte   147, 0, 2, 0, 2, 255

entry   sequence_432_buttons
    .byte   147, 0, 2, 0, 2, 0, 2, 255

entry   sequence_433_buttons
    .byte   147, 0, 2, 0, 2, 0, 2, 0, 2, 255

entry   sequence_434_buttons
    .byte   147, 0, 2, 0, 2, 0, 2, 0, 18, 255

entry   sequence_435_buttons
    .byte   64, 0, 67, 255

entry   sequence_436_buttons
    .byte   128, 0, 131, 255

entry   sequence_437_buttons
    .byte   64, 0, 131, 255

entry   sequence_438_buttons
    .byte   128, 0, 67, 255

entry   sequence_439_buttons
    .byte   128, 0, 64, 0, 67, 255

entry   sequence_440_buttons
    .byte   128, 83, 255

entry   sequence_441_buttons
    .byte   0, 5, 255

entry   sequence_442_buttons
    .byte   0, 5, 0, 1, 255

entry   sequence_443_buttons
    .byte   0, 5, 0, 66, 255

entry   sequence_444_buttons
    .byte   0, 5, 0, 6, 255

entry   sequence_445_buttons
    .byte   0, 69, 255

entry   sequence_446_buttons
    .byte   0, 133, 255

entry   sequence_447_buttons
    .byte   0, 133, 0, 37, 255

entry   sequence_448_buttons
    .byte   0, 21, 255

entry   sequence_449_buttons
    .byte   0, 21, 0, 130, 255

entry   sequence_450_buttons
    .byte   0, 37, 255

entry   sequence_451_buttons
    .byte   0, 101, 255

entry   sequence_452_buttons
    .byte   0, 85, 255

entry   sequence_453_buttons
    .byte   0, 149, 255

entry   sequence_454_buttons
    .byte   64, 0, 69, 255

entry   sequence_455_buttons
    .byte   64, 0, 133, 255

entry   sequence_456_buttons
    .byte   64, 0, 133, 0, 128, 0, 128, 0, 5, 255

entry   sequence_457_buttons
    .byte   64, 0, 133, 0, 128, 0, 69, 255

entry   sequence_458_buttons
    .byte   64, 0, 133, 0, 128, 0, 69, 0, 128, 144, 16, 80, 69, 255

entry   sequence_459_buttons
    .byte   128, 0, 69, 255

entry   sequence_460_buttons
    .byte   128, 0, 69, 0, 69, 255

entry   sequence_461_buttons
    .byte   128, 0, 69, 0, 133, 255

entry   sequence_462_buttons
    .byte   128, 0, 69, 0, 69, 0, 69, 255

entry   sequence_463_buttons
    .byte   128, 0, 69, 0, 69, 0, 133, 255

entry   sequence_464_buttons
    .byte   128, 0, 21, 255

entry   sequence_465_buttons
    .byte   64, 0, 21, 255

entry   sequence_466_buttons
    .byte   144, 0, 69, 255

entry   sequence_467_buttons
    .byte   128, 0, 85, 255

entry   sequence_468_buttons
    .byte   128, 0, 64, 0, 69, 255

entry   sequence_469_buttons
    .byte   128, 0, 64, 0, 133, 255

entry   sequence_470_buttons
    .byte   64, 0, 128, 0, 69, 255

entry   sequence_471_buttons
    .byte   80, 0, 85, 255

entry   sequence_472_buttons
    .byte   64, 80, 21, 255

entry   sequence_473_buttons
    .byte   16, 80, 69, 255

entry   sequence_474_buttons
    .byte   64, 80, 16, 144, 134, 255

entry   sequence_475_buttons
    .byte   128, 144, 16, 80, 69, 255

entry   sequence_476_buttons
    .byte   128, 144, 16, 80, 69, 255

entry   sequence_477_buttons
    .byte   128, 144, 16, 80, 69, 0, 64, 21, 255

entry   sequence_478_buttons
    .byte   128, 144, 16, 80, 69, 0, 64, 37, 255

entry   sequence_479_buttons
    .byte   128, 144, 16, 80, 69, 0, 64, 21, 0, 16, 37, 255

entry   sequence_480_buttons
    .byte   128, 144, 16, 80, 69, 0, 64, 21, 0, 32, 21, 255

entry   sequence_481_buttons
    .byte   64, 80, 16, 144, 133, 0, 64, 21, 255

entry   sequence_482_buttons
    .byte   64, 80, 16, 144, 133, 0, 64, 37, 255

entry   sequence_483_buttons
    .byte   64, 80, 16, 144, 133, 0, 64, 21, 0, 16, 37, 255

entry   sequence_484_buttons
    .byte   64, 80, 16, 144, 133, 0, 64, 21, 0, 32, 21, 255

entry   sequence_485_buttons
    .byte   64, 80, 16, 144, 133, 255

entry   sequence_486_buttons
    .byte   64, 80, 16, 144, 133, 0, 64, 133, 255

entry   sequence_487_buttons
    .byte   64, 80, 16, 144, 133, 0, 128, 69, 255

entry   sequence_488_buttons
    .byte   64, 80, 16, 144, 133, 0, 16, 37, 255

entry   sequence_489_buttons
    .byte   64, 80, 16, 144, 133, 0, 32, 21, 255

entry   sequence_490_buttons
    .byte   64, 80, 16, 144, 133, 0, 64, 80, 16, 144, 133, 255

entry   sequence_491_buttons
    .byte   64, 80, 16, 144, 133, 0, 64, 133, 0, 64, 16, 128, 32, 69, 255

entry   sequence_492_buttons
    .byte   64, 80, 16, 144, 133, 0, 64, 133, 0, 64, 133, 255

entry   sequence_493_buttons
    .byte   64, 80, 16, 144, 133, 0, 64, 133, 0, 64, 16, 128, 32, 69, 255

entry   sequence_494_buttons
    .byte   64, 80, 16, 144, 133, 0, 64, 133, 0, 64, 133, 255

entry   sequence_495_buttons
    .byte   64, 80, 16, 144, 133, 0, 16, 37, 0, 64, 133, 255

entry   sequence_496_buttons
    .byte   64, 80, 16, 144, 133, 0, 16, 37, 0, 128, 69, 255

entry   sequence_497_buttons
    .byte   64, 80, 16, 144, 133, 0, 16, 37, 0, 16, 37, 255

entry   sequence_498_buttons
    .byte   64, 80, 16, 144, 133, 0, 64, 133, 0, 64, 16, 128, 32, 69, 255

entry   sequence_499_buttons
    .byte   64, 80, 16, 144, 133, 0, 64, 133, 0, 64, 133, 255

entry   sequence_500_buttons
    .byte   128, 144, 16, 80, 69, 255

entry   sequence_501_buttons
    .byte   128, 144, 16, 80, 69, 0, 64, 133, 255

entry   sequence_502_buttons
    .byte   128, 144, 16, 80, 69, 0, 128, 69, 255

entry   sequence_503_buttons
    .byte   128, 144, 16, 80, 69, 0, 16, 37, 255

entry   sequence_504_buttons
    .byte   128, 144, 16, 80, 69, 0, 32, 21, 255

entry   sequence_505_buttons
    .byte   128, 144, 16, 80, 69, 0, 64, 80, 16, 144, 133, 255

entry   sequence_506_buttons
    .byte   128, 144, 16, 80, 69, 0, 64, 133, 0, 64, 16, 128, 32, 69, 255

entry   sequence_507_buttons
    .byte   128, 144, 16, 80, 69, 0, 64, 133, 0, 64, 133, 255

entry   sequence_508_buttons
    .byte   128, 144, 16, 80, 69, 0, 64, 133, 0, 64, 16, 128, 32, 69, 255

entry   sequence_509_buttons
    .byte   128, 144, 16, 80, 69, 0, 64, 133, 0, 64, 133, 255

entry   sequence_510_buttons
    .byte   128, 144, 16, 80, 69, 0, 16, 37, 0, 64, 133, 255

entry   sequence_511_buttons
    .byte   128, 144, 16, 80, 69, 0, 16, 37, 0, 128, 69, 255

entry   sequence_512_buttons
    .byte   128, 144, 16, 80, 69, 0, 16, 37, 0, 16, 37, 255

entry   sequence_513_buttons
    .byte   128, 144, 16, 80, 69, 0, 64, 133, 0, 64, 16, 128, 32, 69, 255

entry   sequence_514_buttons
    .byte   128, 144, 16, 80, 69, 0, 64, 133, 0, 64, 133, 255

entry   sequence_515_buttons
    .byte   128, 144, 16, 80, 69, 0, 32, 21, 0, 133, 255

entry   sequence_516_buttons
    .byte   36, 16, 21, 255

entry   sequence_517_buttons
    .byte   16, 69, 255

entry   sequence_518_buttons
    .byte   16, 133, 255

entry   sequence_519_buttons
    .byte   16, 0, 21, 255

entry   sequence_520_buttons
    .byte   16, 133, 255

entry   sequence_521_buttons
    .byte   0, 6, 255

entry   sequence_522_buttons
    .byte   0, 6, 0, 22, 255

entry   sequence_523_buttons
    .byte   0, 6, 0, 1, 255

entry   sequence_524_buttons
    .byte   0, 6, 0, 1, 0, 3, 255

entry   sequence_525_buttons
    .byte   0, 6, 0, 2, 255

entry   sequence_526_buttons
    .byte   0, 6, 0, 2, 0, 2, 255

entry   sequence_527_buttons
    .byte   0, 6, 0, 2, 0, 4, 255

entry   sequence_528_buttons
    .byte   0, 6, 0, 18, 255

entry   sequence_529_buttons
    .byte   0, 6, 0, 82, 255

entry   sequence_530_buttons
    .byte   0, 6, 0, 82, 0, 2, 255

entry   sequence_531_buttons
    .byte   0, 6, 0, 6, 255

entry   sequence_532_buttons
    .byte   0, 6, 0, 6, 0, 18, 255

entry   sequence_533_buttons
    .byte   0, 6, 0, 6, 0, 38, 255

entry   sequence_534_buttons
    .byte   0, 6, 0, 6, 0, 70, 255

entry   sequence_535_buttons
    .byte   0, 6, 0, 6, 0, 7, 255

entry   sequence_536_buttons
    .byte   0, 22, 255

entry   sequence_537_buttons
    .byte   0, 22, 0, 2, 255

entry   sequence_538_buttons
    .byte   0, 22, 0, 2, 0, 1, 255

entry   sequence_539_buttons
    .byte   0, 22, 0, 18, 255

entry   sequence_540_buttons
    .byte   0, 22, 0, 18, 0, 2, 255

entry   sequence_541_buttons
    .byte   0, 22, 0, 2, 0, 2, 255

entry   sequence_542_buttons
    .byte   0, 22, 0, 2, 0, 18, 255

entry   sequence_543_buttons
    .byte   0, 22, 0, 2, 0, 2, 0, 128, 255

entry   sequence_544_buttons
    .byte   0, 22, 0, 2, 0, 2, 0, 2, 0, 2, 255

entry   sequence_545_buttons
    .byte   0, 22, 0, 6, 255

entry   sequence_546_buttons
    .byte   0, 22, 0, 6, 255

entry   sequence_547_buttons
    .byte   0, 22, 0, 16, 70, 255

entry   sequence_548_buttons
    .byte   0, 22, 0, 6, 0, 6, 255

entry   sequence_549_buttons
    .byte   0, 22, 0, 6, 0, 6, 0, 18, 255

entry   sequence_550_buttons
    .byte   0, 22, 0, 6, 0, 6, 0, 38, 255

entry   sequence_551_buttons
    .byte   0, 22, 0, 6, 0, 6, 0, 38, 255

entry   sequence_552_buttons
    .byte   0, 22, 0, 6, 0, 6, 0, 7, 255

entry   sequence_553_buttons
    .byte   0, 22, 0, 6, 0, 2, 255

entry   sequence_554_buttons
    .byte   0, 22, 0, 6, 0, 2, 0, 2, 255

entry   sequence_555_buttons
    .byte   0, 22, 0, 6, 0, 2, 0, 4, 255

entry   sequence_556_buttons
    .byte   0, 22, 0, 6, 0, 82, 255

entry   sequence_557_buttons
    .byte   0, 22, 0, 6, 0, 82, 0, 2, 255

entry   sequence_558_buttons
    .byte   0, 22, 0, 2, 0, 2, 0, 6, 255

entry   sequence_559_buttons
    .byte   0, 22, 0, 2, 0, 2, 0, 6, 0, 6, 255

entry   sequence_560_buttons
    .byte   0, 22, 0, 2, 0, 2, 0, 6, 0, 6, 0, 18, 255

entry   sequence_561_buttons
    .byte   0, 22, 0, 2, 0, 2, 0, 6, 0, 6, 0, 38, 255

entry   sequence_562_buttons
    .byte   0, 22, 0, 2, 0, 2, 0, 6, 0, 2, 255

entry   sequence_563_buttons
    .byte   0, 22, 0, 2, 0, 2, 0, 6, 0, 2, 0, 2, 255

entry   sequence_564_buttons
    .byte   0, 22, 0, 2, 0, 2, 0, 2, 0, 2, 0, 6, 255

entry   sequence_565_buttons
    .byte   0, 22, 0, 1, 255

entry   sequence_566_buttons
    .byte   0, 22, 0, 1, 0, 1, 255

entry   sequence_567_buttons
    .byte   0, 22, 0, 1, 0, 2, 255

entry   sequence_568_buttons
    .byte   0, 22, 0, 1, 0, 2, 0, 2, 255

entry   sequence_569_buttons
    .byte   0, 22, 0, 1, 0, 1, 0, 1, 255

entry   sequence_570_buttons
    .byte   0, 22, 0, 1, 0, 1, 0, 2, 255

entry   sequence_571_buttons
    .byte   0, 22, 0, 1, 0, 1, 0, 162, 255

entry   sequence_572_buttons
    .byte   0, 22, 0, 1, 0, 1, 0, 1, 0, 1, 255

entry   sequence_573_buttons
    .byte   0, 22, 0, 1, 0, 1, 0, 1, 0, 2, 255

entry   sequence_574_buttons
    .byte   0, 22, 0, 1, 0, 1, 0, 1, 0, 18, 255

entry   sequence_575_buttons
    .byte   0, 22, 0, 1, 0, 1, 0, 1, 0, 162, 255

entry   sequence_576_buttons
    .byte   0, 70, 255

entry   sequence_577_buttons
    .byte   0, 70, 0, 1, 255

entry   sequence_578_buttons
    .byte   0, 70, 0, 1, 0, 1, 255

entry   sequence_579_buttons
    .byte   0, 70, 0, 1, 0, 1, 0, 1, 255

entry   sequence_580_buttons
    .byte   0, 70, 0, 2, 255

entry   sequence_581_buttons
    .byte   0, 70, 0, 33, 255

entry   sequence_582_buttons
    .byte   0, 70, 0, 33, 0, 2, 255

entry   sequence_583_buttons
    .byte   0, 70, 0, 2, 255

entry   sequence_584_buttons
    .byte   0, 70, 0, 82, 255

entry   sequence_585_buttons
    .byte   0, 70, 0, 18, 255

entry   sequence_586_buttons
    .byte   0, 70, 0, 18, 0, 2, 255

entry   sequence_587_buttons
    .byte   0, 70, 0, 18, 0, 2, 0, 2, 255

entry   sequence_588_buttons
    .byte   0, 70, 0, 18, 0, 2, 0, 82, 255

entry   sequence_589_buttons
    .byte   0, 70, 0, 16, 80, 86, 255

entry   sequence_590_buttons
    .byte   0, 70, 0, 16, 80, 86, 128, 144, 16, 80, 70, 255

entry   sequence_591_buttons
    .byte   0, 134, 255

entry   sequence_592_buttons
    .byte   0, 134, 0, 33, 255

entry   sequence_593_buttons
    .byte   0, 134, 0, 33, 0, 2, 255

entry   sequence_594_buttons
    .byte   0, 134, 0, 2, 255

entry   sequence_595_buttons
    .byte   0, 134, 0, 2, 255

entry   sequence_596_buttons
    .byte   0, 38, 255

entry   sequence_597_buttons
    .byte   0, 102, 255

entry   sequence_598_buttons
    .byte   0, 102, 0, 130, 255

entry   sequence_599_buttons
    .byte   0, 166, 255

entry   sequence_600_buttons
    .byte   0, 86, 255

entry   sequence_601_buttons
    .byte   0, 86, 0, 66, 255

entry   sequence_602_buttons
    .byte   0, 86, 0, 65, 255

entry   sequence_603_buttons
    .byte   0, 86, 0, 65, 0, 128, 64, 0, 67, 255

entry   sequence_604_buttons
    .byte   0, 150, 255

entry   sequence_605_buttons
    .byte   0, 150, 0, 6, 255

entry   sequence_606_buttons
    .byte   0, 150, 0, 6, 0, 1, 0, 1, 0, 1, 0, 1, 255

entry   sequence_607_buttons
    .byte   0, 150, 0, 6, 0, 1, 0, 1, 0, 2, 0, 2, 255

entry   sequence_608_buttons
    .byte   0, 150, 0, 6, 0, 1, 0, 1, 0, 2, 0, 1, 0, 1, 255

entry   sequence_609_buttons
    .byte   0, 150, 0, 6, 0, 1, 0, 1, 0, 2, 0, 1, 0, 1, 0, 1

entry   sequence_610_buttons
    .byte   0, 150, 0, 135, 255

entry   sequence_611_buttons
    .byte   0, 150, 0, 71, 255

entry   sequence_612_buttons
    .byte   64, 0, 70, 255

entry   sequence_613_buttons
    .byte   64, 0, 70, 0, 2, 255

entry   sequence_614_buttons
    .byte   64, 0, 70, 0, 6, 255

entry   sequence_615_buttons
    .byte   64, 0, 70, 0, 22, 255

entry   sequence_616_buttons
    .byte   64, 0, 70, 0, 135, 255

entry   sequence_617_buttons
    .byte   64, 0, 64, 0, 70, 255

entry   sequence_618_buttons
    .byte   128, 0, 134, 255

entry   sequence_619_buttons
    .byte   64, 0, 134, 255

entry   sequence_620_buttons
    .byte   128, 0, 70, 255

entry   sequence_621_buttons
    .byte   16, 0, 70, 255

entry   sequence_622_buttons
    .byte   128, 144, 16, 80, 70, 255

entry   sequence_623_buttons
    .byte   128, 144, 16, 80, 70, 0, 16, 66, 255

entry   sequence_624_buttons
    .byte   0, 7, 255

entry   sequence_625_buttons
    .byte   0, 7, 0, 1, 255

entry   sequence_626_buttons
    .byte   0, 7, 0, 65, 255

entry   sequence_627_buttons
    .byte   0, 7, 0, 2, 255

entry   sequence_628_buttons
    .byte   0, 7, 0, 18, 255

entry   sequence_629_buttons
    .byte   0, 7, 0, 7, 255

entry   sequence_630_buttons
    .byte   0, 7, 0, 128, 83, 255

entry   sequence_631_buttons
    .byte   0, 7, 0, 128, 83, 80, 129, 255

entry   sequence_632_buttons
    .byte   0, 23, 255

entry   sequence_633_buttons
    .byte   0, 23, 0, 17, 255

entry   sequence_634_buttons
    .byte   0, 23, 0, 5, 255

entry   sequence_635_buttons
    .byte   0, 23, 0, 130, 255

entry   sequence_636_buttons
    .byte   0, 23, 0, 7, 255

entry   sequence_637_buttons
    .byte   0, 71, 255

entry   sequence_638_buttons
    .byte   0, 71, 0, 1, 255

entry   sequence_639_buttons
    .byte   0, 71, 0, 2, 255

entry   sequence_640_buttons
    .byte   0, 71, 0, 7, 255

entry   sequence_641_buttons
    .byte   0, 135, 255

entry   sequence_642_buttons
    .byte   0, 39, 255

entry   sequence_643_buttons
    .byte   0, 103, 255

entry   sequence_644_buttons
    .byte   0, 167, 255

entry   sequence_645_buttons
    .byte   0, 87, 255

entry   sequence_646_buttons
    .byte   0, 151, 255

entry   sequence_647_buttons
    .byte   64, 0, 71, 255

entry   sequence_648_buttons
    .byte   128, 0, 135, 255

entry   sequence_649_buttons
    .byte   128, 0, 71, 255

entry   sequence_650_buttons
    .byte   64, 0, 135, 255

entry   sequence_651_buttons
    .byte   16, 71, 255

entry   sequence_652_buttons
    .byte   64, 23, 255

entry   sequence_653_buttons
    .byte   64, 23, 0, 1, 255

entry   sequence_654_buttons
    .byte   64, 23, 0, 2, 255

entry   sequence_655_buttons
    .byte   64, 23, 0, 1, 255

entry   sequence_656_buttons
    .byte   64, 23, 0, 2, 255

entry   sequence_657_buttons
    .byte   64, 255

entry   sequence_658_buttons
    .byte   64, 0, 64, 255

entry   sequence_659_buttons
    .byte   64, 0, 64, 0, 255

entry   sequence_660_buttons
    .byte   64, 0, 64, 255

entry   sequence_661_buttons
    .byte   128, 255

entry   sequence_662_buttons
    .byte   128, 0, 128, 255

entry   sequence_663_buttons
    .byte   128, 0, 128, 255

entry   sequence_664_buttons
    .byte   16, 255

entry   sequence_665_buttons
    .byte   16, 255

entry   sequence_666_buttons
    .byte   16, 0, 16, 255

entry   sequence_667_buttons
    .byte   16, 0, 16, 0, 128, 3, 255

entry   sequence_668_buttons
    .byte   16, 0, 16, 0, 128, 6, 255

entry   sequence_669_buttons
    .byte   16, 0, 16, 0, 128, 5, 255

entry   sequence_670_buttons
    .byte   16, 0, 16, 0, 128, 2, 255

entry   sequence_671_buttons
    .byte   16, 0, 16, 0, 2, 255

entry   sequence_672_buttons
    .byte   16, 0, 16, 0, 18, 255

entry   sequence_673_buttons
    .byte   32, 255

entry   sequence_674_buttons
    .byte   32, 255

entry   sequence_675_buttons
    .byte   32, 0, 32, 255

entry   sequence_676_buttons
    .byte   64, 80, 16, 144, 128, 255

entry   sequence_677_buttons
    .byte   128, 144, 16, 80, 64, 255

entry   sequence_678_buttons
    .byte   0, 4, 0, 4, 0, 4, 0, 4, 0, 4, 0, 4, 0, 4, 0, 4
entry   sequence_679_buttons
    .byte   1, 4, 1, 4, 1, 4, 1, 4, 1, 4, 1, 4, 1, 4, 1, 4
entry   sequence_680_buttons
    .byte   20, 16, 20, 16, 20, 16, 20, 16, 20, 16, 20, 16, 20, 16, 20, 16
entry   sequence_681_buttons
    .byte   36, 32, 36, 32, 36, 32, 36, 32, 36, 32, 36, 32, 36, 32, 36, 32
entry   sequence_682_buttons
    .byte   64, 1, 64, 1, 64, 1, 64, 1, 64, 1, 64, 1, 64, 1, 64, 1
entry   sequence_683_buttons
    .byte   128, 132, 128, 132, 128, 132, 128, 132, 128, 132, 128, 132, 128, 132, 128, 132
entry   sequence_0_frames
    .byte   0, 0

entry   sequence_1_frames
    .byte   1, 0

entry   sequence_2_frames
    .byte   1, 1, 1, 0

entry   sequence_3_frames
    .byte   1, 2, 1, 0

entry   sequence_4_frames
    .byte   1, 2, 1, 1, 1, 0

entry   sequence_5_frames
    .byte   1, 2, 1, 1, 1, 1, 1, 0

entry   sequence_6_frames
    .byte   1, 2, 1, 0

entry   sequence_7_frames
    .byte   1, 2, 1, 1, 1, 0

entry   sequence_8_frames
    .byte   1, 2, 1, 1, 1, 32, 1, 0

entry   sequence_9_frames
    .byte   1, 1, 1, 0

entry   sequence_10_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_11_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_12_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_13_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_14_frames
    .byte   1, 1, 1, 16, 1, 0

entry   sequence_15_frames
    .byte   1, 1, 1, 30, 1, 0

entry   sequence_16_frames
    .byte   1, 1, 1, 0

entry   sequence_17_frames
    .byte   1, 1, 1, 0

entry   sequence_18_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_19_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_20_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_21_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_22_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_23_frames
    .byte   1, 1, 1, 1, 1, 17, 1, 0

entry   sequence_24_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_25_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_26_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_27_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_28_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_29_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_30_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_31_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_32_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_33_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_34_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_35_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_36_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 50, 1, 1, 1, 1, 1, 0

entry   sequence_37_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_38_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_39_frames
    .byte   1, 1, 1, 1, 1, 34, 1, 0

entry   sequence_40_frames
    .byte   1, 1, 1, 1, 1, 30, 1, 0

entry   sequence_41_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 44, 1, 0

entry   sequence_42_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_43_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_44_frames
    .byte   1, 1, 1, 1, 1, 40, 1, 0

entry   sequence_45_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_46_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_47_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_48_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_49_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_50_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_51_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_52_frames
    .byte   1, 1, 1, 1, 1, 40, 1, 0

entry   sequence_53_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_54_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 30, 1, 0

entry   sequence_55_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_56_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_57_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_58_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_59_frames
    .byte   1, 0

entry   sequence_60_frames
    .byte   1, 1, 1, 0

entry   sequence_61_frames
    .byte   1, 1, 1, 0

entry   sequence_62_frames
    .byte   1, 1, 1, 0

entry   sequence_63_frames
    .byte   1, 1, 1, 17, 1, 0

entry   sequence_64_frames
    .byte   1, 1, 1, 0

entry   sequence_65_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_66_frames
    .byte   1, 1, 1, 0

entry   sequence_67_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_68_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_69_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_70_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_71_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_72_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_73_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_74_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_75_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_76_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_77_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_78_frames
    .byte   1, 1, 1, 0

entry   sequence_79_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_80_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_81_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_82_frames
    .byte   1, 1, 1, 0

entry   sequence_83_frames
    .byte   1, 1, 1, 0

entry   sequence_84_frames
    .byte   1, 1, 1, 0

entry   sequence_85_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_86_frames
    .byte   1, 1, 1, 1, 1, 55, 1, 1, 1, 0

entry   sequence_87_frames
    .byte   1, 0

entry   sequence_88_frames
    .byte   1, 1, 1, 0

entry   sequence_89_frames
    .byte   1, 1, 1, 0

entry   sequence_90_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_91_frames
    .byte   1, 0

entry   sequence_92_frames
    .byte   1, 1, 1, 0

entry   sequence_93_frames
    .byte   1, 1, 1, 2, 1, 1, 1, 0

entry   sequence_94_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_95_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_96_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_97_frames
    .byte   1, 1, 1, 0

entry   sequence_98_frames
    .byte   1, 1, 1, 0

entry   sequence_99_frames
    .byte   1, 0

entry   sequence_100_frames
    .byte   6, 1, 0

entry   sequence_101_frames
    .byte   6, 1, 0

entry   sequence_102_frames
    .byte   6, 1, 0

entry   sequence_103_frames
    .byte   6, 1, 0

entry   sequence_104_frames
    .byte   1, 0

entry   sequence_105_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_106_frames
    .byte   1, 0

entry   sequence_107_frames
    .byte   1, 1, 1, 0

entry   sequence_108_frames
    .byte   1, 1, 1, 0

entry   sequence_109_frames
    .byte   1, 1, 1, 0

entry   sequence_110_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_111_frames
    .byte   1, 1, 1, 0

entry   sequence_112_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_113_frames
    .byte   1, 1, 1, 0

entry   sequence_114_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_115_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_116_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_117_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_118_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_119_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_120_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_121_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_122_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_123_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_124_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_125_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_126_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_127_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_128_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_129_frames
    .byte   1, 0

entry   sequence_130_frames
    .byte   1, 0

entry   sequence_131_frames
    .byte   1, 1, 1, 0

entry   sequence_132_frames
    .byte   1, 1, 1, 0

entry   sequence_133_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_134_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_135_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_136_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_137_frames
    .byte   1, 1, 1, 1, 1, 40, 1, 0

entry   sequence_138_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_139_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_140_frames
    .byte   1, 1, 1, 1, 1, 40, 1, 0

entry   sequence_141_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_142_frames
    .byte   1, 1, 1, 1, 1, 40, 1, 0

entry   sequence_143_frames
    .byte   1, 1, 1, 0

entry   sequence_144_frames
    .byte   10, 1, 0

entry   sequence_145_frames
    .byte   10, 1, 1, 1, 0

entry   sequence_146_frames
    .byte   1, 1, 0

entry   sequence_147_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_148_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_149_frames
    .byte   1, 1, 0

entry   sequence_150_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_151_frames
    .byte   1, 1, 0

entry   sequence_152_frames
    .byte   1, 1, 0

entry   sequence_153_frames
    .byte   1, 1, 0

entry   sequence_154_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_155_frames
    .byte   1, 1, 0

entry   sequence_156_frames
    .byte   1, 1, 1, 0

entry   sequence_157_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_158_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_159_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_160_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_161_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_162_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_163_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_164_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_165_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_166_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_167_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_168_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_169_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_170_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_171_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_172_frames
    .byte   1, 1, 1, 0

entry   sequence_173_frames
    .byte   1, 1, 1, 4, 1, 0

entry   sequence_174_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_175_frames
    .byte   1, 1, 1, 0

entry   sequence_176_frames
    .byte   1, 1, 1, 0

entry   sequence_177_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_178_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_179_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_180_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_181_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_182_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_183_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_184_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_185_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_186_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_187_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_188_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_189_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_190_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_191_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_192_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_193_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_194_frames
    .byte   1, 1, 1, 1, 1, 54, 1, 0

entry   sequence_195_frames
    .byte   1, 1, 1, 1, 1, 54, 1, 0

entry   sequence_196_frames
    .byte   1, 1, 1, 0

entry   sequence_197_frames
    .byte   11, 1, 0

entry   sequence_198_frames
    .byte   12, 1, 1, 0

entry   sequence_199_frames
    .byte   12, 1, 1, 0

entry   sequence_200_frames
    .byte   1, 1, 1, 0

entry   sequence_201_frames
    .byte   10, 1, 1, 0

entry   sequence_202_frames
    .byte   1, 1, 1, 0

entry   sequence_203_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_204_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_205_frames
    .byte   1, 1, 1, 13, 1, 0

entry   sequence_206_frames
    .byte   1, 1, 1, 13, 1, 0

entry   sequence_207_frames
    .byte   1, 1, 1, 13, 1, 0

entry   sequence_208_frames
    .byte   1, 1, 1, 13, 1, 1, 1, 0

entry   sequence_209_frames
    .byte   1, 1, 1, 13, 1, 1, 1, 0

entry   sequence_210_frames
    .byte   1, 1, 1, 13, 1, 1, 1, 0

entry   sequence_211_frames
    .byte   1, 1, 1, 13, 1, 1, 1, 0

entry   sequence_212_frames
    .byte   1, 1, 1, 13, 1, 1, 1, 1, 1, 0

entry   sequence_213_frames
    .byte   1, 1, 1, 0

entry   sequence_214_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_215_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_216_frames
    .byte   1, 1, 1, 0

entry   sequence_217_frames
    .byte   1, 1, 0

entry   sequence_218_frames
    .byte   1, 1, 1, 0

entry   sequence_219_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_220_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_221_frames
    .byte   1, 1, 1, 1, 1, 2, 0

entry   sequence_222_frames
    .byte   1, 1, 1, 20, 1, 1, 1, 0

entry   sequence_223_frames
    .byte   1, 1, 1, 20, 1, 1, 1, 1, 1, 0

entry   sequence_224_frames
    .byte   1, 1, 1, 20, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_225_frames
    .byte   1, 1, 1, 20, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_226_frames
    .byte   1, 1, 1, 20, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_227_frames
    .byte   1, 1, 1, 20, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_228_frames
    .byte   1, 1, 1, 20, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_229_frames
    .byte   1, 1, 1, 20, 1, 1, 1, 1, 0

entry   sequence_230_frames
    .byte   1, 1, 1, 20, 1, 1, 1, 1, 1, 0

entry   sequence_231_frames
    .byte   10, 1, 0

entry   sequence_232_frames
    .byte   10, 1, 1, 1, 0

entry   sequence_233_frames
    .byte   10, 1, 1, 1, 0

entry   sequence_234_frames
    .byte   10, 1, 1, 1, 1, 1, 0

entry   sequence_235_frames
    .byte   10, 1, 1, 1, 1, 1, 0

entry   sequence_236_frames
    .byte   10, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_237_frames
    .byte   10, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_238_frames
    .byte   10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_239_frames
    .byte   10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_240_frames
    .byte   10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_241_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_242_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_243_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_244_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_245_frames
    .byte   1, 1, 1, 0

entry   sequence_246_frames
    .byte   1, 0

entry   sequence_247_frames
    .byte   1, 8, 1, 0

entry   sequence_248_frames
    .byte   1, 1, 1, 0

entry   sequence_249_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_250_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_251_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_252_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_253_frames
    .byte   1, 1, 1, 1, 1, 40, 1, 0

entry   sequence_254_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_255_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_256_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_257_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_258_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_259_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_260_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_261_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_262_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_263_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_264_frames
    .byte   1, 20, 1, 0

entry   sequence_265_frames
    .byte   1, 1, 1, 0

entry   sequence_266_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_267_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_268_frames
    .byte   1, 1, 1, 0

entry   sequence_269_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_270_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_271_frames
    .byte   1, 1, 1, 0

entry   sequence_272_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_273_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_274_frames
    .byte   1, 1, 1, 0

entry   sequence_275_frames
    .byte   1, 0

entry   sequence_276_frames
    .byte   1, 1, 1, 0

entry   sequence_277_frames
    .byte   1, 9, 1, 0

entry   sequence_278_frames
    .byte   1, 9, 1, 0

entry   sequence_279_frames
    .byte   1, 0

entry   sequence_280_frames
    .byte   1, 1, 1, 0

entry   sequence_281_frames
    .byte   1, 0

entry   sequence_282_frames
    .byte   1, 1, 1, 0

entry   sequence_283_frames
    .byte   1, 1, 1, 30, 1, 1, 1, 0

entry   sequence_284_frames
    .byte   1, 1, 1, 0

entry   sequence_285_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_286_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_287_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_288_frames
    .byte   1, 1, 1, 0

entry   sequence_289_frames
    .byte   1, 9, 1, 0

entry   sequence_290_frames
    .byte   1, 1, 1, 0

entry   sequence_291_frames
    .byte   1, 12, 1, 0

entry   sequence_292_frames
    .byte   1, 12, 1, 0

entry   sequence_293_frames
    .byte   1, 0

entry   sequence_294_frames
    .byte   1, 1, 1, 0

entry   sequence_295_frames
    .byte   6, 1, 0

entry   sequence_296_frames
    .byte   6, 1, 0

entry   sequence_297_frames
    .byte   6, 1, 0

entry   sequence_298_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_299_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_300_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_301_frames
    .byte   6, 1, 0

entry   sequence_302_frames
    .byte   1, 0

entry   sequence_303_frames
    .byte   1, 1, 1, 0

entry   sequence_304_frames
    .byte   1, 1, 1, 0

entry   sequence_305_frames
    .byte   1, 1, 1, 0

entry   sequence_306_frames
    .byte   1, 1, 1, 0

entry   sequence_307_frames
    .byte   1, 0

entry   sequence_308_frames
    .byte   1, 7, 1, 0

entry   sequence_309_frames
    .byte   1, 1, 1, 0

entry   sequence_310_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_311_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_312_frames
    .byte   1, 1, 1, 0

entry   sequence_313_frames
    .byte   1, 1, 1, 8, 1, 1, 0

entry   sequence_314_frames
    .byte   1, 1, 1, 0

entry   sequence_315_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_316_frames
    .byte   1, 1, 1, 30, 1, 0

entry   sequence_317_frames
    .byte   1, 1, 1, 30, 1, 0

entry   sequence_318_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_319_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_320_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_321_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_322_frames
    .byte   1, 1, 1, 0

entry   sequence_323_frames
    .byte   1, 1, 1, 0

entry   sequence_324_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_325_frames
    .byte   1, 0

entry   sequence_326_frames
    .byte   1, 1, 1, 0

entry   sequence_327_frames
    .byte   1, 0

entry   sequence_328_frames
    .byte   1, 1, 1, 0

entry   sequence_329_frames
    .byte   1, 1, 1, 0

entry   sequence_330_frames
    .byte   1, 1, 1, 30, 1, 0

entry   sequence_331_frames
    .byte   1, 1, 0

entry   sequence_332_frames
    .byte   1, 1, 0

entry   sequence_333_frames
    .byte   1, 1, 0

entry   sequence_334_frames
    .byte   1, 1, 0

entry   sequence_335_frames
    .byte   1, 1, 1, 0

entry   sequence_336_frames
    .byte   1, 1, 1, 13, 1, 0

entry   sequence_337_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_338_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_339_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_340_frames
    .byte   1, 1, 1, 0

entry   sequence_341_frames
    .byte   1, 1, 1, 0

entry   sequence_342_frames
    .byte   1, 1, 1, 0

entry   sequence_343_frames
    .byte   1, 1, 1, 0

entry   sequence_344_frames
    .byte   11, 1, 0

entry   sequence_345_frames
    .byte   11, 1, 1, 1, 0

entry   sequence_346_frames
    .byte   11, 1, 1, 1, 1, 1, 0

entry   sequence_347_frames
    .byte   11, 1, 1, 1, 1, 1, 0

entry   sequence_348_frames
    .byte   11, 1, 1, 1, 1, 1, 0

entry   sequence_349_frames
    .byte   11, 1, 1, 0

entry   sequence_350_frames
    .byte   11, 1, 1, 1, 1, 0

entry   sequence_351_frames
    .byte   11, 1, 1, 1, 1, 0

entry   sequence_352_frames
    .byte   11, 1, 1, 1, 1, 0

entry   sequence_353_frames
    .byte   11, 1, 0

entry   sequence_354_frames
    .byte   11, 1, 1, 1, 0

entry   sequence_355_frames
    .byte   11, 1, 40, 1, 0

entry   sequence_356_frames
    .byte   12, 1, 1, 0

entry   sequence_357_frames
    .byte   12, 1, 1, 0

entry   sequence_358_frames
    .byte   1, 1, 1, 0

entry   sequence_359_frames
    .byte   1, 1, 1, 0

entry   sequence_360_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_361_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_362_frames
    .byte   1, 1, 1, 0

entry   sequence_363_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_364_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_365_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_366_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_367_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_368_frames
    .byte   30, 0

entry   sequence_369_frames
    .byte   2, 0

entry   sequence_370_frames
    .byte   30, 0

entry   sequence_371_frames
    .byte   1, 0

entry   sequence_372_frames
    .byte   1, 1, 1, 0

entry   sequence_373_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_374_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_375_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_376_frames
    .byte   1, 1, 1, 0

entry   sequence_377_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_378_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_379_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_380_frames
    .byte   1, 1, 1, 0

entry   sequence_381_frames
    .byte   1, 1, 1, 0

entry   sequence_382_frames
    .byte   1, 9, 1, 0

entry   sequence_383_frames
    .byte   1, 9, 1, 1, 1, 0

entry   sequence_384_frames
    .byte   1, 9, 1, 1, 1, 0

entry   sequence_385_frames
    .byte   1, 1, 1, 0

entry   sequence_386_frames
    .byte   1, 1, 1, 0

entry   sequence_387_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_388_frames
    .byte   1, 1, 1, 1, 1, 55, 1, 0

entry   sequence_389_frames
    .byte   1, 1, 1, 1, 1, 55, 1, 1, 1, 0

entry   sequence_390_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_391_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_392_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_393_frames
    .byte   1, 0

entry   sequence_394_frames
    .byte   1, 1, 1, 0

entry   sequence_395_frames
    .byte   1, 1, 1, 0

entry   sequence_396_frames
    .byte   1, 1, 1, 0

entry   sequence_397_frames
    .byte   1, 1, 1, 0

entry   sequence_398_frames
    .byte   1, 1, 1, 0

entry   sequence_399_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_400_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_401_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_402_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_403_frames
    .byte   1, 0

entry   sequence_404_frames
    .byte   1, 1, 1, 0

entry   sequence_405_frames
    .byte   1, 1, 1, 0

entry   sequence_406_frames
    .byte   1, 1, 1, 0

entry   sequence_407_frames
    .byte   1, 1, 1, 0

entry   sequence_408_frames
    .byte   1, 0

entry   sequence_409_frames
    .byte   1, 1, 1, 0

entry   sequence_410_frames
    .byte   1, 1, 1, 17, 1, 0

entry   sequence_411_frames
    .byte   1, 1, 1, 0

entry   sequence_412_frames
    .byte   1, 1, 1, 35, 1, 1, 1, 0

entry   sequence_413_frames
    .byte   1, 1, 1, 35, 1, 0

entry   sequence_414_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_415_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_416_frames
    .byte   1, 1, 1, 0

entry   sequence_417_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_418_frames
    .byte   1, 1, 1, 0

entry   sequence_419_frames
    .byte   1, 1, 1, 0

entry   sequence_420_frames
    .byte   1, 0

entry   sequence_421_frames
    .byte   1, 1, 1, 0

entry   sequence_422_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_423_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_424_frames
    .byte   1, 0

entry   sequence_425_frames
    .byte   1, 0

entry   sequence_426_frames
    .byte   1, 0

entry   sequence_427_frames
    .byte   1, 1, 1, 0

entry   sequence_428_frames
    .byte   1, 0

entry   sequence_429_frames
    .byte   1, 1, 1, 0

entry   sequence_430_frames
    .byte   1, 1, 1, 0

entry   sequence_431_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_432_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_433_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_434_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_435_frames
    .byte   1, 1, 1, 0

entry   sequence_436_frames
    .byte   1, 1, 1, 0

entry   sequence_437_frames
    .byte   1, 1, 1, 0

entry   sequence_438_frames
    .byte   1, 1, 1, 0

entry   sequence_439_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_440_frames
    .byte   1, 1, 0

entry   sequence_441_frames
    .byte   1, 1, 0

entry   sequence_442_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_443_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_444_frames
    .byte   1, 1, 20, 6, 0

entry   sequence_445_frames
    .byte   1, 1, 0

entry   sequence_446_frames
    .byte   1, 1, 0

entry   sequence_447_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_448_frames
    .byte   1, 1, 0

entry   sequence_449_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_450_frames
    .byte   1, 1, 0

entry   sequence_451_frames
    .byte   1, 1, 0

entry   sequence_452_frames
    .byte   1, 1, 0

entry   sequence_453_frames
    .byte   1, 1, 0

entry   sequence_454_frames
    .byte   1, 1, 1, 0

entry   sequence_455_frames
    .byte   1, 1, 1, 0

entry   sequence_456_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_457_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_458_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_459_frames
    .byte   1, 1, 1, 0

entry   sequence_460_frames
    .byte   1, 1, 1, 2, 1, 0

entry   sequence_461_frames
    .byte   1, 1, 1, 2, 1, 0

entry   sequence_462_frames
    .byte   1, 1, 1, 2, 1, 1, 1, 0

entry   sequence_463_frames
    .byte   1, 1, 1, 2, 1, 1, 1, 0

entry   sequence_464_frames
    .byte   1, 1, 1, 0

entry   sequence_465_frames
    .byte   1, 1, 1, 0

entry   sequence_466_frames
    .byte   1, 1, 1, 0

entry   sequence_467_frames
    .byte   1, 1, 1, 0

entry   sequence_468_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_469_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_470_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_471_frames
    .byte   1, 1, 1, 0

entry   sequence_472_frames
    .byte   1, 1, 1, 0

entry   sequence_473_frames
    .byte   1, 1, 1, 0

entry   sequence_474_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_475_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_476_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_477_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 0

entry   sequence_478_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 0

entry   sequence_479_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 4, 1, 1, 0

entry   sequence_480_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 4, 1, 1, 0

entry   sequence_481_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 0

entry   sequence_482_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 0

entry   sequence_483_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 4, 1, 1, 0

entry   sequence_484_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 4, 1, 1, 0

entry   sequence_485_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_486_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 0

entry   sequence_487_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 0

entry   sequence_488_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 0

entry   sequence_489_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 0

entry   sequence_490_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 0

entry   sequence_491_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 1, 1, 1, 0

entry   sequence_492_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 0

entry   sequence_493_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 1, 1, 1, 0

entry   sequence_494_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 0

entry   sequence_495_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 0

entry   sequence_496_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 0

entry   sequence_497_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 0

entry   sequence_498_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 1, 1, 1, 0

entry   sequence_499_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 0

entry   sequence_500_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_501_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 0

entry   sequence_502_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 0

entry   sequence_503_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 0

entry   sequence_504_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 0

entry   sequence_505_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 0

entry   sequence_506_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 1, 1, 1, 0

entry   sequence_507_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 0

entry   sequence_508_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 1, 1, 1, 0

entry   sequence_509_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 0

entry   sequence_510_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 0

entry   sequence_511_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 0

entry   sequence_512_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 0

entry   sequence_513_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 1, 1, 1, 0

entry   sequence_514_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 1, 0

entry   sequence_515_frames
    .byte   1, 1, 1, 1, 1, 4, 1, 1, 30, 1, 0

entry   sequence_516_frames
    .byte   1, 1, 1, 0

entry   sequence_517_frames
    .byte   11, 1, 0

entry   sequence_518_frames
    .byte   11, 1, 0

entry   sequence_519_frames
    .byte   1, 1, 1, 0

entry   sequence_520_frames
    .byte   1, 1, 0

entry   sequence_521_frames
    .byte   1, 1, 0

entry   sequence_522_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_523_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_524_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_525_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_526_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_527_frames
    .byte   1, 1, 1, 1, 30, 1, 0

entry   sequence_528_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_529_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_530_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_531_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_532_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_533_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_534_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_535_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_536_frames
    .byte   1, 1, 0

entry   sequence_537_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_538_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_539_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_540_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_541_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_542_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_543_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_544_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_545_frames
    .byte   1, 1, 29, 1, 0

entry   sequence_546_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_547_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_548_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_549_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_550_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_551_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_552_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_553_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_554_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_555_frames
    .byte   1, 1, 1, 1, 1, 1, 70, 1, 0

entry   sequence_556_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_557_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_558_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_559_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_560_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_561_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_562_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_563_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_564_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_565_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_566_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_567_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_568_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_569_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_570_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_571_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_572_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_573_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_574_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_575_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_576_frames
    .byte   1, 1, 0

entry   sequence_577_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_578_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_579_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_580_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_581_frames
    .byte   1, 1, 42, 1, 0

entry   sequence_582_frames
    .byte   1, 1, 42, 1, 1, 1, 0

entry   sequence_583_frames
    .byte   1, 1, 42, 1, 0

entry   sequence_584_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_585_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_586_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_587_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_588_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_589_frames
    .byte   1, 1, 1, 1, 1, 1, 0

entry   sequence_590_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_591_frames
    .byte   1, 1, 0

entry   sequence_592_frames
    .byte   1, 1, 42, 1, 0

entry   sequence_593_frames
    .byte   1, 1, 42, 1, 1, 1, 0

entry   sequence_594_frames
    .byte   1, 1, 42, 1, 0

entry   sequence_595_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_596_frames
    .byte   1, 1, 0

entry   sequence_597_frames
    .byte   1, 1, 0

entry   sequence_598_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_599_frames
    .byte   1, 1, 0

entry   sequence_600_frames
    .byte   1, 1, 0

entry   sequence_601_frames
    .byte   1, 1, 12, 1, 0

entry   sequence_602_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_603_frames
    .byte   1, 1, 1, 1, 10, 1, 1, 1, 1, 0

entry   sequence_604_frames
    .byte   1, 1, 0

entry   sequence_605_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_606_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_607_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_608_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_609_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
entry   sequence_610_frames
    .byte   1, 1, 20, 1, 0

entry   sequence_611_frames
    .byte   1, 1, 20, 1, 0

entry   sequence_612_frames
    .byte   1, 1, 1, 0

entry   sequence_613_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_614_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_615_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_616_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_617_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_618_frames
    .byte   1, 1, 1, 0

entry   sequence_619_frames
    .byte   1, 1, 1, 0

entry   sequence_620_frames
    .byte   1, 1, 1, 0

entry   sequence_621_frames
    .byte   1, 1, 1, 0

entry   sequence_622_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_623_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 0

entry   sequence_624_frames
    .byte   1, 1, 0

entry   sequence_625_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_626_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_627_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_628_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_629_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_630_frames
    .byte   1, 1, 18, 1, 1, 0

entry   sequence_631_frames
    .byte   1, 1, 18, 1, 1, 7, 1, 0

entry   sequence_632_frames
    .byte   1, 1, 0

entry   sequence_633_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_634_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_635_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_636_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_637_frames
    .byte   1, 1, 0

entry   sequence_638_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_639_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_640_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_641_frames
    .byte   1, 1, 0

entry   sequence_642_frames
    .byte   1, 1, 0

entry   sequence_643_frames
    .byte   1, 1, 0

entry   sequence_644_frames
    .byte   1, 1, 0

entry   sequence_645_frames
    .byte   1, 1, 0

entry   sequence_646_frames
    .byte   1, 1, 0

entry   sequence_647_frames
    .byte   1, 1, 1, 0

entry   sequence_648_frames
    .byte   1, 1, 1, 0

entry   sequence_649_frames
    .byte   1, 1, 1, 0

entry   sequence_650_frames
    .byte   1, 1, 1, 0

entry   sequence_651_frames
    .byte   1, 1, 0

entry   sequence_652_frames
    .byte   1, 1, 0

entry   sequence_653_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_654_frames
    .byte   1, 1, 1, 1, 0

entry   sequence_655_frames
    .byte   1, 1, 20, 1, 0

entry   sequence_656_frames
    .byte   1, 1, 20, 1, 0

entry   sequence_657_frames
    .byte   1, 0

entry   sequence_658_frames
    .byte   1, 1, 1, 0

entry   sequence_659_frames
    .byte   1, 1, 1, 5, 0

entry   sequence_660_frames
    .byte   1, 1, 50, 0

entry   sequence_661_frames
    .byte   1, 0

entry   sequence_662_frames
    .byte   1, 1, 1, 0

entry   sequence_663_frames
    .byte   1, 1, 30, 0

entry   sequence_664_frames
    .byte   1, 0

entry   sequence_665_frames
    .byte   10, 0

entry   sequence_666_frames
    .byte   1, 1, 1, 0

entry   sequence_667_frames
    .byte   1, 1, 1, 20, 1, 1, 0

entry   sequence_668_frames
    .byte   1, 1, 1, 20, 1, 1, 0

entry   sequence_669_frames
    .byte   1, 1, 1, 20, 1, 1, 0

entry   sequence_670_frames
    .byte   1, 1, 1, 20, 1, 1, 0

entry   sequence_671_frames
    .byte   1, 1, 1, 20, 1, 0

entry   sequence_672_frames
    .byte   1, 1, 1, 20, 1, 0

entry   sequence_673_frames
    .byte   1, 0

entry   sequence_674_frames
    .byte   10, 0

entry   sequence_675_frames
    .byte   1, 1, 1, 0

entry   sequence_676_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_677_frames
    .byte   1, 1, 1, 1, 1, 0

entry   sequence_678_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
entry   sequence_679_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
entry   sequence_680_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
entry   sequence_681_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
entry   sequence_682_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
entry   sequence_683_frames
    .byte   1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .byte   0, 0, 0

entry   grace_cpu_attacks_air_0
    .2byte  1, 0, 0, 0

entry   grace_cpu_attacks_air_1
    .2byte  246, 0, 0, 0

entry   grace_cpu_attacks_air_2
    .2byte  281, 0, 0, 0

entry   grace_cpu_attacks_air_3
    .2byte  91, 0, 0, 0

entry   grace_cpu_attacks_air_4
    .2byte  275, 0, 0, 0

entry   grace_cpu_attacks_air_5
    .2byte  641, 0, 0, 0

entry   grace_cpu_attacks_0
    .2byte  18, 0, 0, 0

entry   grace_cpu_attacks_1
    .2byte  55, 0, 0, 0

entry   grace_cpu_attacks_2
    .2byte  56, 0, 0, 0

entry   grace_cpu_attacks_3
    .2byte  156, 0, 0, 0

entry   grace_cpu_attacks_4
    .2byte  87, 0, 0, 0

entry   grace_cpu_attacks_5
    .2byte  9, 0, 0, 0

entry   grace_cpu_attacks_6
    .2byte  11, 0, 0, 0

entry   grace_cpu_attacks_7
    .2byte  14, 0, 0, 0

entry   grace_cpu_attacks_8
    .2byte  29, 0, 0, 0

entry   grace_cpu_attacks_9
    .2byte  97, 0, 0, 0

entry   grace_cpu_attacks_10
    .2byte  16, 0, 0, 0

entry   grace_cpu_attacks_11
    .2byte  256, 0, 0, 0

entry   grace_cpu_attacks_12
    .2byte  259, 0, 0, 0

entry   grace_cpu_attacks_13
    .2byte  263, 0, 0, 0

entry   grace_cpu_attacks_14
    .2byte  250, 0, 0, 0

entry   grace_cpu_attacks_15
    .2byte  252, 0, 0, 0

entry   grace_cpu_attacks_16
    .2byte  253, 0, 0, 0

entry   grace_cpu_attacks_17
    .2byte  257, 0, 0, 0

entry   grace_cpu_attacks_18
    .2byte  247, 0, 0, 0

entry   grace_cpu_attacks_19
    .2byte  271, 0, 0, 0

entry   grace_cpu_attacks_20
    .2byte  265, 0, 0, 0

entry   grace_cpu_attacks_21
    .2byte  266, 0, 0, 0

entry   grace_cpu_attacks_22
    .2byte  342, 0, 0, 0

entry   grace_cpu_attacks_23
    .2byte  324, 0, 0, 0

entry   grace_cpu_attacks_24
    .2byte  316, 0, 0, 0

entry   grace_cpu_attacks_25
    .2byte  339, 0, 0, 0

entry   grace_cpu_attacks_26
    .2byte  338, 0, 0, 0

entry   grace_cpu_attacks_27
    .2byte  337, 0, 0, 0

entry   grace_cpu_attacks_28
    .2byte  279, 0, 0, 0

entry   grace_cpu_attacks_29
    .2byte  362, 0, 0, 0

entry   grace_cpu_attacks_30
    .2byte  363, 0, 0, 0

entry   grace_cpu_attacks_31
    .2byte  364, 0, 0, 0

entry   grace_cpu_attacks_32
    .2byte  365, 0, 0, 0

entry   grace_cpu_attacks_33
    .2byte  367, 0, 0, 0

entry   grace_cpu_attacks_34
    .2byte  327, 0, 0, 0

entry   grace_cpu_attacks_35
    .2byte  371, 0, 0, 0

entry   grace_cpu_attacks_36
    .2byte  525, 0, 0, 0

entry   grace_cpu_attacks_37
    .2byte  526, 0, 0, 0

entry   grace_cpu_attacks_38
    .2byte  527, 0, 0, 0

entry   grace_cpu_attacks_39
    .2byte  529, 0, 0, 0

entry   grace_cpu_attacks_40
    .2byte  530, 0, 0, 0

entry   grace_cpu_attacks_41
    .2byte  531, 0, 0, 0

entry   grace_cpu_attacks_42
    .2byte  532, 0, 0, 0

entry   grace_cpu_attacks_43
    .2byte  533, 0, 0, 0

entry   grace_cpu_attacks_44
    .2byte  534, 0, 0, 0

entry   grace_cpu_attacks_45
    .2byte  535, 0, 0, 0

entry   grace_cpu_attacks_46
    .2byte  580, 0, 0, 0

entry   grace_cpu_attacks_47
    .2byte  537, 0, 0, 0

entry   grace_cpu_attacks_48
    .2byte  541, 0, 0, 0

entry   grace_cpu_attacks_49
    .2byte  543, 0, 0, 0

entry   grace_cpu_attacks_50
    .2byte  544, 0, 0, 0

entry   grace_cpu_attacks_51
    .2byte  546, 0, 0, 0

entry   grace_cpu_attacks_52
    .2byte  548, 0, 0, 0

entry   grace_cpu_attacks_53
    .2byte  549, 0, 0, 0

entry   grace_cpu_attacks_54
    .2byte  550, 0, 0, 0

entry   grace_cpu_attacks_55
    .2byte  552, 0, 0, 0

entry   grace_cpu_attacks_56
    .2byte  556, 0, 0, 0

entry   grace_cpu_attacks_57
    .2byte  557, 0, 0, 0

entry   grace_cpu_attacks_58
    .2byte  553, 0, 0, 0

entry   grace_cpu_attacks_59
    .2byte  554, 0, 0, 0

entry   grace_cpu_attacks_60
    .2byte  555, 0, 0, 0

entry   grace_cpu_attacks_61
    .2byte  558, 0, 0, 0

entry   grace_cpu_attacks_62
    .2byte  559, 0, 0, 0

entry   grace_cpu_attacks_63
    .2byte  560, 0, 0, 0

entry   grace_cpu_attacks_64
    .2byte  561, 0, 0, 0

entry   grace_cpu_attacks_65
    .2byte  562, 0, 0, 0

entry   grace_cpu_attacks_66
    .2byte  563, 0, 0, 0

entry   grace_cpu_attacks_67
    .2byte  638, 0, 0, 0

entry   grace_cpu_attacks_68
    .2byte  639, 0, 0, 0

entry   grace_cpu_attacks_69
    .2byte  640, 0, 0, 0

entry   grace_cpu_attacks_70
    .2byte  14, 327, 0, 0

entry   grace_cpu_attacks_71
    .2byte  14, 279, 0, 0

entry   grace_cpu_attacks_72
    .2byte  14, 14, 544, 0

entry   grace_cpu_attacks_73
    .2byte  14, 534, 364, 639

entry   grace_cpu_attacks_74
    .2byte  14, 534, 367, 29

entry   grace_cpu_attacks_75
    .2byte  14, 532, 560, 0

entry   grace_cpu_attacks_76
    .2byte  14, 532, 14, 279

entry   grace_cpu_attacks_77
    .2byte  14, 532, 14, 327

entry   grace_cpu_attacks_78
    .2byte  14, 551, 316, 279

entry   grace_cpu_attacks_79
    .2byte  14, 551, 316, 327

entry   grace_cpu_attacks_80
    .2byte  14, 551, 279, 0

entry   grace_cpu_attacks_81
    .2byte  14, 551, 327, 0

entry   grace_cpu_attacks_82
    .2byte  14, 551, 97, 0

entry   grace_cpu_attacks_83
    .2byte  14, 552, 42, 0

entry   grace_cpu_attacks_84
    .2byte  14, 549, 16, 279

entry   grace_cpu_attacks_85
    .2byte  14, 549, 16, 327

entry   grace_cpu_attacks_86
    .2byte  14, 561, 42, 0

entry   grace_cpu_attacks_87
    .2byte  14, 560, 325, 56

entry   grace_cpu_attacks_88
    .2byte  549, 305, 29, 0

entry   grace_cpu_attacks_89
    .2byte  552, 534, 279, 0

entry   grace_cpu_attacks_90
    .2byte  367, 337, 549, 532

entry   grace_cpu_attacks_91
    .2byte  534, 364, 639, 0

entry   grace_cpu_attacks_92
    .2byte  534, 367, 16, 279

entry   grace_cpu_attacks_93
    .2byte  534, 367, 16, 327

entry   grace_cpu_attacks_94
    .2byte  534, 362, 335, 580

entry   grace_cpu_attacks_95
    .2byte  535, 526, 56, 0

entry   grace_cpu_attacks_96
    .2byte  535, 532, 29, 0

entry   grace_cpu_attacks_97
    .2byte  535, 42, 0, 0

entry   grace_cpu_attacks_98
    .2byte  532, 533, 42, 0

entry   grace_cpu_attacks_99
    .2byte  532, 532, 14, 279

entry   grace_cpu_attacks_100
    .2byte  532, 532, 14, 327

entry   grace_cpu_attacks_101
    .2byte  316, 535, 532, 316

entry   grace_cpu_attacks_102
    .2byte  316, 535, 535, 281

entry   grace_cpu_attacks_103
    .2byte  316, 580, 91, 279

entry   grace_cpu_attacks_104
    .2byte  14, 659, 520, 0

entry   grace_cpu_attacks_105
    .2byte  14, 659, 441, 0

entry   grace_cpu_attacks_106
    .2byte  14, 471, 0, 0

entry   grace_cpu_attacks_107
    .2byte  14, 520, 0, 0

entry   grace_cpu_attacks_108
    .2byte  14, 441, 0, 0

entry   grace_cpu_attacks_109
    .2byte  14, 471, 0, 0

entry   grace_cpu_attacks_foe_attacks_0
    .2byte  18, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_1
    .2byte  55, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_2
    .2byte  56, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_3
    .2byte  156, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_4
    .2byte  87, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_5
    .2byte  9, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_6
    .2byte  11, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_7
    .2byte  14, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_8
    .2byte  29, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_9
    .2byte  97, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_10
    .2byte  327, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_11
    .2byte  544, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_12
    .2byte  546, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_13
    .2byte  548, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_14
    .2byte  549, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_15
    .2byte  550, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_16
    .2byte  552, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_17
    .2byte  556, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_18
    .2byte  557, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_19
    .2byte  553, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_20
    .2byte  554, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_21
    .2byte  555, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_22
    .2byte  558, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_23
    .2byte  559, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_24
    .2byte  560, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_25
    .2byte  561, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_26
    .2byte  562, 0, 0, 0

entry   grace_cpu_attacks_foe_attacks_27
    .2byte  563, 0, 0, 0

entry   grace_cpu_attacks_crouching_0
    .2byte  91, 0, 0, 0

entry   grace_cpu_attacks_crouching_1
    .2byte  281, 0, 0, 0

entry   grace_cpu_attacks_crouching_2
    .2byte  536, 0, 0, 0

entry   grace_cpu_attacks_crouching_3
    .2byte  537, 0, 0, 0

entry   grace_cpu_attacks_crouching_4
    .2byte  541, 0, 0, 0

entry   grace_cpu_attacks_crouching_5
    .2byte  543, 0, 0, 0

entry   grace_cpu_attacks_crouching_6
    .2byte  544, 0, 0, 0

entry   grace_cpu_attacks_crouching_7
    .2byte  546, 0, 0, 0

entry   grace_cpu_attacks_crouching_8
    .2byte  548, 0, 0, 0

entry   grace_cpu_attacks_crouching_9
    .2byte  549, 0, 0, 0

entry   grace_cpu_attacks_crouching_10
    .2byte  550, 0, 0, 0

entry   grace_cpu_attacks_crouching_11
    .2byte  552, 0, 0, 0

entry   grace_cpu_attacks_crouching_12
    .2byte  556, 0, 0, 0

entry   grace_cpu_attacks_crouching_13
    .2byte  557, 0, 0, 0

entry   grace_cpu_attacks_crouching_14
    .2byte  553, 0, 0, 0

entry   grace_cpu_attacks_crouching_15
    .2byte  554, 0, 0, 0

entry   grace_cpu_attacks_crouching_16
    .2byte  555, 0, 0, 0

entry   grace_cpu_attacks_crouching_17
    .2byte  558, 0, 0, 0

entry   grace_cpu_attacks_crouching_18
    .2byte  559, 0, 0, 0

entry   grace_cpu_attacks_crouching_19
    .2byte  560, 0, 0, 0

entry   grace_cpu_attacks_crouching_20
    .2byte  561, 0, 0, 0

entry   grace_cpu_attacks_crouching_21
    .2byte  562, 0, 0, 0

entry   grace_cpu_attacks_crouching_22
    .2byte  563, 0, 0, 0

entry   grace_cpu_attacks_foe_behind_0
    .2byte  91, 0, 0, 0

entry   grace_cpu_attacks_foe_behind_1
    .2byte  57, 0, 0, 0

entry   grace_cpu_attacks_foe_behind_2
    .2byte  30, 0, 0, 0

entry   grace_cpu_attacks_foe_behind_3
    .2byte  37, 0, 0, 0

entry   grace_cpu_attacks_foe_behind_4
    .2byte  42, 0, 0, 0

entry   grace_cpu_attacks_foe_behind_5
    .2byte  281, 0, 0, 0

entry   grace_cpu_attacks_foe_behind_6
    .2byte  266, 0, 0, 0

entry   grace_cpu_attacks_foe_behind_7
    .2byte  272, 0, 0, 0

entry   grace_cpu_attacks_foe_behind_8
    .2byte  273, 0, 0, 0

entry   grace_cpu_attacks_foe_behind_9
    .2byte  293, 0, 0, 0

entry   grace_cpu_attacks_foe_down_0
    .2byte  281, 0, 0, 0

entry   grace_cpu_throws_0
    .2byte  520, 0, 0, 0

entry   grace_cpu_throws_1
    .2byte  441, 0, 0, 0

entry   grace_cpu_throws_2
    .2byte  455, 0, 0, 0

entry   grace_cpu_throws_foe_crouches_0
    .2byte  471, 0, 0, 0

entry   grace_cpu_back_throws_0
    .2byte  441, 0, 0, 0

entry   grace_cpu_back_throws_crouches_0
    .2byte  441, 0, 0, 0

entry   bahn_cpu_attacks_0
    .2byte  202, 0, 0, 0

entry   bahn_cpu_attacks_1
    .2byte  203, 0, 0, 0

entry   bahn_cpu_attacks_2
    .2byte  213, 0, 0, 0

entry   bahn_cpu_attacks_3
    .2byte  214, 0, 0, 0

entry   bahn_cpu_attacks_4
    .2byte  215, 0, 0, 0

entry   bahn_cpu_attacks_5
    .2byte  150, 0, 0, 0

entry   bahn_cpu_attacks_6
    .2byte  130, 0, 0, 0

entry   bahn_cpu_attacks_7
    .2byte  91, 0, 0, 0

entry   bahn_cpu_attacks_8
    .2byte  201, 0, 0, 0

entry   bahn_cpu_attacks_9
    .2byte  156, 0, 0, 0

entry   bahn_cpu_attacks_10
    .2byte  167, 0, 0, 0

entry   bahn_cpu_attacks_11
    .2byte  168, 0, 0, 0

entry   bahn_cpu_attacks_12
    .2byte  106, 0, 0, 0

entry   bahn_cpu_attacks_13
    .2byte  176, 0, 0, 0

entry   bahn_cpu_attacks_14
    .2byte  146, 0, 0, 0

entry   bahn_cpu_attacks_15
    .2byte  59, 0, 0, 0

entry   bahn_cpu_attacks_16
    .2byte  100, 0, 0, 0

entry   bahn_cpu_attacks_17
    .2byte  87, 0, 0, 0

entry   bahn_cpu_attacks_18
    .2byte  335, 0, 0, 0

entry   bahn_cpu_attacks_19
    .2byte  336, 0, 0, 0

entry   bahn_cpu_attacks_20
    .2byte  307, 0, 0, 0

entry   bahn_cpu_attacks_21
    .2byte  308, 0, 0, 0

entry   bahn_cpu_attacks_22
    .2byte  246, 0, 0, 0

entry   bahn_cpu_attacks_23
    .2byte  247, 0, 0, 0

entry   bahn_cpu_attacks_24
    .2byte  281, 0, 0, 0

entry   bahn_cpu_attacks_25
    .2byte  439, 0, 0, 0

entry   bahn_cpu_attacks_26
    .2byte  426, 0, 0, 0

entry   bahn_cpu_attacks_27
    .2byte  408, 0, 0, 0

entry   bahn_cpu_attacks_28
    .2byte  420, 0, 0, 0

entry   bahn_cpu_attacks_29
    .2byte  428, 0, 0, 0

entry   bahn_cpu_attacks_30
    .2byte  429, 0, 0, 0

entry   bahn_cpu_attacks_31
    .2byte  371, 0, 0, 0

entry   bahn_cpu_attacks_32
    .2byte  382, 0, 0, 0

entry   bahn_cpu_attacks_33
    .2byte  383, 0, 0, 0

entry   bahn_cpu_attacks_34
    .2byte  384, 0, 0, 0

entry   bahn_cpu_attacks_35
    .2byte  438, 0, 0, 0

entry   bahn_cpu_attacks_36
    .2byte  393, 0, 0, 0

entry   bahn_cpu_attacks_37
    .2byte  395, 0, 0, 0

entry   bahn_cpu_attacks_38
    .2byte  521, 0, 0, 0

entry   bahn_cpu_attacks_39
    .2byte  624, 0, 0, 0

entry   bahn_cpu_attacks_40
    .2byte  625, 0, 0, 0

entry   bahn_cpu_attacks_41
    .2byte  629, 0, 0, 0

entry   bahn_cpu_attacks_42
    .2byte  420, 59, 426, 439

entry   bahn_cpu_attacks_43
    .2byte  420, 59, 426, 100

entry   bahn_cpu_attacks_44
    .2byte  426, 439, 0, 0

entry   bahn_cpu_attacks_45
    .2byte  659, 91, 659, 468

entry   bahn_cpu_attacks_46
    .2byte  382, 466, 0, 0

entry   bahn_cpu_attacks_47
    .2byte  382, 468, 0, 0

entry   bahn_cpu_attacks_48
    .2byte  383, 426, 439, 0

entry   bahn_cpu_attacks_49
    .2byte  383, 426, 383, 100

entry   bahn_cpu_attacks_50
    .2byte  383, 426, 384, 0

entry   bahn_cpu_attacks_51
    .2byte  91, 428, 59, 439

entry   bahn_cpu_attacks_52
    .2byte  336, 466, 0, 0

entry   bahn_cpu_attacks_53
    .2byte  336, 445, 420, 439

entry   bahn_cpu_attacks_54
    .2byte  336, 446, 0, 0

entry   bahn_cpu_attacks_foe_attacks_0
    .2byte  59, 0, 0, 0

entry   bahn_cpu_attacks_foe_attacks_1
    .2byte  106, 0, 0, 0

entry   bahn_cpu_attacks_foe_attacks_2
    .2byte  1, 0, 0, 0

entry   bahn_cpu_attacks_foe_attacks_3
    .2byte  87, 0, 0, 0

entry   bahn_cpu_attacks_foe_attacks_4
    .2byte  150, 0, 0, 0

entry   bahn_cpu_attacks_foe_attacks_5
    .2byte  130, 0, 0, 0

entry   bahn_cpu_attacks_foe_attacks_6
    .2byte  91, 0, 0, 0

entry   bahn_cpu_attacks_crouching_0
    .2byte  91, 0, 0, 0

entry   bahn_cpu_attacks_crouching_1
    .2byte  106, 0, 0, 0

entry   bahn_cpu_attacks_crouching_2
    .2byte  200, 0, 0, 0

entry   bahn_cpu_attacks_crouching_3
    .2byte  281, 0, 0, 0

entry   bahn_cpu_attacks_foe_down_0
    .2byte  91, 0, 0, 0

entry   bahn_cpu_attacks_foe_down_1
    .2byte  92, 0, 0, 0

entry   bahn_cpu_attacks_foe_behind_0
    .2byte  91, 0, 0, 0

entry   bahn_cpu_attacks_foe_behind_1
    .2byte  2, 0, 0, 0

entry   bahn_cpu_attacks_foe_behind_2
    .2byte  281, 0, 0, 0

entry   bahn_cpu_attacks_foe_behind_3
    .2byte  246, 0, 0, 0

entry   bahn_cpu_attacks_foe_behind_4
    .2byte  293, 0, 0, 0

entry   bahn_cpu_throws_0
    .2byte  453, 0, 0, 0

entry   bahn_cpu_throws_1
    .2byte  441, 0, 0, 0

entry   bahn_cpu_throws_2
    .2byte  446, 0, 0, 0

entry   bahn_cpu_throws_3
    .2byte  445, 0, 0, 0

entry   bahn_cpu_throws_4
    .2byte  468, 0, 0, 0

entry   bahn_cpu_throws_foe_crouches_0
    .2byte  471, 0, 0, 0

entry   bahn_cpu_back_throws_0
    .2byte  441, 0, 0, 0

entry   bahn_cpu_back_throws_crouches_0
    .2byte  441, 0, 0, 0

entry   raxel_cpu_attacks_0
    .2byte  156, 0, 0, 0

entry   raxel_cpu_attacks_1
    .2byte  202, 0, 0, 0

entry   raxel_cpu_attacks_2
    .2byte  204, 0, 0, 0

entry   raxel_cpu_attacks_3
    .2byte  106, 0, 0, 0

entry   raxel_cpu_attacks_4
    .2byte  113, 0, 0, 0

entry   raxel_cpu_attacks_5
    .2byte  113, 0, 0, 0

entry   raxel_cpu_attacks_6
    .2byte  66, 0, 0, 0

entry   raxel_cpu_attacks_7
    .2byte  68, 0, 0, 0

entry   raxel_cpu_attacks_8
    .2byte  78, 0, 0, 0

entry   raxel_cpu_attacks_9
    .2byte  79, 0, 0, 0

entry   raxel_cpu_attacks_10
    .2byte  80, 0, 0, 0

entry   raxel_cpu_attacks_11
    .2byte  81, 0, 0, 0

entry   raxel_cpu_attacks_12
    .2byte  18, 0, 0, 0

entry   raxel_cpu_attacks_13
    .2byte  29, 0, 0, 0

entry   raxel_cpu_attacks_14
    .2byte  9, 0, 0, 0

entry   raxel_cpu_attacks_15
    .2byte  14, 0, 0, 0

entry   raxel_cpu_attacks_16
    .2byte  275, 0, 0, 0

entry   raxel_cpu_attacks_17
    .2byte  277, 0, 0, 0

entry   raxel_cpu_attacks_18
    .2byte  310, 0, 0, 0

entry   raxel_cpu_attacks_19
    .2byte  311, 0, 0, 0

entry   raxel_cpu_attacks_20
    .2byte  279, 0, 0, 0

entry   raxel_cpu_attacks_21
    .2byte  265, 0, 0, 0

entry   raxel_cpu_attacks_22
    .2byte  266, 0, 0, 0

entry   raxel_cpu_attacks_23
    .2byte  247, 0, 0, 0

entry   raxel_cpu_attacks_24
    .2byte  327, 0, 0, 0

entry   raxel_cpu_attacks_25
    .2byte  281, 0, 0, 0

entry   raxel_cpu_attacks_26
    .2byte  310, 0, 0, 0

entry   raxel_cpu_attacks_27
    .2byte  311, 0, 0, 0

entry   raxel_cpu_attacks_28
    .2byte  266, 0, 0, 0

entry   raxel_cpu_attacks_29
    .2byte  419, 0, 0, 0

entry   raxel_cpu_attacks_30
    .2byte  426, 0, 0, 0

entry   raxel_cpu_attacks_31
    .2byte  428, 0, 0, 0

entry   raxel_cpu_attacks_32
    .2byte  393, 0, 0, 0

entry   raxel_cpu_attacks_33
    .2byte  395, 0, 0, 0

entry   raxel_cpu_attacks_34
    .2byte  397, 0, 0, 0

entry   raxel_cpu_attacks_35
    .2byte  398, 0, 0, 0

entry   raxel_cpu_attacks_36
    .2byte  400, 0, 0, 0

entry   raxel_cpu_attacks_37
    .2byte  399, 0, 0, 0

entry   raxel_cpu_attacks_38
    .2byte  371, 0, 0, 0

entry   raxel_cpu_attacks_39
    .2byte  589, 0, 0, 0

entry   raxel_cpu_attacks_40
    .2byte  590, 0, 0, 0

entry   raxel_cpu_attacks_41
    .2byte  578, 0, 0, 0

entry   raxel_cpu_attacks_42
    .2byte  579, 0, 0, 0

entry   raxel_cpu_attacks_43
    .2byte  536, 0, 0, 0

entry   raxel_cpu_attacks_44
    .2byte  521, 0, 0, 0

entry   raxel_cpu_attacks_45
    .2byte  625, 0, 0, 0

entry   raxel_cpu_attacks_46
    .2byte  627, 0, 0, 0

entry   raxel_cpu_attacks_47
    .2byte  629, 0, 0, 0

entry   raxel_cpu_attacks_48
    .2byte  202, 590, 0, 0

entry   raxel_cpu_attacks_49
    .2byte  14, 515, 0, 0

entry   raxel_cpu_attacks_50
    .2byte  14, 81, 0, 0

entry   raxel_cpu_attacks_51
    .2byte  14, 579, 0, 0

entry   raxel_cpu_attacks_52
    .2byte  14, 400, 0, 0

entry   raxel_cpu_attacks_53
    .2byte  14, 399, 0, 0

entry   raxel_cpu_attacks_54
    .2byte  247, 625, 0, 0

entry   raxel_cpu_attacks_55
    .2byte  247, 327, 0, 0

entry   raxel_cpu_attacks_foe_attacks_0
    .2byte  113, 0, 0, 0

entry   raxel_cpu_attacks_foe_attacks_1
    .2byte  2, 0, 0, 0

entry   raxel_cpu_attacks_foe_attacks_2
    .2byte  18, 0, 0, 0

entry   raxel_cpu_attacks_foe_attacks_3
    .2byte  91, 0, 0, 0

entry   raxel_cpu_attacks_foe_attacks_4
    .2byte  275, 0, 0, 0

entry   raxel_cpu_attacks_foe_attacks_5
    .2byte  327, 0, 0, 0

entry   raxel_cpu_attacks_foe_attacks_6
    .2byte  281, 0, 0, 0

entry   raxel_cpu_attacks_crouching_0
    .2byte  91, 0, 0, 0

entry   raxel_cpu_attacks_crouching_1
    .2byte  281, 0, 0, 0

entry   raxel_cpu_attacks_crouching_2
    .2byte  246, 0, 0, 0

entry   raxel_cpu_attacks_foe_down_0
    .2byte  281, 0, 0, 0

entry   raxel_cpu_attacks_foe_behind_0
    .2byte  91, 0, 0, 0

entry   raxel_cpu_attacks_foe_behind_1
    .2byte  42, 0, 0, 0

entry   raxel_cpu_attacks_foe_behind_2
    .2byte  55, 0, 0, 0

entry   raxel_cpu_attacks_foe_behind_3
    .2byte  281, 0, 0, 0

entry   raxel_cpu_attacks_foe_behind_4
    .2byte  246, 0, 0, 0

entry   raxel_cpu_attacks_foe_behind_5
    .2byte  293, 0, 0, 0

entry   raxel_cpu_throws_0
    .2byte  454, 0, 0, 0

entry   raxel_cpu_throws_1
    .2byte  516, 0, 0, 0

entry   raxel_cpu_throws_2
    .2byte  459, 0, 0, 0

entry   raxel_cpu_throws_3
    .2byte  441, 0, 0, 0

entry   raxel_cpu_throws_4
    .2byte  500, 0, 0, 0

entry   raxel_cpu_throws_5
    .2byte  504, 0, 0, 0

entry   raxel_cpu_throws_6
    .2byte  515, 0, 0, 0

entry   raxel_cpu_throws_foe_crouches_0
    .2byte  471, 0, 0, 0

entry   raxel_cpu_back_throws_0
    .2byte  441, 0, 0, 0

entry   raxel_cpu_back_throws_crouches_0
    .2byte  441, 0, 0, 0

entry   tokio_cpu_attacks_0
    .2byte  106, 0, 0, 0

entry   tokio_cpu_attacks_1
    .2byte  157, 0, 0, 0

entry   tokio_cpu_attacks_2
    .2byte  158, 0, 0, 0

entry   tokio_cpu_attacks_3
    .2byte  159, 0, 0, 0

entry   tokio_cpu_attacks_4
    .2byte  160, 0, 0, 0

entry   tokio_cpu_attacks_5
    .2byte  161, 0, 0, 0

entry   tokio_cpu_attacks_6
    .2byte  162, 0, 0, 0

entry   tokio_cpu_attacks_7
    .2byte  163, 0, 0, 0

entry   tokio_cpu_attacks_8
    .2byte  166, 0, 0, 0

entry   tokio_cpu_attacks_9
    .2byte  164, 0, 0, 0

entry   tokio_cpu_attacks_10
    .2byte  165, 0, 0, 0

entry   tokio_cpu_attacks_11
    .2byte  66, 0, 0, 0

entry   tokio_cpu_attacks_12
    .2byte  68, 0, 0, 0

entry   tokio_cpu_attacks_13
    .2byte  67, 0, 0, 0

entry   tokio_cpu_attacks_14
    .2byte  72, 0, 0, 0

entry   tokio_cpu_attacks_15
    .2byte  92, 0, 0, 0

entry   tokio_cpu_attacks_16
    .2byte  93, 0, 0, 0

entry   tokio_cpu_attacks_17
    .2byte  18, 0, 0, 0

entry   tokio_cpu_attacks_18
    .2byte  29, 0, 0, 0

entry   tokio_cpu_attacks_19
    .2byte  11, 0, 0, 0

entry   tokio_cpu_attacks_20
    .2byte  12, 0, 0, 0

entry   tokio_cpu_attacks_21
    .2byte  13, 0, 0, 0

entry   tokio_cpu_attacks_22
    .2byte  275, 0, 0, 0

entry   tokio_cpu_attacks_23
    .2byte  314, 0, 0, 0

entry   tokio_cpu_attacks_24
    .2byte  317, 0, 0, 0

entry   tokio_cpu_attacks_25
    .2byte  279, 0, 0, 0

entry   tokio_cpu_attacks_26
    .2byte  362, 0, 0, 0

entry   tokio_cpu_attacks_27
    .2byte  265, 0, 0, 0

entry   tokio_cpu_attacks_28
    .2byte  266, 0, 0, 0

entry   tokio_cpu_attacks_29
    .2byte  267, 0, 0, 0

entry   tokio_cpu_attacks_30
    .2byte  250, 0, 0, 0

entry   tokio_cpu_attacks_31
    .2byte  249, 0, 0, 0

entry   tokio_cpu_attacks_32
    .2byte  257, 0, 0, 0

entry   tokio_cpu_attacks_33
    .2byte  258, 0, 0, 0

entry   tokio_cpu_attacks_34
    .2byte  256, 0, 0, 0

entry   tokio_cpu_attacks_35
    .2byte  260, 0, 0, 0

entry   tokio_cpu_attacks_36
    .2byte  261, 0, 0, 0

entry   tokio_cpu_attacks_37
    .2byte  262, 0, 0, 0

entry   tokio_cpu_attacks_38
    .2byte  327, 0, 0, 0

entry   tokio_cpu_attacks_39
    .2byte  429, 0, 0, 0

entry   tokio_cpu_attacks_40
    .2byte  595, 0, 0, 0

entry   tokio_cpu_attacks_41
    .2byte  601, 0, 0, 0

entry   tokio_cpu_attacks_42
    .2byte  541, 0, 0, 0

entry   tokio_cpu_attacks_43
    .2byte  542, 0, 0, 0

entry   tokio_cpu_attacks_44
    .2byte  540, 0, 0, 0

entry   tokio_cpu_attacks_45
    .2byte  567, 0, 0, 0

entry   tokio_cpu_attacks_46
    .2byte  566, 0, 0, 0

entry   tokio_cpu_attacks_47
    .2byte  570, 0, 0, 0

entry   tokio_cpu_attacks_48
    .2byte  571, 0, 0, 0

entry   tokio_cpu_attacks_49
    .2byte  569, 0, 0, 0

entry   tokio_cpu_attacks_50
    .2byte  573, 0, 0, 0

entry   tokio_cpu_attacks_51
    .2byte  574, 0, 0, 0

entry   tokio_cpu_attacks_52
    .2byte  575, 0, 0, 0

entry   tokio_cpu_attacks_53
    .2byte  528, 0, 0, 0

entry   tokio_cpu_attacks_54
    .2byte  525, 0, 0, 0

entry   tokio_cpu_attacks_55
    .2byte  526, 0, 0, 0

entry   tokio_cpu_attacks_56
    .2byte  653, 0, 0, 0

entry   tokio_cpu_attacks_57
    .2byte  654, 0, 0, 0

entry   tokio_cpu_attacks_58
    .2byte  655, 0, 0, 0

entry   tokio_cpu_attacks_59
    .2byte  656, 0, 0, 0

entry   tokio_cpu_attacks_60
    .2byte  625, 0, 0, 0

entry   tokio_cpu_attacks_61
    .2byte  627, 0, 0, 0

entry   tokio_cpu_attacks_62
    .2byte  629, 0, 0, 0

entry   tokio_cpu_attacks_63
    .2byte  659, 93, 0, 0

entry   tokio_cpu_attacks_64
    .2byte  659, 459, 0, 0

entry   tokio_cpu_attacks_65
    .2byte  131, 542, 0, 0

entry   tokio_cpu_attacks_66
    .2byte  131, 87, 0, 0

entry   tokio_cpu_attacks_67
    .2byte  131, 327, 0, 0

entry   tokio_cpu_attacks_68
    .2byte  131, 453, 0, 0

entry   tokio_cpu_attacks_69
    .2byte  362, 574, 0, 0

entry   tokio_cpu_attacks_70
    .2byte  362, 575, 0, 0

entry   tokio_cpu_attacks_71
    .2byte  362, 455, 0, 0

entry   tokio_cpu_attacks_72
    .2byte  362, 67, 0, 0

entry   tokio_cpu_attacks_73
    .2byte  591, 106, 0, 0

entry   tokio_cpu_attacks_74
    .2byte  591, 91, 281, 0

entry   tokio_cpu_attacks_75
    .2byte  591, 91, 106, 0

entry   tokio_cpu_attacks_foe_attacks_0
    .2byte  68, 0, 0, 0

entry   tokio_cpu_attacks_foe_attacks_1
    .2byte  67, 0, 0, 0

entry   tokio_cpu_attacks_foe_attacks_2
    .2byte  131, 0, 0, 0

entry   tokio_cpu_attacks_foe_attacks_3
    .2byte  91, 0, 0, 0

entry   tokio_cpu_attacks_foe_attacks_4
    .2byte  93, 0, 0, 0

entry   tokio_cpu_attacks_foe_attacks_5
    .2byte  18, 0, 0, 0

entry   tokio_cpu_attacks_foe_attacks_6
    .2byte  29, 0, 0, 0

entry   tokio_cpu_attacks_foe_attacks_7
    .2byte  279, 0, 0, 0

entry   tokio_cpu_attacks_foe_attacks_8
    .2byte  327, 0, 0, 0

entry   tokio_cpu_attacks_crouching_0
    .2byte  106, 0, 0, 0

entry   tokio_cpu_attacks_crouching_1
    .2byte  91, 0, 0, 0

entry   tokio_cpu_attacks_crouching_2
    .2byte  92, 0, 0, 0

entry   tokio_cpu_attacks_crouching_3
    .2byte  93, 0, 0, 0

entry   tokio_cpu_attacks_crouching_4
    .2byte  246, 0, 0, 0

entry   tokio_cpu_attacks_crouching_5
    .2byte  265, 0, 0, 0

entry   tokio_cpu_attacks_crouching_6
    .2byte  247, 0, 0, 0

entry   tokio_cpu_attacks_crouching_7
    .2byte  281, 0, 0, 0

entry   tokio_cpu_attacks_crouching_8
    .2byte  536, 0, 0, 0

entry   tokio_cpu_attacks_crouching_9
    .2byte  537, 0, 0, 0

entry   tokio_cpu_attacks_crouching_10
    .2byte  541, 0, 0, 0

entry   tokio_cpu_attacks_crouching_11
    .2byte  542, 0, 0, 0

entry   tokio_cpu_attacks_crouching_12
    .2byte  539, 0, 0, 0

entry   tokio_cpu_attacks_crouching_13
    .2byte  540, 0, 0, 0

entry   tokio_cpu_attacks_crouching_14
    .2byte  565, 0, 0, 0

entry   tokio_cpu_attacks_crouching_15
    .2byte  567, 0, 0, 0

entry   tokio_cpu_attacks_crouching_16
    .2byte  566, 0, 0, 0

entry   tokio_cpu_attacks_crouching_17
    .2byte  570, 0, 0, 0

entry   tokio_cpu_attacks_crouching_18
    .2byte  571, 0, 0, 0

entry   tokio_cpu_attacks_crouching_19
    .2byte  569, 0, 0, 0

entry   tokio_cpu_attacks_crouching_20
    .2byte  573, 0, 0, 0

entry   tokio_cpu_attacks_crouching_21
    .2byte  574, 0, 0, 0

entry   tokio_cpu_attacks_crouching_22
    .2byte  575, 0, 0, 0

entry   tokio_cpu_attacks_foe_down_0
    .2byte  281, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_0
    .2byte  91, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_1
    .2byte  106, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_2
    .2byte  18, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_3
    .2byte  281, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_4
    .2byte  268, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_5
    .2byte  258, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_6
    .2byte  262, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_7
    .2byte  261, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_8
    .2byte  536, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_9
    .2byte  537, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_10
    .2byte  541, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_11
    .2byte  542, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_12
    .2byte  539, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_13
    .2byte  540, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_14
    .2byte  565, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_15
    .2byte  567, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_16
    .2byte  566, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_17
    .2byte  570, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_18
    .2byte  571, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_19
    .2byte  569, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_20
    .2byte  573, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_21
    .2byte  574, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_22
    .2byte  575, 0, 0, 0

entry   tokio_cpu_attacks_foe_behind_23
    .2byte  293, 0, 0, 0

entry   tokio_cpu_throws_0
    .2byte  452, 0, 0, 0

entry   tokio_cpu_throws_1
    .2byte  485, 0, 0, 0

entry   tokio_cpu_throws_2
    .2byte  459, 0, 0, 0

entry   tokio_cpu_throws_3
    .2byte  441, 0, 0, 0

entry   tokio_cpu_throws_4
    .2byte  455, 0, 0, 0

entry   tokio_cpu_throws_5
    .2byte  446, 0, 0, 0

entry   tokio_cpu_throws_6
    .2byte  453, 0, 0, 0

entry   tokio_cpu_throws_foe_crouches_0
    .2byte  471, 0, 0, 0

entry   tokio_cpu_back_throws_0
    .2byte  441, 0, 0, 0

entry   tokio_cpu_back_throws_crouches_0
    .2byte  441, 0, 0, 0

entry   sanman_cpu_attacks_0
    .2byte  156, 0, 0, 0

entry   sanman_cpu_attacks_1
    .2byte  147, 0, 0, 0

entry   sanman_cpu_attacks_2
    .2byte  113, 0, 0, 0

entry   sanman_cpu_attacks_3
    .2byte  120, 0, 0, 0

entry   sanman_cpu_attacks_4
    .2byte  68, 0, 0, 0

entry   sanman_cpu_attacks_5
    .2byte  70, 0, 0, 0

entry   sanman_cpu_attacks_6
    .2byte  71, 0, 0, 0

entry   sanman_cpu_attacks_7
    .2byte  85, 0, 0, 0

entry   sanman_cpu_attacks_8
    .2byte  86, 0, 0, 0

entry   sanman_cpu_attacks_9
    .2byte  9, 0, 0, 0

entry   sanman_cpu_attacks_10
    .2byte  14, 0, 0, 0

entry   sanman_cpu_attacks_11
    .2byte  7, 0, 0, 0

entry   sanman_cpu_attacks_12
    .2byte  8, 0, 0, 0

entry   sanman_cpu_attacks_13
    .2byte  2, 0, 0, 0

entry   sanman_cpu_attacks_14
    .2byte  18, 0, 0, 0

entry   sanman_cpu_attacks_15
    .2byte  29, 0, 0, 0

entry   sanman_cpu_attacks_16
    .2byte  130, 0, 0, 0

entry   sanman_cpu_attacks_17
    .2byte  307, 0, 0, 0

entry   sanman_cpu_attacks_18
    .2byte  308, 0, 0, 0

entry   sanman_cpu_attacks_19
    .2byte  279, 0, 0, 0

entry   sanman_cpu_attacks_20
    .2byte  282, 0, 0, 0

entry   sanman_cpu_attacks_21
    .2byte  283, 0, 0, 0

entry   sanman_cpu_attacks_22
    .2byte  452, 0, 0, 0

entry   sanman_cpu_attacks_23
    .2byte  393, 0, 0, 0

entry   sanman_cpu_attacks_24
    .2byte  395, 0, 0, 0

entry   sanman_cpu_attacks_25
    .2byte  396, 0, 0, 0

entry   sanman_cpu_attacks_26
    .2byte  613, 0, 0, 0

entry   sanman_cpu_attacks_27
    .2byte  536, 0, 0, 0

entry   sanman_cpu_attacks_28
    .2byte  632, 0, 0, 0

entry   sanman_cpu_attacks_29
    .2byte  636, 0, 0, 0

entry   sanman_cpu_attacks_30
    .2byte  638, 0, 0, 0

entry   sanman_cpu_attacks_31
    .2byte  639, 0, 0, 0

entry   sanman_cpu_attacks_32
    .2byte  640, 0, 0, 0

entry   sanman_cpu_attacks_33
    .2byte  8, 156, 0, 0

entry   sanman_cpu_attacks_34
    .2byte  8, 471, 0, 0

entry   sanman_cpu_attacks_35
    .2byte  8, 499, 0, 0

entry   sanman_cpu_attacks_36
    .2byte  113, 279, 0, 0

entry   sanman_cpu_attacks_37
    .2byte  536, 216, 0, 0

entry   sanman_cpu_attacks_38
    .2byte  156, 220, 0, 0

entry   sanman_cpu_attacks_foe_attacks_0
    .2byte  70, 0, 0, 0

entry   sanman_cpu_attacks_foe_attacks_1
    .2byte  71, 0, 0, 0

entry   sanman_cpu_attacks_foe_attacks_2
    .2byte  86, 0, 0, 0

entry   sanman_cpu_attacks_foe_attacks_3
    .2byte  91, 0, 0, 0

entry   sanman_cpu_attacks_foe_attacks_4
    .2byte  9, 0, 0, 0

entry   sanman_cpu_attacks_foe_attacks_5
    .2byte  7, 0, 0, 0

entry   sanman_cpu_attacks_foe_attacks_6
    .2byte  18, 0, 0, 0

entry   sanman_cpu_attacks_foe_attacks_7
    .2byte  130, 0, 0, 0

entry   sanman_cpu_attacks_foe_attacks_8
    .2byte  279, 0, 0, 0

entry   sanman_cpu_attacks_foe_attacks_9
    .2byte  281, 0, 0, 0

entry   sanman_cpu_attacks_foe_attacks_10
    .2byte  283, 0, 0, 0

entry   sanman_cpu_attacks_crouching_0
    .2byte  91, 0, 0, 0

entry   sanman_cpu_attacks_crouching_1
    .2byte  281, 0, 0, 0

entry   sanman_cpu_attacks_crouching_2
    .2byte  282, 0, 0, 0

entry   sanman_cpu_attacks_crouching_3
    .2byte  283, 0, 0, 0

entry   sanman_cpu_attacks_crouching_4
    .2byte  536, 0, 0, 0

entry   sanman_cpu_attacks_foe_down_0
    .2byte  281, 0, 0, 0

entry   sanman_cpu_attacks_foe_behind_0
    .2byte  91, 0, 0, 0

entry   sanman_cpu_attacks_foe_behind_1
    .2byte  2, 0, 0, 0

entry   sanman_cpu_attacks_foe_behind_2
    .2byte  281, 0, 0, 0

entry   sanman_cpu_attacks_foe_behind_3
    .2byte  246, 0, 0, 0

entry   sanman_cpu_attacks_foe_behind_4
    .2byte  293, 0, 0, 0

entry   sanman_cpu_throws_0
    .2byte  476, 0, 0, 0

entry   sanman_cpu_throws_1
    .2byte  445, 0, 0, 0

entry   sanman_cpu_throws_2
    .2byte  441, 0, 0, 0

entry   sanman_cpu_throws_3
    .2byte  455, 0, 0, 0

entry   sanman_cpu_throws_4
    .2byte  457, 0, 0, 0

entry   sanman_cpu_throws_5
    .2byte  458, 0, 0, 0

entry   sanman_cpu_throws_6
    .2byte  456, 0, 0, 0

entry   sanman_cpu_throws_7
    .2byte  459, 0, 0, 0

entry   sanman_cpu_throws_8
    .2byte  453, 0, 0, 0

entry   sanman_cpu_throws_9
    .2byte  476, 0, 0, 0

entry   sanman_cpu_throws_10
    .2byte  445, 0, 0, 0

entry   sanman_cpu_throws_11
    .2byte  441, 0, 0, 0

entry   sanman_cpu_throws_12
    .2byte  455, 0, 0, 0

entry   sanman_cpu_throws_13
    .2byte  457, 0, 0, 0

entry   sanman_cpu_throws_14
    .2byte  458, 0, 0, 0

entry   sanman_cpu_throws_15
    .2byte  456, 0, 0, 0

entry   sanman_cpu_throws_16
    .2byte  459, 0, 0, 0

entry   sanman_cpu_throws_17
    .2byte  453, 0, 0, 0

entry   sanman_cpu_throws_18
    .2byte  476, 0, 0, 0

entry   sanman_cpu_throws_19
    .2byte  445, 0, 0, 0

entry   sanman_cpu_throws_20
    .2byte  441, 0, 0, 0

entry   sanman_cpu_throws_21
    .2byte  455, 0, 0, 0

entry   sanman_cpu_throws_22
    .2byte  457, 0, 0, 0

entry   sanman_cpu_throws_23
    .2byte  458, 0, 0, 0

entry   sanman_cpu_throws_24
    .2byte  456, 0, 0, 0

entry   sanman_cpu_throws_25
    .2byte  459, 0, 0, 0

entry   sanman_cpu_throws_26
    .2byte  453, 0, 0, 0

entry   sanman_cpu_throws_27
    .2byte  476, 0, 0, 0

entry   sanman_cpu_throws_28
    .2byte  445, 0, 0, 0

entry   sanman_cpu_throws_29
    .2byte  441, 0, 0, 0

entry   sanman_cpu_throws_30
    .2byte  455, 0, 0, 0

entry   sanman_cpu_throws_31
    .2byte  457, 0, 0, 0

entry   sanman_cpu_throws_32
    .2byte  458, 0, 0, 0

entry   sanman_cpu_throws_33
    .2byte  456, 0, 0, 0

entry   sanman_cpu_throws_34
    .2byte  459, 0, 0, 0

entry   sanman_cpu_throws_35
    .2byte  453, 0, 0, 0

entry   sanman_cpu_throws_36
    .2byte  485, 0, 0, 0

entry   sanman_cpu_throws_37
    .2byte  486, 0, 0, 0

entry   sanman_cpu_throws_38
    .2byte  487, 0, 0, 0

entry   sanman_cpu_throws_39
    .2byte  488, 0, 0, 0

entry   sanman_cpu_throws_40
    .2byte  489, 0, 0, 0

entry   sanman_cpu_throws_41
    .2byte  490, 0, 0, 0

entry   sanman_cpu_throws_42
    .2byte  491, 0, 0, 0

entry   sanman_cpu_throws_43
    .2byte  492, 0, 0, 0

entry   sanman_cpu_throws_44
    .2byte  493, 0, 0, 0

entry   sanman_cpu_throws_45
    .2byte  494, 0, 0, 0

entry   sanman_cpu_throws_46
    .2byte  495, 0, 0, 0

entry   sanman_cpu_throws_47
    .2byte  496, 0, 0, 0

entry   sanman_cpu_throws_48
    .2byte  497, 0, 0, 0

entry   sanman_cpu_throws_49
    .2byte  498, 0, 0, 0

entry   sanman_cpu_throws_50
    .2byte  499, 0, 0, 0

entry   sanman_cpu_throws_51
    .2byte  500, 0, 0, 0

entry   sanman_cpu_throws_52
    .2byte  501, 0, 0, 0

entry   sanman_cpu_throws_53
    .2byte  502, 0, 0, 0

entry   sanman_cpu_throws_54
    .2byte  503, 0, 0, 0

entry   sanman_cpu_throws_55
    .2byte  504, 0, 0, 0

entry   sanman_cpu_throws_56
    .2byte  505, 0, 0, 0

entry   sanman_cpu_throws_57
    .2byte  506, 0, 0, 0

entry   sanman_cpu_throws_58
    .2byte  507, 0, 0, 0

entry   sanman_cpu_throws_59
    .2byte  508, 0, 0, 0

entry   sanman_cpu_throws_60
    .2byte  509, 0, 0, 0

entry   sanman_cpu_throws_61
    .2byte  510, 0, 0, 0

entry   sanman_cpu_throws_62
    .2byte  511, 0, 0, 0

entry   sanman_cpu_throws_63
    .2byte  512, 0, 0, 0

entry   sanman_cpu_throws_64
    .2byte  513, 0, 0, 0

row     sanman_cpu_throws_65, 514, 0, 0, 0
row     sanman_cpu_throws_foe_crouches_0, 471, 0, 0, 0
row     sanman_cpu_back_throws_0, 441, 0, 0, 0
row     sanman_cpu_back_throws_crouches_0, 441, 0, 0, 0
row     jane_cpu_attacks_0, 220, 0, 0, 0
row     jane_cpu_attacks_1, 221, 0, 0, 0
row     jane_cpu_attacks_2, 169, 0, 0, 0
row     jane_cpu_attacks_3, 106, 0, 0, 0
row     jane_cpu_attacks_4, 66, 0, 0, 0
row     jane_cpu_attacks_5, 61, 0, 0, 0
row     jane_cpu_attacks_6, 60, 0, 0, 0
row     jane_cpu_attacks_7, 87, 0, 0, 0
row     jane_cpu_attacks_8, 97, 0, 0, 0
row     jane_cpu_attacks_9, 130, 0, 0, 0
row     jane_cpu_attacks_10, 9, 0, 0, 0
row     jane_cpu_attacks_11, 14, 0, 0, 0
row     jane_cpu_attacks_12, 10, 0, 0, 0
row     jane_cpu_attacks_13, 18, 0, 0, 0
row     jane_cpu_attacks_14, 26, 0, 0, 0
row     jane_cpu_attacks_15, 29, 0, 0, 0
row     jane_cpu_attacks_16, 37, 0, 0, 0
row     jane_cpu_attacks_17, 31, 0, 0, 0
row     jane_cpu_attacks_18, 275, 0, 0, 0
row     jane_cpu_attacks_19, 309, 0, 0, 0
row     jane_cpu_attacks_20, 284, 0, 0, 0
row     jane_cpu_attacks_21, 288, 0, 0, 0
row     jane_cpu_attacks_22, 247, 0, 0, 0
row     jane_cpu_attacks_23, 358, 0, 0, 0
row     jane_cpu_attacks_24, 371, 0, 0, 0
row     jane_cpu_attacks_25, 426, 0, 0, 0
row     jane_cpu_attacks_26, 393, 0, 0, 0
row     jane_cpu_attacks_27, 537, 0, 0, 0
row     jane_cpu_attacks_28, 538, 0, 0, 0
row     jane_cpu_attacks_29, 539, 0, 0, 0
row     jane_cpu_attacks_30, 638, 0, 0, 0
row     jane_cpu_attacks_31, 639, 0, 0, 0
row     jane_cpu_attacks_32, 640, 0, 0, 0
row     jane_cpu_attacks_33, 66, 38, 221, 0
row     jane_cpu_attacks_34, 14, 536, 105, 220
row     jane_cpu_attacks_35, 14, 536, 105, 221
row     jane_cpu_attacks_36, 288, 1, 623, 0
row     jane_cpu_attacks_37, 536, 220, 0, 0
row     jane_cpu_attacks_38, 536, 221, 0, 0
row     jane_cpu_attacks_foe_attacks_0, 66, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_1, 87, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_2, 91, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_3, 97, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_4, 130, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_5, 9, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_6, 18, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_7, 26, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_8, 29, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_9, 37, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_10, 31, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_11, 281, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_12, 284, 0, 0, 0
row     jane_cpu_attacks_foe_attacks_13, 288, 0, 0, 0
row     jane_cpu_attacks_crouching_0, 106, 0, 0, 0
row     jane_cpu_attacks_crouching_1, 358, 0, 0, 0
row     jane_cpu_attacks_crouching_2, 246, 0, 0, 0
row     jane_cpu_attacks_crouching_3, 91, 0, 0, 0
row     jane_cpu_attacks_crouching_4, 97, 0, 0, 0
row     jane_cpu_attacks_crouching_5, 281, 0, 0, 0
row     jane_cpu_attacks_crouching_6, 284, 0, 0, 0
row     jane_cpu_attacks_crouching_7, 288, 0, 0, 0
row     jane_cpu_attacks_crouching_8, 536, 0, 0, 0
row     jane_cpu_attacks_crouching_9, 537, 0, 0, 0
row     jane_cpu_attacks_crouching_10, 538, 0, 0, 0
row     jane_cpu_attacks_crouching_11, 539, 0, 0, 0
row     jane_cpu_attacks_crouching_12, 393, 0, 0, 0
row     jane_cpu_attacks_crouching_13, 371, 0, 0, 0
row     jane_cpu_attacks_foe_down_0, 91, 0, 0, 0
row     jane_cpu_attacks_foe_down_1, 281, 0, 0, 0
row     jane_cpu_attacks_foe_behind_0, 91, 0, 0, 0
row     jane_cpu_attacks_foe_behind_1, 2, 0, 0, 0
row     jane_cpu_attacks_foe_behind_2, 53, 0, 0, 0
row     jane_cpu_attacks_foe_behind_3, 281, 0, 0, 0
row     jane_cpu_attacks_foe_behind_4, 246, 0, 0, 0
row     jane_cpu_attacks_foe_behind_5, 293, 0, 0, 0
row     jane_cpu_throws_0, 459, 0, 0, 0
row     jane_cpu_throws_1, 455, 0, 0, 0
row     jane_cpu_throws_2, 452, 0, 0, 0
row     jane_cpu_throws_3, 441, 0, 0, 0
row     jane_cpu_throws_4, 442, 0, 0, 0
row     jane_cpu_throws_5, 443, 0, 0, 0
row     jane_cpu_throws_6, 622, 0, 0, 0
row     jane_cpu_throws_7, 623, 0, 0, 0
row     jane_cpu_throws_8, 531, 0, 0, 0
row     jane_cpu_throws_foe_crouches_0, 471, 0, 0, 0
row     jane_cpu_back_throws_0, 441, 0, 0, 0
row     jane_cpu_back_throws_1, 624, 0, 0, 0
row     jane_cpu_back_throws_crouches_0, 441, 0, 0, 0
row     honey_cpu_attacks_0, 202, 0, 0, 0
row     honey_cpu_attacks_1, 208, 0, 0, 0
row     honey_cpu_attacks_2, 209, 0, 0, 0
row     honey_cpu_attacks_3, 210, 0, 0, 0
row     honey_cpu_attacks_4, 211, 0, 0, 0
row     honey_cpu_attacks_5, 212, 0, 0, 0
row     honey_cpu_attacks_6, 180, 0, 0, 0
row     honey_cpu_attacks_7, 181, 0, 0, 0
row     honey_cpu_attacks_8, 177, 0, 0, 0
row     honey_cpu_attacks_9, 189, 0, 0, 0
row     honey_cpu_attacks_10, 190, 0, 0, 0
row     honey_cpu_attacks_11, 191, 0, 0, 0
row     honey_cpu_attacks_12, 156, 0, 0, 0
row     honey_cpu_attacks_13, 106, 0, 0, 0
row     honey_cpu_attacks_14, 66, 0, 0, 0
row     honey_cpu_attacks_15, 68, 0, 0, 0
row     honey_cpu_attacks_16, 87, 0, 0, 0
row     honey_cpu_attacks_17, 97, 0, 0, 0
row     honey_cpu_attacks_18, 130, 0, 0, 0
row     honey_cpu_attacks_19, 9, 0, 0, 0
row     honey_cpu_attacks_20, 14, 0, 0, 0
row     honey_cpu_attacks_21, 18, 0, 0, 0
row     honey_cpu_attacks_22, 53, 0, 0, 0
row     honey_cpu_attacks_23, 42, 0, 0, 0
row     honey_cpu_attacks_24, 307, 0, 0, 0
row     honey_cpu_attacks_25, 279, 0, 0, 0
row     honey_cpu_attacks_26, 284, 0, 0, 0
row     honey_cpu_attacks_27, 285, 0, 0, 0
row     honey_cpu_attacks_28, 247, 0, 0, 0
row     honey_cpu_attacks_29, 265, 0, 0, 0
row     honey_cpu_attacks_30, 411, 0, 0, 0
row     honey_cpu_attacks_31, 413, 0, 0, 0
row     honey_cpu_attacks_32, 412, 0, 0, 0
row     honey_cpu_attacks_33, 416, 0, 0, 0
row     honey_cpu_attacks_34, 417, 0, 0, 0
row     honey_cpu_attacks_35, 386, 0, 0, 0
row     honey_cpu_attacks_36, 387, 0, 0, 0
row     honey_cpu_attacks_37, 390, 0, 0, 0
row     honey_cpu_attacks_38, 391, 0, 0, 0
row     honey_cpu_attacks_39, 392, 0, 0, 0
row     honey_cpu_attacks_40, 612, 0, 0, 0
row     honey_cpu_attacks_41, 581, 0, 0, 0
row     honey_cpu_attacks_42, 582, 0, 0, 0
row     honey_cpu_attacks_43, 583, 0, 0, 0
row     honey_cpu_attacks_44, 521, 0, 0, 0
row     honey_cpu_attacks_45, 632, 0, 0, 0
row     honey_cpu_attacks_46, 636, 0, 0, 0
row     honey_cpu_attacks_47, 625, 0, 0, 0
row     honey_cpu_attacks_48, 627, 0, 0, 0
row     honey_cpu_attacks_49, 629, 0, 0, 0
row     honey_cpu_attacks_50, 413, 466, 0, 0
row     honey_cpu_attacks_51, 413, 520, 0, 0
row     honey_cpu_attacks_52, 18, 208, 0, 0
row     honey_cpu_attacks_53, 18, 207, 130, 0
row     honey_cpu_attacks_54, 18, 207, 279, 0
row     honey_cpu_attacks_55, 18, 207, 441, 0
row     honey_cpu_attacks_56, 18, 207, 466, 0
row     honey_cpu_attacks_57, 14, 521, 0, 0
row     honey_cpu_attacks_58, 14, 388, 441, 0
row     honey_cpu_attacks_59, 14, 411, 0, 0
row     honey_cpu_attacks_60, 14, 412, 0, 0
row     honey_cpu_attacks_foe_attacks_0, 106, 0, 0, 0
row     honey_cpu_attacks_foe_attacks_1, 87, 0, 0, 0
row     honey_cpu_attacks_foe_attacks_2, 91, 0, 0, 0
row     honey_cpu_attacks_foe_attacks_3, 97, 0, 0, 0
row     honey_cpu_attacks_foe_attacks_4, 9, 0, 0, 0
row     honey_cpu_attacks_foe_attacks_5, 53, 0, 0, 0
row     honey_cpu_attacks_foe_attacks_6, 42, 0, 0, 0
row     honey_cpu_attacks_foe_attacks_7, 279, 0, 0, 0
row     honey_cpu_attacks_foe_attacks_8, 281, 0, 0, 0
row     honey_cpu_attacks_foe_attacks_9, 284, 0, 0, 0
row     honey_cpu_attacks_foe_attacks_10, 285, 0, 0, 0
row     honey_cpu_attacks_foe_attacks_11, 130, 0, 0, 0
row     honey_cpu_attacks_crouching_0, 106, 0, 0, 0
row     honey_cpu_attacks_crouching_1, 246, 0, 0, 0
row     honey_cpu_attacks_crouching_2, 265, 0, 0, 0
row     honey_cpu_attacks_crouching_3, 271, 0, 0, 0
row     honey_cpu_attacks_crouching_4, 274, 0, 0, 0
row     honey_cpu_attacks_crouching_5, 91, 0, 0, 0
row     honey_cpu_attacks_crouching_6, 97, 0, 0, 0
row     honey_cpu_attacks_crouching_7, 281, 0, 0, 0
row     honey_cpu_attacks_crouching_8, 284, 0, 0, 0
row     honey_cpu_attacks_crouching_9, 286, 0, 0, 0
row     honey_cpu_attacks_crouching_10, 285, 0, 0, 0
row     honey_cpu_attacks_crouching_11, 287, 0, 0, 0
row     honey_cpu_attacks_foe_down_0, 91, 0, 0, 0
row     honey_cpu_attacks_foe_down_1, 92, 0, 0, 0
row     honey_cpu_attacks_foe_down_2, 94, 0, 0, 0
row     honey_cpu_attacks_foe_down_3, 95, 0, 0, 0
row     honey_cpu_attacks_foe_down_4, 96, 0, 0, 0
row     honey_cpu_attacks_foe_down_5, 281, 0, 0, 0
row     honey_cpu_attacks_foe_behind_0, 91, 0, 0, 0
row     honey_cpu_attacks_foe_behind_1, 98, 0, 0, 0
row     honey_cpu_attacks_foe_behind_2, 2, 0, 0, 0
row     honey_cpu_attacks_foe_behind_3, 284, 0, 0, 0
row     honey_cpu_attacks_foe_behind_4, 246, 0, 0, 0
row     honey_cpu_attacks_foe_behind_5, 521, 0, 0, 0
row     honey_cpu_attacks_foe_behind_6, 293, 0, 0, 0
row     honey_cpu_throws_0, 520, 0, 0, 0
row     honey_cpu_throws_1, 441, 0, 0, 0
row     honey_cpu_throws_2, 466, 0, 0, 0
row     honey_cpu_throws_3, 446, 0, 0, 0
row     honey_cpu_throws_4, 448, 0, 0, 0
row     honey_cpu_throws_5, 104, 0, 0, 0
row     honey_cpu_throws_foe_crouches_0, 471, 0, 0, 0
row     honey_cpu_back_throws_0, 441, 0, 0, 0
row     honey_cpu_back_throws_1, 624, 0, 0, 0
row     honey_cpu_back_throws_crouches_0, 441, 0, 0, 0
row     picky_cpu_attacks_0, 150, 0, 0, 0
row     picky_cpu_attacks_1, 245, 0, 0, 0
row     picky_cpu_attacks_2, 205, 0, 0, 0
row     picky_cpu_attacks_3, 206, 0, 0, 0
row     picky_cpu_attacks_4, 194, 0, 0, 0
row     picky_cpu_attacks_5, 195, 0, 0, 0
row     picky_cpu_attacks_6, 106, 0, 0, 0
row     picky_cpu_attacks_7, 108, 0, 0, 0
row     picky_cpu_attacks_8, 87, 0, 0, 0
row     picky_cpu_attacks_9, 97, 0, 0, 0
row     picky_cpu_attacks_10, 18, 0, 0, 0
row     picky_cpu_attacks_11, 31, 0, 0, 0
row     picky_cpu_attacks_12, 32, 0, 0, 0
row     picky_cpu_attacks_13, 37, 0, 0, 0
row     picky_cpu_attacks_14, 39, 0, 0, 0
row     picky_cpu_attacks_15, 29, 0, 0, 0
row     picky_cpu_attacks_16, 30, 0, 0, 0
row     picky_cpu_attacks_17, 9, 0, 0, 0
row     picky_cpu_attacks_18, 11, 0, 0, 0
row     picky_cpu_attacks_19, 19, 0, 0, 0
row     picky_cpu_attacks_20, 20, 0, 0, 0
row     picky_cpu_attacks_21, 21, 0, 0, 0
row     picky_cpu_attacks_22, 358, 0, 0, 0
row     picky_cpu_attacks_23, 275, 0, 0, 0
row     picky_cpu_attacks_24, 307, 0, 0, 0
row     picky_cpu_attacks_25, 327, 0, 0, 0
row     picky_cpu_attacks_26, 279, 0, 0, 0
row     picky_cpu_attacks_27, 362, 0, 0, 0
row     picky_cpu_attacks_28, 289, 0, 0, 0
row     picky_cpu_attacks_29, 291, 0, 0, 0
row     picky_cpu_attacks_30, 292, 0, 0, 0
row     picky_cpu_attacks_31, 246, 0, 0, 0
row     picky_cpu_attacks_32, 265, 0, 0, 0
row     picky_cpu_attacks_33, 372, 0, 0, 0
row     picky_cpu_attacks_34, 376, 0, 0, 0
row     picky_cpu_attacks_35, 378, 0, 0, 0
row     picky_cpu_attacks_36, 379, 0, 0, 0
row     picky_cpu_attacks_37, 373, 0, 0, 0
row     picky_cpu_attacks_38, 374, 0, 0, 0
row     picky_cpu_attacks_39, 375, 0, 0, 0
row     picky_cpu_attacks_40, 622, 0, 0, 0
row     picky_cpu_attacks_41, 612, 0, 0, 0
row     picky_cpu_attacks_42, 615, 0, 0, 0
row     picky_cpu_attacks_43, 616, 0, 0, 0
row     picky_cpu_attacks_44, 621, 0, 0, 0
row     picky_cpu_attacks_45, 604, 0, 0, 0
row     picky_cpu_attacks_46, 610, 0, 0, 0
row     picky_cpu_attacks_47, 611, 0, 0, 0
row     picky_cpu_attacks_48, 536, 0, 0, 0
row     picky_cpu_attacks_49, 547, 0, 0, 0
row     picky_cpu_attacks_50, 625, 0, 0, 0
row     picky_cpu_attacks_51, 627, 0, 0, 0
row     picky_cpu_attacks_52, 629, 0, 0, 0
row     picky_cpu_attacks_53, 246, 547, 611, 0
row     picky_cpu_attacks_54, 246, 611, 0, 0
row     picky_cpu_attacks_55, 246, 659, 459, 0
row     picky_cpu_attacks_56, 246, 246, 0, 0
row     picky_cpu_attacks_57, 37, 622, 0, 0
row     picky_cpu_attacks_58, 37, 327, 0, 0
row     picky_cpu_attacks_59, 37, 279, 0, 0
row     picky_cpu_attacks_60, 37, 246, 659, 455
row     picky_cpu_attacks_61, 362, 611, 0, 0
row     picky_cpu_attacks_62, 292, 615, 611, 0
row     picky_cpu_attacks_foe_attacks_0, 150, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_1, 106, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_2, 87, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_3, 91, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_4, 97, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_5, 18, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_6, 33, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_7, 37, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_8, 19, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_9, 21, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_10, 327, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_11, 279, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_12, 281, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_13, 372, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_14, 376, 0, 0, 0
row     picky_cpu_attacks_foe_attacks_15, 378, 0, 0, 0
row     picky_cpu_attacks_crouching_0, 91, 0, 0, 0
row     picky_cpu_attacks_crouching_1, 97, 0, 0, 0
row     picky_cpu_attacks_crouching_2, 281, 0, 0, 0
row     picky_cpu_attacks_crouching_3, 621, 0, 0, 0
row     picky_cpu_attacks_crouching_4, 604, 0, 0, 0
row     picky_cpu_attacks_crouching_5, 610, 0, 0, 0
row     picky_cpu_attacks_crouching_6, 611, 0, 0, 0
row     picky_cpu_attacks_crouching_7, 536, 0, 0, 0
row     picky_cpu_attacks_crouching_8, 547, 0, 0, 0
row     picky_cpu_attacks_foe_down_0, 91, 0, 0, 0
row     picky_cpu_attacks_foe_down_1, 281, 0, 0, 0
row     picky_cpu_attacks_foe_down_2, 298, 0, 0, 0
row     picky_cpu_attacks_foe_down_3, 299, 0, 0, 0
row     picky_cpu_attacks_foe_behind_0, 91, 0, 0, 0
row     picky_cpu_attacks_foe_behind_1, 98, 0, 0, 0
row     picky_cpu_attacks_foe_behind_2, 2, 0, 0, 0
row     picky_cpu_attacks_foe_behind_3, 281, 0, 0, 0
row     picky_cpu_attacks_foe_behind_4, 246, 0, 0, 0
row     picky_cpu_attacks_foe_behind_5, 293, 0, 0, 0
row     picky_cpu_throws_0, 459, 0, 0, 0
row     picky_cpu_throws_1, 441, 0, 0, 0
row     picky_cpu_throws_2, 455, 0, 0, 0
row     picky_cpu_throws_3, 448, 0, 0, 0
row     picky_cpu_throws_4, 449, 0, 0, 0
row     picky_cpu_throws_foe_crouches_0, 471, 0, 0, 0
row     picky_cpu_back_throws_0, 441, 0, 0, 0
row     picky_cpu_back_throws_crouches_0, 441, 0, 0, 0
row     mahler_cpu_attacks_0, 9, 0, 0, 0
row     mahler_cpu_attacks_1, 10, 0, 0, 0
row     mahler_cpu_attacks_2, 2, 0, 0, 0
row     mahler_cpu_attacks_3, 19, 0, 0, 0
row     mahler_cpu_attacks_4, 18, 0, 0, 0
row     mahler_cpu_attacks_5, 29, 0, 0, 0
row     mahler_cpu_attacks_6, 249, 0, 0, 0
row     mahler_cpu_attacks_7, 256, 0, 0, 0
row     mahler_cpu_attacks_8, 251, 0, 0, 0
row     mahler_cpu_attacks_9, 265, 0, 0, 0
row     mahler_cpu_attacks_10, 220, 0, 0, 0
row     mahler_cpu_attacks_11, 106, 0, 0, 0
row     mahler_cpu_attacks_12, 66, 0, 0, 0
row     mahler_cpu_attacks_13, 87, 0, 0, 0
row     mahler_cpu_attacks_14, 314, 0, 0, 0
row     mahler_cpu_attacks_15, 421, 0, 0, 0
row     mahler_cpu_attacks_16, 422, 0, 0, 0
row     mahler_cpu_attacks_17, 372, 0, 0, 0
row     mahler_cpu_attacks_18, 600, 0, 0, 0
row     mahler_cpu_attacks_19, 612, 0, 0, 0
row     mahler_cpu_attacks_20, 585, 0, 0, 0
row     mahler_cpu_attacks_21, 586, 0, 0, 0
row     mahler_cpu_attacks_22, 587, 0, 0, 0
row     mahler_cpu_attacks_23, 588, 0, 0, 0
row     mahler_cpu_attacks_24, 591, 0, 0, 0
row     mahler_cpu_attacks_25, 521, 0, 0, 0
row     mahler_cpu_attacks_26, 647, 0, 0, 0
row     mahler_cpu_attacks_27, 625, 0, 0, 0
row     mahler_cpu_attacks_28, 627, 0, 0, 0
row     mahler_cpu_attacks_29, 629, 0, 0, 0
row     mahler_cpu_attacks_30, 91, 0, 0, 0
row     mahler_cpu_attacks_31, 327, 0, 0, 0
row     mahler_cpu_attacks_32, 284, 0, 0, 0
row     mahler_cpu_attacks_33, 10, 604, 521, 29
row     mahler_cpu_attacks_34, 10, 372, 604, 600
row     mahler_cpu_attacks_35, 604, 600, 0, 0
row     mahler_cpu_attacks_36, 604, 600, 521, 647
row     mahler_cpu_attacks_37, 604, 521, 600, 220
row     mahler_cpu_attacks_38, 18, 588, 0, 0
row     mahler_cpu_attacks_39, 18, 87, 0, 0
row     mahler_cpu_attacks_40, 18, 327, 0, 0
row     mahler_cpu_attacks_41, 9, 473, 521, 0
row     mahler_cpu_attacks_42, 9, 659, 485, 0
row     mahler_cpu_attacks_foe_attacks_0, 1, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_1, 9, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_2, 10, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_3, 2, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_4, 19, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_5, 18, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_6, 29, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_7, 31, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_8, 33, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_9, 34, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_10, 35, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_11, 36, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_12, 106, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_13, 87, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_14, 372, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_15, 327, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_16, 91, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_17, 281, 0, 0, 0
row     mahler_cpu_attacks_foe_attacks_18, 284, 0, 0, 0
row     mahler_cpu_attacks_crouching_0, 91, 0, 0, 0
row     mahler_cpu_attacks_crouching_1, 393, 0, 0, 0
row     mahler_cpu_attacks_crouching_2, 327, 0, 0, 0
row     mahler_cpu_attacks_crouching_3, 281, 0, 0, 0
row     mahler_cpu_attacks_crouching_4, 536, 0, 0, 0
row     mahler_cpu_attacks_crouching_5, 539, 0, 0, 0
row     mahler_cpu_attacks_crouching_6, 537, 0, 0, 0
row     mahler_cpu_attacks_foe_down_0, 281, 500, 0, 0
row     mahler_cpu_attacks_foe_behind_0, 91, 0, 0, 0
row     mahler_cpu_attacks_foe_behind_1, 2, 0, 0, 0
row     mahler_cpu_attacks_foe_behind_2, 281, 0, 0, 0
row     mahler_cpu_attacks_foe_behind_3, 246, 0, 0, 0
row     mahler_cpu_attacks_foe_behind_4, 265, 0, 0, 0
row     mahler_cpu_attacks_foe_behind_5, 293, 0, 0, 0
row     mahler_cpu_throws_0, 448, 0, 0, 0
row     mahler_cpu_throws_1, 441, 0, 0, 0
row     mahler_cpu_throws_2, 469, 0, 0, 0
row     mahler_cpu_throws_3, 473, 0, 0, 0
row     mahler_cpu_throws_4, 473, 521, 0, 0
row     mahler_cpu_throws_5, 485, 0, 0, 0
row     mahler_cpu_throws_6, 459, 0, 0, 0
row     mahler_cpu_throws_7, 519, 0, 0, 0
row     mahler_cpu_throws_8, 448, 0, 0, 0
row     mahler_cpu_throws_9, 453, 0, 0, 0
row     mahler_cpu_throws_10, 445, 0, 0, 0
row     mahler_cpu_throws_11, 446, 0, 0, 0
row     mahler_cpu_throws_foe_crouches_0, 471, 0, 0, 0
row     mahler_cpu_back_throws_0, 441, 0, 0, 0
row     mahler_cpu_back_throws_1, 624, 0, 0, 0
row     mahler_cpu_back_throws_crouches_0, 441, 0, 0, 0
row     bm_cpu_attacks_0, 10, 0, 0, 0
row     bm_cpu_attacks_1, 19, 0, 0, 0
row     bm_cpu_attacks_2, 18, 0, 0, 0
row     bm_cpu_attacks_3, 29, 0, 0, 0
row     bm_cpu_attacks_4, 33, 0, 0, 0
row     bm_cpu_attacks_5, 36, 0, 0, 0
row     bm_cpu_attacks_6, 220, 0, 0, 0
row     bm_cpu_attacks_7, 69, 0, 0, 0
row     bm_cpu_attacks_8, 70, 0, 0, 0
row     bm_cpu_attacks_9, 77, 0, 0, 0
row     bm_cpu_attacks_10, 314, 0, 0, 0
row     bm_cpu_attacks_11, 319, 0, 0, 0
row     bm_cpu_attacks_12, 279, 0, 0, 0
row     bm_cpu_attacks_13, 365, 0, 0, 0
row     bm_cpu_attacks_14, 366, 0, 0, 0
row     bm_cpu_attacks_15, 327, 0, 0, 0
row     bm_cpu_attacks_16, 605, 0, 0, 0
row     bm_cpu_attacks_17, 606, 0, 0, 0
row     bm_cpu_attacks_18, 607, 0, 0, 0
row     bm_cpu_attacks_19, 608, 0, 0, 0
row     bm_cpu_attacks_20, 609, 0, 0, 0
row     bm_cpu_attacks_21, 0, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_0, 1, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_1, 9, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_2, 10, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_3, 2, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_4, 19, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_5, 18, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_6, 29, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_7, 31, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_8, 33, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_9, 34, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_10, 35, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_11, 36, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_12, 106, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_13, 87, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_14, 372, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_15, 327, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_16, 91, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_17, 281, 0, 0, 0
row     bm_cpu_attacks_foe_attacks_18, 284, 0, 0, 0
row     bm_cpu_attacks_crouching_0, 91, 0, 0, 0
row     bm_cpu_attacks_crouching_1, 393, 0, 0, 0
row     bm_cpu_attacks_crouching_2, 327, 0, 0, 0
row     bm_cpu_attacks_crouching_3, 281, 0, 0, 0
row     bm_cpu_attacks_crouching_4, 536, 0, 0, 0
row     bm_cpu_attacks_crouching_5, 539, 0, 0, 0
row     bm_cpu_attacks_crouching_6, 537, 0, 0, 0
row     bm_cpu_attacks_crouching_7, 605, 0, 0, 0
row     bm_cpu_attacks_crouching_8, 606, 0, 0, 0
row     bm_cpu_attacks_crouching_9, 607, 0, 0, 0
row     bm_cpu_attacks_crouching_10, 608, 0, 0, 0
row     bm_cpu_attacks_crouching_11, 609, 0, 0, 0
row     bm_cpu_attacks_foe_down_0, 281, 0, 0, 0
row     bm_cpu_attacks_foe_behind_0, 91, 0, 0, 0
row     bm_cpu_attacks_foe_behind_1, 2, 0, 0, 0
row     bm_cpu_attacks_foe_behind_2, 55, 0, 0, 0
row     bm_cpu_attacks_foe_behind_3, 43, 0, 0, 0
row     bm_cpu_attacks_foe_behind_4, 281, 0, 0, 0
row     bm_cpu_attacks_foe_behind_5, 246, 0, 0, 0
row     bm_cpu_attacks_foe_behind_6, 293, 0, 0, 0
row     bm_cpu_throws_0, 520, 0, 0, 0
row     bm_cpu_throws_1, 441, 0, 0, 0
row     bm_cpu_throws_2, 650, 0, 0, 0
row     bm_cpu_throws_3, 448, 0, 0, 0
row     bm_cpu_throws_foe_crouches_0, 471, 0, 0, 0
row     bm_cpu_back_throws_0, 441, 0, 0, 0
row     bm_cpu_back_throws_crouches_0, 441, 0, 0, 0
row     charlie_cpu_attacks_0, 1, 0, 0, 0
row     charlie_cpu_attacks_1, 2, 0, 0, 0
row     charlie_cpu_attacks_2, 18, 0, 0, 0
row     charlie_cpu_attacks_3, 42, 0, 0, 0
row     charlie_cpu_attacks_4, 3, 0, 0, 0
row     charlie_cpu_attacks_5, 4, 0, 0, 0
row     charlie_cpu_attacks_6, 5, 0, 0, 0
row     charlie_cpu_attacks_7, 408, 0, 0, 0
row     charlie_cpu_attacks_8, 411, 0, 0, 0
row     charlie_cpu_attacks_9, 414, 0, 0, 0
row     charlie_cpu_attacks_10, 415, 0, 0, 0
row     charlie_cpu_attacks_11, 420, 0, 0, 0
row     charlie_cpu_attacks_12, 106, 0, 0, 0
row     charlie_cpu_attacks_13, 107, 0, 0, 0
row     charlie_cpu_attacks_14, 59, 0, 0, 0
row     charlie_cpu_attacks_15, 66, 0, 0, 0
row     charlie_cpu_attacks_16, 72, 0, 0, 0
row     charlie_cpu_attacks_17, 73, 0, 0, 0
row     charlie_cpu_attacks_18, 87, 0, 0, 0
row     charlie_cpu_attacks_19, 275, 0, 0, 0
row     charlie_cpu_attacks_20, 307, 0, 0, 0
row     charlie_cpu_attacks_21, 314, 0, 0, 0
row     charlie_cpu_attacks_22, 320, 0, 0, 0
row     charlie_cpu_attacks_23, 321, 0, 0, 0
row     charlie_cpu_attacks_24, 279, 0, 0, 0
row     charlie_cpu_attacks_25, 638, 0, 0, 0
row     charlie_cpu_attacks_26, 639, 0, 0, 0
row     charlie_cpu_attacks_27, 640, 0, 0, 0
row     charlie_cpu_attacks_28, 371, 0, 0, 0
row     charlie_cpu_attacks_29, 381, 0, 0, 0
row     charlie_cpu_attacks_30, 438, 0, 0, 0
row     charlie_cpu_attacks_31, 521, 0, 0, 0
row     charlie_cpu_attacks_32, 591, 0, 0, 0
row     charlie_cpu_attacks_33, 604, 0, 0, 0
row     charlie_cpu_attacks_34, 91, 0, 0, 0
row     charlie_cpu_attacks_35, 327, 0, 0, 0
row     charlie_cpu_attacks_36, 281, 0, 0, 0
row     charlie_cpu_attacks_37, 284, 0, 0, 0
row     charlie_cpu_attacks_38, 666, 0, 0, 0
row     charlie_cpu_attacks_foe_attacks_0, 2, 0, 0, 0
row     charlie_cpu_attacks_foe_attacks_1, 87, 0, 0, 0
row     charlie_cpu_attacks_foe_attacks_2, 327, 0, 0, 0
row     charlie_cpu_attacks_crouching_0, 91, 0, 0, 0
row     charlie_cpu_attacks_crouching_1, 281, 0, 0, 0
row     charlie_cpu_attacks_foe_down_0, 281, 0, 0, 0
row     charlie_cpu_attacks_foe_down_1, 284, 0, 0, 0
row     charlie_cpu_attacks_foe_down_2, 285, 0, 0, 0
row     charlie_cpu_attacks_foe_behind_0, 91, 0, 0, 0
row     charlie_cpu_attacks_foe_behind_1, 2, 0, 0, 0
row     charlie_cpu_attacks_foe_behind_2, 29, 0, 0, 0
row     charlie_cpu_attacks_foe_behind_3, 31, 0, 0, 0
row     charlie_cpu_attacks_foe_behind_4, 281, 0, 0, 0
row     charlie_cpu_attacks_foe_behind_5, 246, 0, 0, 0
row     charlie_cpu_attacks_foe_behind_6, 265, 0, 0, 0
row     charlie_cpu_attacks_foe_behind_7, 293, 0, 0, 0
row     charlie_cpu_throws_0, 448, 0, 0, 0
row     charlie_cpu_throws_1, 453, 0, 0, 0
row     charlie_cpu_throws_2, 473, 0, 0, 0
row     charlie_cpu_throws_3, 455, 0, 0, 0
row     charlie_cpu_throws_4, 459, 0, 0, 0
row     charlie_cpu_throws_5, 441, 0, 0, 0
row     charlie_cpu_throws_6, 485, 0, 0, 0
row     charlie_cpu_throws_foe_crouches_0, 471, 0, 0, 0
row     charlie_cpu_back_throws_0, 441, 0, 0, 0
row     charlie_cpu_back_throws_crouches_0, 441, 0, 0, 0
row     charlie_cpu_attacks_stance_0, 246, 0, 0, 0
row     charlie_cpu_attacks_stance_1, 59, 0, 0, 0
row     charlie_cpu_attacks_stance_2, 1, 0, 0, 0
row     charlie_cpu_attacks_stance_3, 624, 0, 0, 0
row     charlie_cpu_attacks_stance_4, 626, 0, 0, 0
row     charlie_cpu_attacks_stance_5, 625, 0, 0, 0
row     charlie_cpu_attacks_stance_6, 628, 0, 0, 0
row     charlie_cpu_attacks_stance_7, 627, 0, 0, 0
row     charlie_cpu_attacks_stance_8, 664, 0, 0, 0
row     charlie_cpu_stance_foe_behind_0, 661, 0, 0, 0
row     charlie_cpu_stance_foe_behind_1, 658, 0, 0, 0
row     emi_cpu_attacks_0, 18, 0, 0, 0
row     emi_cpu_attacks_1, 42, 0, 0, 0
row     emi_cpu_attacks_2, 53, 0, 0, 0
row     emi_cpu_attacks_3, 9, 0, 0, 0
row     emi_cpu_attacks_4, 15, 0, 0, 0
row     emi_cpu_attacks_5, 278, 0, 0, 0
row     emi_cpu_attacks_6, 169, 0, 0, 0
row     emi_cpu_attacks_7, 126, 0, 0, 0
row     emi_cpu_attacks_8, 127, 0, 0, 0
row     emi_cpu_attacks_9, 128, 0, 0, 0
row     emi_cpu_attacks_10, 66, 0, 0, 0
row     emi_cpu_attacks_11, 76, 0, 0, 0
row     emi_cpu_attacks_12, 100, 0, 0, 0
row     emi_cpu_attacks_13, 87, 0, 0, 0
row     emi_cpu_attacks_14, 279, 0, 0, 0
row     emi_cpu_attacks_15, 307, 0, 0, 0
row     emi_cpu_attacks_16, 327, 0, 0, 0
row     emi_cpu_attacks_17, 284, 0, 0, 0
row     emi_cpu_attacks_18, 285, 0, 0, 0
row     emi_cpu_attacks_19, 618, 0, 0, 0
row     emi_cpu_attacks_20, 624, 0, 0, 0
row     emi_cpu_attacks_21, 629, 0, 0, 0
row     emi_cpu_attacks_22, 638, 0, 0, 0
row     emi_cpu_attacks_23, 639, 0, 0, 0
row     emi_cpu_attacks_24, 640, 0, 0, 0
row     emi_cpu_attacks_25, 91, 0, 0, 0
row     emi_cpu_attacks_26, 385, 0, 0, 0
row     emi_cpu_attacks_27, 536, 0, 0, 0
row     emi_cpu_attacks_28, 666, 0, 0, 0
row     emi_cpu_attacks_foe_attacks_0, 1, 0, 0, 0
row     emi_cpu_attacks_foe_attacks_1, 2, 0, 0, 0
row     emi_cpu_attacks_foe_attacks_2, 18, 0, 0, 0
row     emi_cpu_attacks_foe_attacks_3, 42, 0, 0, 0
row     emi_cpu_attacks_foe_attacks_4, 53, 0, 0, 0
row     emi_cpu_attacks_foe_attacks_5, 9, 0, 0, 0
row     emi_cpu_attacks_foe_attacks_6, 15, 0, 0, 0
row     emi_cpu_attacks_foe_attacks_7, 87, 0, 0, 0
row     emi_cpu_attacks_foe_attacks_8, 279, 0, 0, 0
row     emi_cpu_attacks_foe_attacks_9, 91, 0, 0, 0
row     emi_cpu_attacks_foe_attacks_10, 327, 0, 0, 0
row     emi_cpu_attacks_crouching_0, 91, 0, 0, 0
row     emi_cpu_attacks_crouching_1, 246, 0, 0, 0
row     emi_cpu_attacks_crouching_2, 265, 0, 0, 0
row     emi_cpu_attacks_foe_down_0, 91, 0, 0, 0
row     emi_cpu_attacks_foe_down_1, 281, 0, 0, 0
row     emi_cpu_attacks_foe_behind_0, 91, 0, 0, 0
row     emi_cpu_attacks_foe_behind_1, 2, 0, 0, 0
row     emi_cpu_attacks_foe_behind_2, 281, 0, 0, 0
row     emi_cpu_attacks_foe_behind_3, 275, 0, 0, 0
row     emi_cpu_attacks_foe_behind_4, 246, 0, 0, 0
row     emi_cpu_attacks_foe_behind_5, 293, 0, 0, 0
row     emi_cpu_throws_0, 516, 0, 0, 0
row     emi_cpu_throws_1, 485, 0, 0, 0
row     emi_cpu_throws_2, 486, 0, 0, 0
row     emi_cpu_throws_3, 500, 0, 0, 0
row     emi_cpu_throws_4, 453, 0, 0, 0
row     emi_cpu_throws_5, 446, 0, 0, 0
row     emi_cpu_throws_6, 441, 0, 0, 0
row     emi_cpu_throws_foe_crouches_0, 471, 0, 0, 0
row     emi_cpu_back_throws_0, 441, 0, 0, 0
row     emi_cpu_back_throws_crouches_0, 441, 0, 0, 0
row     emi_cpu_attacks_stance_0, 1, 0, 0, 0
row     emi_cpu_attacks_stance_1, 2, 0, 0, 0
row     emi_cpu_attacks_stance_2, 536, 0, 0, 0
row     emi_cpu_attacks_stance_3, 521, 0, 0, 0
row     emi_cpu_attacks_stance_4, 624, 0, 0, 0
row     emi_cpu_attacks_stance_5, 629, 0, 0, 0
row     emi_cpu_attacks_stance_6, 279, 0, 0, 0
row     emi_cpu_attacks_stance_7, 246, 0, 0, 0
row     emi_cpu_attacks_stance_8, 264, 0, 0, 0
row     emi_cpu_attacks_stance_9, 673, 0, 0, 0
row     emi_cpu_stance_foe_behind_0, 91, 0, 0, 0
row     emi_cpu_stance_foe_behind_1, 1, 0, 0, 0
row     emi_cpu_stance_foe_behind_2, 17, 0, 0, 0
row     emi_cpu_stance_foe_behind_3, 56, 0, 0, 0
row     emi_cpu_stance_foe_behind_4, 246, 0, 0, 0
row     emi_cpu_stance_foe_behind_5, 265, 0, 0, 0
row     kuhn12_cpu_attacks_0, 184, 0, 0, 0
row     kuhn12_cpu_attacks_1, 184, 0, 0, 0
row     kuhn12_cpu_attacks_2, 184, 0, 0, 0
row     kuhn12_cpu_attacks_3, 188, 0, 0, 0
row     kuhn12_cpu_attacks_4, 188, 0, 0, 0
row     kuhn12_cpu_attacks_5, 188, 0, 0, 0
row     kuhn12_cpu_attacks_6, 186, 0, 0, 0
row     kuhn12_cpu_attacks_7, 186, 0, 0, 0
row     kuhn12_cpu_attacks_8, 186, 0, 0, 0
row     kuhn12_cpu_attacks_9, 153, 0, 0, 0
row     kuhn12_cpu_attacks_10, 156, 0, 0, 0
row     kuhn12_cpu_attacks_11, 156, 0, 0, 0
row     kuhn12_cpu_attacks_12, 114, 0, 0, 0
row     kuhn12_cpu_attacks_13, 114, 0, 0, 0
row     kuhn12_cpu_attacks_14, 106, 116, 0, 0
row     kuhn12_cpu_attacks_15, 106, 116, 0, 0
row     kuhn12_cpu_attacks_16, 106, 118, 0, 0
row     kuhn12_cpu_attacks_17, 106, 118, 0, 0
row     kuhn12_cpu_attacks_18, 106, 117, 0, 0
row     kuhn12_cpu_attacks_19, 106, 117, 0, 0
row     kuhn12_cpu_attacks_20, 146, 0, 0, 0
row     kuhn12_cpu_attacks_21, 200, 0, 0, 0
row     kuhn12_cpu_attacks_22, 78, 0, 0, 0
row     kuhn12_cpu_attacks_23, 78, 0, 0, 0
row     kuhn12_cpu_attacks_24, 131, 0, 0, 0
row     kuhn12_cpu_attacks_25, 87, 0, 0, 0
row     kuhn12_cpu_attacks_26, 87, 0, 0, 0
row     kuhn12_cpu_attacks_27, 42, 0, 0, 0
row     kuhn12_cpu_attacks_28, 42, 0, 0, 0
row     kuhn12_cpu_attacks_29, 42, 0, 0, 0
row     kuhn12_cpu_attacks_30, 51, 0, 0, 0
row     kuhn12_cpu_attacks_31, 51, 0, 0, 0
row     kuhn12_cpu_attacks_32, 51, 0, 0, 0
row     kuhn12_cpu_attacks_33, 49, 0, 0, 0
row     kuhn12_cpu_attacks_34, 49, 0, 0, 0
row     kuhn12_cpu_attacks_35, 49, 0, 0, 0
row     kuhn12_cpu_attacks_36, 335, 0, 0, 0
row     kuhn12_cpu_attacks_37, 284, 0, 0, 0
row     kuhn12_cpu_attacks_38, 290, 524, 0, 0
row     kuhn12_cpu_attacks_39, 290, 524, 0, 0
row     kuhn12_cpu_attacks_40, 427, 0, 0, 0
row     kuhn12_cpu_attacks_41, 428, 0, 0, 0
row     kuhn12_cpu_attacks_42, 408, 0, 0, 0
row     kuhn12_cpu_attacks_43, 433, 0, 0, 0
row     kuhn12_cpu_attacks_44, 434, 0, 0, 0
row     kuhn12_cpu_attacks_45, 423, 0, 0, 0
row     kuhn12_cpu_attacks_46, 402, 0, 0, 0
row     kuhn12_cpu_attacks_47, 393, 106, 118, 0
row     kuhn12_cpu_attacks_48, 393, 106, 117, 0
row     kuhn12_cpu_attacks_49, 398, 114, 0, 0
row     kuhn12_cpu_attacks_50, 398, 106, 117, 0
row     kuhn12_cpu_attacks_51, 399, 106, 118, 0
row     kuhn12_cpu_attacks_52, 399, 106, 117, 0
row     kuhn12_cpu_attacks_53, 401, 114, 0, 0
row     kuhn12_cpu_attacks_54, 401, 106, 116, 0
row     kuhn12_cpu_attacks_55, 401, 106, 117, 0
row     kuhn12_cpu_attacks_56, 372, 246, 0, 0
row     kuhn12_cpu_attacks_57, 372, 325, 0, 0
row     kuhn12_cpu_attacks_58, 372, 335, 0, 0
row     kuhn12_cpu_attacks_59, 372, 188, 0, 0
row     kuhn12_cpu_attacks_60, 372, 186, 0, 0
row     kuhn12_cpu_attacks_61, 372, 372, 246, 0
row     kuhn12_cpu_attacks_62, 372, 372, 335, 0
row     kuhn12_cpu_attacks_63, 372, 372, 188, 0
row     kuhn12_cpu_attacks_64, 372, 372, 186, 0
row     kuhn12_cpu_attacks_65, 524, 0, 0, 0
row     kuhn12_cpu_attacks_66, 524, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_0, 184, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_1, 184, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_2, 188, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_3, 188, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_4, 186, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_5, 186, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_6, 156, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_7, 106, 116, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_8, 106, 118, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_9, 106, 117, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_10, 78, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_11, 87, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_12, 87, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_13, 42, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_14, 51, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_15, 49, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_16, 18, 524, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_17, 284, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_18, 290, 524, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_19, 372, 0, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_20, 372, 335, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_21, 372, 188, 0, 0
row     kuhn12_cpu_attacks_foe_attacks_22, 524, 0, 0, 0
row     kuhn12_cpu_attacks_crouching_0, 116, 0, 0, 0
row     kuhn12_cpu_attacks_crouching_1, 118, 0, 0, 0
row     kuhn12_cpu_attacks_crouching_2, 91, 0, 0, 0
row     kuhn12_cpu_attacks_crouching_3, 281, 0, 0, 0
row     kuhn12_cpu_attacks_crouching_4, 156, 0, 0, 0
row     kuhn12_cpu_attacks_crouching_5, 131, 0, 0, 0
row     kuhn12_cpu_attacks_crouching_6, 427, 0, 0, 0
row     kuhn12_cpu_attacks_foe_behind_0, 91, 0, 0, 0
row     kuhn12_cpu_attacks_foe_behind_1, 2, 0, 0, 0
row     kuhn12_cpu_attacks_foe_behind_2, 281, 0, 0, 0
row     kuhn12_cpu_attacks_foe_behind_3, 246, 0, 0, 0
row     kuhn12_cpu_attacks_foe_behind_4, 293, 0, 0, 0
row     kuhn12_cpu_attacks_foe_down_0, 91, 0, 0, 0
row     kuhn12_cpu_attacks_foe_down_1, 281, 0, 0, 0
row     kuhn12_cpu_throws_0, 519, 0, 0, 0
row     kuhn12_cpu_throws_1, 445, 0, 0, 0
row     kuhn12_cpu_throws_2, 446, 0, 0, 0
row     kuhn12_cpu_throws_3, 441, 0, 0, 0
row     kuhn12_cpu_throws_foe_crouches_0, 471, 0, 0, 0
row     kuhn12_cpu_back_throws_0, 441, 0, 0, 0

entry   kuhn12_cpu_back_throws_crouches_0
    .2byte  441, 0, 0, 0
