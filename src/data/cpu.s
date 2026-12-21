/* RODATA 0x82F88 */
# The computer player
#
# The computer plays with buttons like everyone else: it picks one of 684 sequences and presses
# what that says. Which one depends on the fighter, the distance and what the opponent does;
# cpu_pick_sequence takes one of a list at random. An entry of such a list is up to four
# sequences, played one after the other. Sequences and entries are in cpu_lists.s.

    .include "asm.inc"

    .section .rodata

# The strength of the computer player in 32 levels: three limits and eight chances.
# cpu_levels_by_match gives the level by difficulty and by the number of the match.
# Used by cpu_init, cpu_set_level.
entry   cpu_levels
    .2byte  64, 80, 24, 0; .byte   64, 0, 0, 0, 0, 0, 48, 16
    .2byte  60, 72, 23, 0; .byte   72, 0, 0, 0, 0, 0, 48, 16
    .2byte  58, 64, 22, 0; .byte   72, 0, 0, 0, 0, 0, 48, 16
    .2byte  52, 58, 21, 0; .byte   80, 20, 16, 8, 0, 0, 64, 32
    .2byte  46, 52, 20, 0; .byte   88, 20, 16, 16, 0, 0, 64, 32
    .2byte  40, 48, 19, 0; .byte   96, 20, 16, 8, 0, 0, 64, 32
    .2byte  36, 44, 18, 0; .byte   96, 24, 16, 8, 0, 0, 64, 32
    .2byte  34, 40, 17, 0; .byte   96, 24, 24, 32, 0, 0, 64, 32
    .2byte  32, 36, 16, 0; .byte   104, 32, 24, 16, 0, 0, 80, 48
    .2byte  28, 32, 15, 0; .byte   112, 48, 32, 8, 16, 16, 64, 48
    .2byte  24, 28, 14, 0; .byte   112, 16, 40, 8, 16, 16, 64, 32
    .2byte  20, 26, 13, 0; .byte   112, 48, 48, 32, 24, 32, 96, 64
    .2byte  19, 24, 12, 0; .byte   128, 48, 40, 32, 24, 32, 96, 64
    .2byte  18, 22, 11, 0; .byte   112, 64, 56, 32, 24, 32, 96, 64
    .2byte  17, 20, 10, 0; .byte   112, 48, 64, 32, 24, 32, 96, 64
    .2byte  16, 19, 9, 0; .byte   128, 32, 48, 32, 32, 48, 255, 96
    .2byte  15, 18, 9, 0; .byte   128, 48, 56, 32, 32, 48, 255, 96
    .2byte  14, 17, 8, 0; .byte   128, 32, 72, 48, 32, 64, 128, 64
    .2byte  13, 16, 8, 0; .byte   144, 16, 96, 80, 32, 64, 128, 64
    .2byte  12, 15, 7, 0; .byte   144, 48, 80, 64, 32, 64, 128, 64
    .2byte  11, 14, 7, 0; .byte   160, 64, 64, 64, 32, 64, 128, 64
    .2byte  10, 13, 6, 0; .byte   160, 64, 80, 64, 32, 64, 128, 64
    .2byte  9, 12, 5, 0; .byte   144, 96, 80, 48, 40, 80, 160, 64
    .2byte  8, 11, 5, 0; .byte   176, 64, 96, 48, 48, 96, 192, 96
    .2byte  7, 10, 4, 0; .byte   192, 80, 80, 64, 48, 112, 255, 80
    .2byte  6, 9, 4, 0; .byte   208, 64, 128, 64, 64, 128, 255, 128
    .2byte  5, 8, 4, 0; .byte   176, 112, 112, 96, 72, 144, 255, 160
    .2byte  4, 7, 3, 0; .byte   208, 80, 128, 112, 80, 160, 255, 224
    .2byte  3, 8, 3, 0; .byte   208, 128, 128, 128, 88, 176, 255, 144
    .2byte  2, 5, 3, 0; .byte   192, 160, 176, 160, 96, 192, 255, 192
    .2byte  1, 4, 2, 0; .byte   224, 96, 224, 160, 104, 208, 255, 160
    .2byte  0, 3, 2, 0; .byte   255, 16, 16, 0, 0, 0, 255, 255

# The buttons of each of the 684 sequences, step by step, ended by 255.
# Used by cpu_read_step.
entry   sequence_buttons
    .4byte  sequence_0_buttons, sequence_1_buttons, sequence_2_buttons, sequence_3_buttons
    .4byte  sequence_4_buttons, sequence_5_buttons, sequence_6_buttons, sequence_7_buttons
    .4byte  sequence_8_buttons, sequence_9_buttons, sequence_10_buttons, sequence_11_buttons
    .4byte  sequence_12_buttons, sequence_13_buttons, sequence_14_buttons, sequence_15_buttons
    .4byte  sequence_16_buttons, sequence_17_buttons, sequence_18_buttons, sequence_19_buttons
    .4byte  sequence_20_buttons, sequence_21_buttons, sequence_22_buttons, sequence_23_buttons
    .4byte  sequence_24_buttons, sequence_25_buttons, sequence_26_buttons, sequence_27_buttons
    .4byte  sequence_28_buttons, sequence_29_buttons, sequence_30_buttons, sequence_31_buttons
    .4byte  sequence_32_buttons, sequence_33_buttons, sequence_34_buttons, sequence_35_buttons
    .4byte  sequence_36_buttons, sequence_37_buttons, sequence_38_buttons, sequence_39_buttons
    .4byte  sequence_40_buttons, sequence_41_buttons, sequence_42_buttons, sequence_43_buttons
    .4byte  sequence_44_buttons, sequence_45_buttons, sequence_46_buttons, sequence_47_buttons
    .4byte  sequence_48_buttons, sequence_49_buttons, sequence_50_buttons, sequence_51_buttons
    .4byte  sequence_52_buttons, sequence_53_buttons, sequence_54_buttons, sequence_55_buttons
    .4byte  sequence_56_buttons, sequence_57_buttons, sequence_58_buttons, sequence_59_buttons
    .4byte  sequence_60_buttons, sequence_61_buttons, sequence_62_buttons, sequence_63_buttons
    .4byte  sequence_64_buttons, sequence_65_buttons, sequence_66_buttons, sequence_67_buttons
    .4byte  sequence_68_buttons, sequence_69_buttons, sequence_70_buttons, sequence_71_buttons
    .4byte  sequence_72_buttons, sequence_73_buttons, sequence_74_buttons, sequence_75_buttons
    .4byte  sequence_76_buttons, sequence_77_buttons, sequence_78_buttons, sequence_79_buttons
    .4byte  sequence_80_buttons, sequence_81_buttons, sequence_82_buttons, sequence_83_buttons
    .4byte  sequence_84_buttons, sequence_85_buttons, sequence_86_buttons, sequence_87_buttons
    .4byte  sequence_88_buttons, sequence_89_buttons, sequence_90_buttons, sequence_91_buttons
    .4byte  sequence_92_buttons, sequence_93_buttons, sequence_94_buttons, sequence_95_buttons
    .4byte  sequence_96_buttons, sequence_97_buttons, sequence_98_buttons, sequence_99_buttons
    .4byte  sequence_100_buttons, sequence_101_buttons, sequence_102_buttons, sequence_103_buttons
    .4byte  sequence_104_buttons, sequence_105_buttons, sequence_106_buttons, sequence_107_buttons
    .4byte  sequence_108_buttons, sequence_109_buttons, sequence_110_buttons, sequence_111_buttons
    .4byte  sequence_112_buttons, sequence_113_buttons, sequence_114_buttons, sequence_115_buttons
    .4byte  sequence_116_buttons, sequence_117_buttons, sequence_118_buttons, sequence_119_buttons
    .4byte  sequence_120_buttons, sequence_121_buttons, sequence_122_buttons, sequence_123_buttons
    .4byte  sequence_124_buttons, sequence_125_buttons, sequence_126_buttons, sequence_127_buttons
    .4byte  sequence_128_buttons, sequence_129_buttons, sequence_130_buttons, sequence_131_buttons
    .4byte  sequence_132_buttons, sequence_133_buttons, sequence_134_buttons, sequence_135_buttons
    .4byte  sequence_136_buttons, sequence_137_buttons, sequence_138_buttons, sequence_139_buttons
    .4byte  sequence_140_buttons, sequence_141_buttons, sequence_142_buttons, sequence_143_buttons
    .4byte  sequence_144_buttons, sequence_145_buttons, sequence_146_buttons, sequence_147_buttons
    .4byte  sequence_148_buttons, sequence_149_buttons, sequence_150_buttons, sequence_151_buttons
    .4byte  sequence_152_buttons, sequence_153_buttons, sequence_154_buttons, sequence_155_buttons
    .4byte  sequence_156_buttons, sequence_157_buttons, sequence_158_buttons, sequence_159_buttons
    .4byte  sequence_160_buttons, sequence_161_buttons, sequence_162_buttons, sequence_163_buttons
    .4byte  sequence_164_buttons, sequence_165_buttons, sequence_166_buttons, sequence_167_buttons
    .4byte  sequence_168_buttons, sequence_169_buttons, sequence_170_buttons, sequence_171_buttons
    .4byte  sequence_172_buttons, sequence_173_buttons, sequence_174_buttons, sequence_175_buttons
    .4byte  sequence_176_buttons, sequence_177_buttons, sequence_178_buttons, sequence_179_buttons
    .4byte  sequence_180_buttons, sequence_181_buttons, sequence_182_buttons, sequence_183_buttons
    .4byte  sequence_184_buttons, sequence_185_buttons, sequence_186_buttons, sequence_187_buttons
    .4byte  sequence_188_buttons, sequence_189_buttons, sequence_190_buttons, sequence_191_buttons
    .4byte  sequence_192_buttons, sequence_193_buttons, sequence_194_buttons, sequence_195_buttons
    .4byte  sequence_196_buttons, sequence_197_buttons, sequence_198_buttons, sequence_199_buttons
    .4byte  sequence_200_buttons, sequence_201_buttons, sequence_202_buttons, sequence_203_buttons
    .4byte  sequence_204_buttons, sequence_205_buttons, sequence_206_buttons, sequence_207_buttons
    .4byte  sequence_208_buttons, sequence_209_buttons, sequence_210_buttons, sequence_211_buttons
    .4byte  sequence_212_buttons, sequence_213_buttons, sequence_214_buttons, sequence_215_buttons
    .4byte  sequence_216_buttons, sequence_217_buttons, sequence_218_buttons, sequence_219_buttons
    .4byte  sequence_220_buttons, sequence_221_buttons, sequence_222_buttons, sequence_223_buttons
    .4byte  sequence_224_buttons, sequence_225_buttons, sequence_226_buttons, sequence_227_buttons
    .4byte  sequence_228_buttons, sequence_229_buttons, sequence_230_buttons, sequence_231_buttons
    .4byte  sequence_232_buttons, sequence_233_buttons, sequence_234_buttons, sequence_235_buttons
    .4byte  sequence_236_buttons, sequence_237_buttons, sequence_238_buttons, sequence_239_buttons
    .4byte  sequence_240_buttons, sequence_241_buttons, sequence_242_buttons, sequence_243_buttons
    .4byte  sequence_244_buttons, sequence_245_buttons, sequence_246_buttons, sequence_247_buttons
    .4byte  sequence_248_buttons, sequence_249_buttons, sequence_250_buttons, sequence_251_buttons
    .4byte  sequence_252_buttons, sequence_253_buttons, sequence_254_buttons, sequence_255_buttons
    .4byte  sequence_256_buttons, sequence_257_buttons, sequence_258_buttons, sequence_259_buttons
    .4byte  sequence_260_buttons, sequence_261_buttons, sequence_262_buttons, sequence_263_buttons
    .4byte  sequence_264_buttons, sequence_265_buttons, sequence_266_buttons, sequence_267_buttons
    .4byte  sequence_268_buttons, sequence_269_buttons, sequence_270_buttons, sequence_271_buttons
    .4byte  sequence_272_buttons, sequence_273_buttons, sequence_274_buttons, sequence_275_buttons
    .4byte  sequence_276_buttons, sequence_277_buttons, sequence_278_buttons, sequence_279_buttons
    .4byte  sequence_280_buttons, sequence_281_buttons, sequence_282_buttons, sequence_283_buttons
    .4byte  sequence_284_buttons, sequence_285_buttons, sequence_286_buttons, sequence_287_buttons
    .4byte  sequence_288_buttons, sequence_289_buttons, sequence_290_buttons, sequence_291_buttons
    .4byte  sequence_292_buttons, sequence_293_buttons, sequence_294_buttons, sequence_295_buttons
    .4byte  sequence_296_buttons, sequence_297_buttons, sequence_298_buttons, sequence_299_buttons
    .4byte  sequence_300_buttons, sequence_301_buttons, sequence_302_buttons, sequence_303_buttons
    .4byte  sequence_304_buttons, sequence_305_buttons, sequence_306_buttons, sequence_307_buttons
    .4byte  sequence_308_buttons, sequence_309_buttons, sequence_310_buttons, sequence_311_buttons
    .4byte  sequence_312_buttons, sequence_313_buttons, sequence_314_buttons, sequence_315_buttons
    .4byte  sequence_316_buttons, sequence_317_buttons, sequence_318_buttons, sequence_319_buttons
    .4byte  sequence_320_buttons, sequence_321_buttons, sequence_322_buttons, sequence_323_buttons
    .4byte  sequence_324_buttons, sequence_325_buttons, sequence_326_buttons, sequence_327_buttons
    .4byte  sequence_328_buttons, sequence_329_buttons, sequence_330_buttons, sequence_331_buttons
    .4byte  sequence_332_buttons, sequence_333_buttons, sequence_334_buttons, sequence_335_buttons
    .4byte  sequence_336_buttons, sequence_337_buttons, sequence_338_buttons, sequence_339_buttons
    .4byte  sequence_340_buttons, sequence_341_buttons, sequence_342_buttons, sequence_343_buttons
    .4byte  sequence_344_buttons, sequence_345_buttons, sequence_346_buttons, sequence_347_buttons
    .4byte  sequence_348_buttons, sequence_349_buttons, sequence_350_buttons, sequence_351_buttons
    .4byte  sequence_352_buttons, sequence_353_buttons, sequence_354_buttons, sequence_355_buttons
    .4byte  sequence_356_buttons, sequence_357_buttons, sequence_358_buttons, sequence_359_buttons
    .4byte  sequence_360_buttons, sequence_361_buttons, sequence_362_buttons, sequence_363_buttons
    .4byte  sequence_364_buttons, sequence_365_buttons, sequence_366_buttons, sequence_367_buttons
    .4byte  sequence_368_buttons, sequence_369_buttons, sequence_370_buttons, sequence_371_buttons
    .4byte  sequence_372_buttons, sequence_373_buttons, sequence_374_buttons, sequence_375_buttons
    .4byte  sequence_376_buttons, sequence_377_buttons, sequence_378_buttons, sequence_379_buttons
    .4byte  sequence_380_buttons, sequence_381_buttons, sequence_382_buttons, sequence_383_buttons
    .4byte  sequence_384_buttons, sequence_385_buttons, sequence_386_buttons, sequence_387_buttons
    .4byte  sequence_388_buttons, sequence_389_buttons, sequence_390_buttons, sequence_391_buttons
    .4byte  sequence_392_buttons, sequence_393_buttons, sequence_394_buttons, sequence_395_buttons
    .4byte  sequence_396_buttons, sequence_397_buttons, sequence_398_buttons, sequence_399_buttons
    .4byte  sequence_400_buttons, sequence_401_buttons, sequence_402_buttons, sequence_403_buttons
    .4byte  sequence_404_buttons, sequence_405_buttons, sequence_406_buttons, sequence_407_buttons
    .4byte  sequence_408_buttons, sequence_409_buttons, sequence_410_buttons, sequence_411_buttons
    .4byte  sequence_412_buttons, sequence_413_buttons, sequence_414_buttons, sequence_415_buttons
    .4byte  sequence_416_buttons, sequence_417_buttons, sequence_418_buttons, sequence_419_buttons
    .4byte  sequence_420_buttons, sequence_421_buttons, sequence_422_buttons, sequence_423_buttons
    .4byte  sequence_424_buttons, sequence_425_buttons, sequence_426_buttons, sequence_427_buttons
    .4byte  sequence_428_buttons, sequence_429_buttons, sequence_430_buttons, sequence_431_buttons
    .4byte  sequence_432_buttons, sequence_433_buttons, sequence_434_buttons, sequence_435_buttons
    .4byte  sequence_436_buttons, sequence_437_buttons, sequence_438_buttons, sequence_439_buttons
    .4byte  sequence_440_buttons, sequence_441_buttons, sequence_442_buttons, sequence_443_buttons
    .4byte  sequence_444_buttons, sequence_445_buttons, sequence_446_buttons, sequence_447_buttons
    .4byte  sequence_448_buttons, sequence_449_buttons, sequence_450_buttons, sequence_451_buttons
    .4byte  sequence_452_buttons, sequence_453_buttons, sequence_454_buttons, sequence_455_buttons
    .4byte  sequence_456_buttons, sequence_457_buttons, sequence_458_buttons, sequence_459_buttons
    .4byte  sequence_460_buttons, sequence_461_buttons, sequence_462_buttons, sequence_463_buttons
    .4byte  sequence_464_buttons, sequence_465_buttons, sequence_466_buttons, sequence_467_buttons
    .4byte  sequence_468_buttons, sequence_469_buttons, sequence_470_buttons, sequence_471_buttons
    .4byte  sequence_472_buttons, sequence_473_buttons, sequence_474_buttons, sequence_475_buttons
    .4byte  sequence_476_buttons, sequence_477_buttons, sequence_478_buttons, sequence_479_buttons
    .4byte  sequence_480_buttons, sequence_481_buttons, sequence_482_buttons, sequence_483_buttons
    .4byte  sequence_484_buttons, sequence_485_buttons, sequence_486_buttons, sequence_487_buttons
    .4byte  sequence_488_buttons, sequence_489_buttons, sequence_490_buttons, sequence_491_buttons
    .4byte  sequence_492_buttons, sequence_493_buttons, sequence_494_buttons, sequence_495_buttons
    .4byte  sequence_496_buttons, sequence_497_buttons, sequence_498_buttons, sequence_499_buttons
    .4byte  sequence_500_buttons, sequence_501_buttons, sequence_502_buttons, sequence_503_buttons
    .4byte  sequence_504_buttons, sequence_505_buttons, sequence_506_buttons, sequence_507_buttons
    .4byte  sequence_508_buttons, sequence_509_buttons, sequence_510_buttons, sequence_511_buttons
    .4byte  sequence_512_buttons, sequence_513_buttons, sequence_514_buttons, sequence_515_buttons
    .4byte  sequence_516_buttons, sequence_517_buttons, sequence_518_buttons, sequence_519_buttons
    .4byte  sequence_520_buttons, sequence_521_buttons, sequence_522_buttons, sequence_523_buttons
    .4byte  sequence_524_buttons, sequence_525_buttons, sequence_526_buttons, sequence_527_buttons
    .4byte  sequence_528_buttons, sequence_529_buttons, sequence_530_buttons, sequence_531_buttons
    .4byte  sequence_532_buttons, sequence_533_buttons, sequence_534_buttons, sequence_535_buttons
    .4byte  sequence_536_buttons, sequence_537_buttons, sequence_538_buttons, sequence_539_buttons
    .4byte  sequence_540_buttons, sequence_541_buttons, sequence_542_buttons, sequence_543_buttons
    .4byte  sequence_544_buttons, sequence_545_buttons, sequence_546_buttons, sequence_547_buttons
    .4byte  sequence_548_buttons, sequence_549_buttons, sequence_550_buttons, sequence_551_buttons
    .4byte  sequence_552_buttons, sequence_553_buttons, sequence_554_buttons, sequence_555_buttons
    .4byte  sequence_556_buttons, sequence_557_buttons, sequence_558_buttons, sequence_559_buttons
    .4byte  sequence_560_buttons, sequence_561_buttons, sequence_562_buttons, sequence_563_buttons
    .4byte  sequence_564_buttons, sequence_565_buttons, sequence_566_buttons, sequence_567_buttons
    .4byte  sequence_568_buttons, sequence_569_buttons, sequence_570_buttons, sequence_571_buttons
    .4byte  sequence_572_buttons, sequence_573_buttons, sequence_574_buttons, sequence_575_buttons
    .4byte  sequence_576_buttons, sequence_577_buttons, sequence_578_buttons, sequence_579_buttons
    .4byte  sequence_580_buttons, sequence_581_buttons, sequence_582_buttons, sequence_583_buttons
    .4byte  sequence_584_buttons, sequence_585_buttons, sequence_586_buttons, sequence_587_buttons
    .4byte  sequence_588_buttons, sequence_589_buttons, sequence_590_buttons, sequence_591_buttons
    .4byte  sequence_592_buttons, sequence_593_buttons, sequence_594_buttons, sequence_595_buttons
    .4byte  sequence_596_buttons, sequence_597_buttons, sequence_598_buttons, sequence_599_buttons
    .4byte  sequence_600_buttons, sequence_601_buttons, sequence_602_buttons, sequence_603_buttons
    .4byte  sequence_604_buttons, sequence_605_buttons, sequence_606_buttons, sequence_607_buttons
    .4byte  sequence_608_buttons, sequence_609_buttons, sequence_610_buttons, sequence_611_buttons
    .4byte  sequence_612_buttons, sequence_613_buttons, sequence_614_buttons, sequence_615_buttons
    .4byte  sequence_616_buttons, sequence_617_buttons, sequence_618_buttons, sequence_619_buttons
    .4byte  sequence_620_buttons, sequence_621_buttons, sequence_622_buttons, sequence_623_buttons
    .4byte  sequence_624_buttons, sequence_625_buttons, sequence_626_buttons, sequence_627_buttons
    .4byte  sequence_628_buttons, sequence_629_buttons, sequence_630_buttons, sequence_631_buttons
    .4byte  sequence_632_buttons, sequence_633_buttons, sequence_634_buttons, sequence_635_buttons
    .4byte  sequence_636_buttons, sequence_637_buttons, sequence_638_buttons, sequence_639_buttons
    .4byte  sequence_640_buttons, sequence_641_buttons, sequence_642_buttons, sequence_643_buttons
    .4byte  sequence_644_buttons, sequence_645_buttons, sequence_646_buttons, sequence_647_buttons
    .4byte  sequence_648_buttons, sequence_649_buttons, sequence_650_buttons, sequence_651_buttons
    .4byte  sequence_652_buttons, sequence_653_buttons, sequence_654_buttons, sequence_655_buttons
    .4byte  sequence_656_buttons, sequence_657_buttons, sequence_658_buttons, sequence_659_buttons
    .4byte  sequence_660_buttons, sequence_661_buttons, sequence_662_buttons, sequence_663_buttons
    .4byte  sequence_664_buttons, sequence_665_buttons, sequence_666_buttons, sequence_667_buttons
    .4byte  sequence_668_buttons, sequence_669_buttons, sequence_670_buttons, sequence_671_buttons
    .4byte  sequence_672_buttons, sequence_673_buttons, sequence_674_buttons, sequence_675_buttons
    .4byte  sequence_676_buttons, sequence_677_buttons, sequence_678_buttons, sequence_679_buttons
    .4byte  sequence_680_buttons, sequence_681_buttons, sequence_682_buttons, sequence_683_buttons

# How many frames each step of the sequence lasts, ended by 0.
# Used by cpu_read_step.
entry   sequence_frames
    .4byte  sequence_0_frames, sequence_1_frames, sequence_2_frames, sequence_3_frames
    .4byte  sequence_4_frames, sequence_5_frames, sequence_6_frames, sequence_7_frames
    .4byte  sequence_8_frames, sequence_9_frames, sequence_10_frames, sequence_11_frames
    .4byte  sequence_12_frames, sequence_13_frames, sequence_14_frames, sequence_15_frames
    .4byte  sequence_16_frames, sequence_17_frames, sequence_18_frames, sequence_19_frames
    .4byte  sequence_20_frames, sequence_21_frames, sequence_22_frames, sequence_23_frames
    .4byte  sequence_24_frames, sequence_25_frames, sequence_26_frames, sequence_27_frames
    .4byte  sequence_28_frames, sequence_29_frames, sequence_30_frames, sequence_31_frames
    .4byte  sequence_32_frames, sequence_33_frames, sequence_34_frames, sequence_35_frames
    .4byte  sequence_36_frames, sequence_37_frames, sequence_38_frames, sequence_39_frames
    .4byte  sequence_40_frames, sequence_41_frames, sequence_42_frames, sequence_43_frames
    .4byte  sequence_44_frames, sequence_45_frames, sequence_46_frames, sequence_47_frames
    .4byte  sequence_48_frames, sequence_49_frames, sequence_50_frames, sequence_51_frames
    .4byte  sequence_52_frames, sequence_53_frames, sequence_54_frames, sequence_55_frames
    .4byte  sequence_56_frames, sequence_57_frames, sequence_58_frames, sequence_59_frames
    .4byte  sequence_60_frames, sequence_61_frames, sequence_62_frames, sequence_63_frames
    .4byte  sequence_64_frames, sequence_65_frames, sequence_66_frames, sequence_67_frames
    .4byte  sequence_68_frames, sequence_69_frames, sequence_70_frames, sequence_71_frames
    .4byte  sequence_72_frames, sequence_73_frames, sequence_74_frames, sequence_75_frames
    .4byte  sequence_76_frames, sequence_77_frames, sequence_78_frames, sequence_79_frames
    .4byte  sequence_80_frames, sequence_81_frames, sequence_82_frames, sequence_83_frames
    .4byte  sequence_84_frames, sequence_85_frames, sequence_86_frames, sequence_87_frames
    .4byte  sequence_88_frames, sequence_89_frames, sequence_90_frames, sequence_91_frames
    .4byte  sequence_92_frames, sequence_93_frames, sequence_94_frames, sequence_95_frames
    .4byte  sequence_96_frames, sequence_97_frames, sequence_98_frames, sequence_99_frames
    .4byte  sequence_100_frames, sequence_101_frames, sequence_102_frames, sequence_103_frames
    .4byte  sequence_104_frames, sequence_105_frames, sequence_106_frames, sequence_107_frames
    .4byte  sequence_108_frames, sequence_109_frames, sequence_110_frames, sequence_111_frames
    .4byte  sequence_112_frames, sequence_113_frames, sequence_114_frames, sequence_115_frames
    .4byte  sequence_116_frames, sequence_117_frames, sequence_118_frames, sequence_119_frames
    .4byte  sequence_120_frames, sequence_121_frames, sequence_122_frames, sequence_123_frames
    .4byte  sequence_124_frames, sequence_125_frames, sequence_126_frames, sequence_127_frames
    .4byte  sequence_128_frames, sequence_129_frames, sequence_130_frames, sequence_131_frames
    .4byte  sequence_132_frames, sequence_133_frames, sequence_134_frames, sequence_135_frames
    .4byte  sequence_136_frames, sequence_137_frames, sequence_138_frames, sequence_139_frames
    .4byte  sequence_140_frames, sequence_141_frames, sequence_142_frames, sequence_143_frames
    .4byte  sequence_144_frames, sequence_145_frames, sequence_146_frames, sequence_147_frames
    .4byte  sequence_148_frames, sequence_149_frames, sequence_150_frames, sequence_151_frames
    .4byte  sequence_152_frames, sequence_153_frames, sequence_154_frames, sequence_155_frames
    .4byte  sequence_156_frames, sequence_157_frames, sequence_158_frames, sequence_159_frames
    .4byte  sequence_160_frames, sequence_161_frames, sequence_162_frames, sequence_163_frames
    .4byte  sequence_164_frames, sequence_165_frames, sequence_166_frames, sequence_167_frames
    .4byte  sequence_168_frames, sequence_169_frames, sequence_170_frames, sequence_171_frames
    .4byte  sequence_172_frames, sequence_173_frames, sequence_174_frames, sequence_175_frames
    .4byte  sequence_176_frames, sequence_177_frames, sequence_178_frames, sequence_179_frames
    .4byte  sequence_180_frames, sequence_181_frames, sequence_182_frames, sequence_183_frames
    .4byte  sequence_184_frames, sequence_185_frames, sequence_186_frames, sequence_187_frames
    .4byte  sequence_188_frames, sequence_189_frames, sequence_190_frames, sequence_191_frames
    .4byte  sequence_192_frames, sequence_193_frames, sequence_194_frames, sequence_195_frames
    .4byte  sequence_196_frames, sequence_197_frames, sequence_198_frames, sequence_199_frames
    .4byte  sequence_200_frames, sequence_201_frames, sequence_202_frames, sequence_203_frames
    .4byte  sequence_204_frames, sequence_205_frames, sequence_206_frames, sequence_207_frames
    .4byte  sequence_208_frames, sequence_209_frames, sequence_210_frames, sequence_211_frames
    .4byte  sequence_212_frames, sequence_213_frames, sequence_214_frames, sequence_215_frames
    .4byte  sequence_216_frames, sequence_217_frames, sequence_218_frames, sequence_219_frames
    .4byte  sequence_220_frames, sequence_221_frames, sequence_222_frames, sequence_223_frames
    .4byte  sequence_224_frames, sequence_225_frames, sequence_226_frames, sequence_227_frames
    .4byte  sequence_228_frames, sequence_229_frames, sequence_230_frames, sequence_231_frames
    .4byte  sequence_232_frames, sequence_233_frames, sequence_234_frames, sequence_235_frames
    .4byte  sequence_236_frames, sequence_237_frames, sequence_238_frames, sequence_239_frames
    .4byte  sequence_240_frames, sequence_241_frames, sequence_242_frames, sequence_243_frames
    .4byte  sequence_244_frames, sequence_245_frames, sequence_246_frames, sequence_247_frames
    .4byte  sequence_248_frames, sequence_249_frames, sequence_250_frames, sequence_251_frames
    .4byte  sequence_252_frames, sequence_253_frames, sequence_254_frames, sequence_255_frames
    .4byte  sequence_256_frames, sequence_257_frames, sequence_258_frames, sequence_259_frames
    .4byte  sequence_260_frames, sequence_261_frames, sequence_262_frames, sequence_263_frames
    .4byte  sequence_264_frames, sequence_265_frames, sequence_266_frames, sequence_267_frames
    .4byte  sequence_268_frames, sequence_269_frames, sequence_270_frames, sequence_271_frames
    .4byte  sequence_272_frames, sequence_273_frames, sequence_274_frames, sequence_275_frames
    .4byte  sequence_276_frames, sequence_277_frames, sequence_278_frames, sequence_279_frames
    .4byte  sequence_280_frames, sequence_281_frames, sequence_282_frames, sequence_283_frames
    .4byte  sequence_284_frames, sequence_285_frames, sequence_286_frames, sequence_287_frames
    .4byte  sequence_288_frames, sequence_289_frames, sequence_290_frames, sequence_291_frames
    .4byte  sequence_292_frames, sequence_293_frames, sequence_294_frames, sequence_295_frames
    .4byte  sequence_296_frames, sequence_297_frames, sequence_298_frames, sequence_299_frames
    .4byte  sequence_300_frames, sequence_301_frames, sequence_302_frames, sequence_303_frames
    .4byte  sequence_304_frames, sequence_305_frames, sequence_306_frames, sequence_307_frames
    .4byte  sequence_308_frames, sequence_309_frames, sequence_310_frames, sequence_311_frames
    .4byte  sequence_312_frames, sequence_313_frames, sequence_314_frames, sequence_315_frames
    .4byte  sequence_316_frames, sequence_317_frames, sequence_318_frames, sequence_319_frames
    .4byte  sequence_320_frames, sequence_321_frames, sequence_322_frames, sequence_323_frames
    .4byte  sequence_324_frames, sequence_325_frames, sequence_326_frames, sequence_327_frames
    .4byte  sequence_328_frames, sequence_329_frames, sequence_330_frames, sequence_331_frames
    .4byte  sequence_332_frames, sequence_333_frames, sequence_334_frames, sequence_335_frames
    .4byte  sequence_336_frames, sequence_337_frames, sequence_338_frames, sequence_339_frames
    .4byte  sequence_340_frames, sequence_341_frames, sequence_342_frames, sequence_343_frames
    .4byte  sequence_344_frames, sequence_345_frames, sequence_346_frames, sequence_347_frames
    .4byte  sequence_348_frames, sequence_349_frames, sequence_350_frames, sequence_351_frames
    .4byte  sequence_352_frames, sequence_353_frames, sequence_354_frames, sequence_355_frames
    .4byte  sequence_356_frames, sequence_357_frames, sequence_358_frames, sequence_359_frames
    .4byte  sequence_360_frames, sequence_361_frames, sequence_362_frames, sequence_363_frames
    .4byte  sequence_364_frames, sequence_365_frames, sequence_366_frames, sequence_367_frames
    .4byte  sequence_368_frames, sequence_369_frames, sequence_370_frames, sequence_371_frames
    .4byte  sequence_372_frames, sequence_373_frames, sequence_374_frames, sequence_375_frames
    .4byte  sequence_376_frames, sequence_377_frames, sequence_378_frames, sequence_379_frames
    .4byte  sequence_380_frames, sequence_381_frames, sequence_382_frames, sequence_383_frames
    .4byte  sequence_384_frames, sequence_385_frames, sequence_386_frames, sequence_387_frames
    .4byte  sequence_388_frames, sequence_389_frames, sequence_390_frames, sequence_391_frames
    .4byte  sequence_392_frames, sequence_393_frames, sequence_394_frames, sequence_395_frames
    .4byte  sequence_396_frames, sequence_397_frames, sequence_398_frames, sequence_399_frames
    .4byte  sequence_400_frames, sequence_401_frames, sequence_402_frames, sequence_403_frames
    .4byte  sequence_404_frames, sequence_405_frames, sequence_406_frames, sequence_407_frames
    .4byte  sequence_408_frames, sequence_409_frames, sequence_410_frames, sequence_411_frames
    .4byte  sequence_412_frames, sequence_413_frames, sequence_414_frames, sequence_415_frames
    .4byte  sequence_416_frames, sequence_417_frames, sequence_418_frames, sequence_419_frames
    .4byte  sequence_420_frames, sequence_421_frames, sequence_422_frames, sequence_423_frames
    .4byte  sequence_424_frames, sequence_425_frames, sequence_426_frames, sequence_427_frames
    .4byte  sequence_428_frames, sequence_429_frames, sequence_430_frames, sequence_431_frames
    .4byte  sequence_432_frames, sequence_433_frames, sequence_434_frames, sequence_435_frames
    .4byte  sequence_436_frames, sequence_437_frames, sequence_438_frames, sequence_439_frames
    .4byte  sequence_440_frames, sequence_441_frames, sequence_442_frames, sequence_443_frames
    .4byte  sequence_444_frames, sequence_445_frames, sequence_446_frames, sequence_447_frames
    .4byte  sequence_448_frames, sequence_449_frames, sequence_450_frames, sequence_451_frames
    .4byte  sequence_452_frames, sequence_453_frames, sequence_454_frames, sequence_455_frames
    .4byte  sequence_456_frames, sequence_457_frames, sequence_458_frames, sequence_459_frames
    .4byte  sequence_460_frames, sequence_461_frames, sequence_462_frames, sequence_463_frames
    .4byte  sequence_464_frames, sequence_465_frames, sequence_466_frames, sequence_467_frames
    .4byte  sequence_468_frames, sequence_469_frames, sequence_470_frames, sequence_471_frames
    .4byte  sequence_472_frames, sequence_473_frames, sequence_474_frames, sequence_475_frames
    .4byte  sequence_476_frames, sequence_477_frames, sequence_478_frames, sequence_479_frames
    .4byte  sequence_480_frames, sequence_481_frames, sequence_482_frames, sequence_483_frames
    .4byte  sequence_484_frames, sequence_485_frames, sequence_486_frames, sequence_487_frames
    .4byte  sequence_488_frames, sequence_489_frames, sequence_490_frames, sequence_491_frames
    .4byte  sequence_492_frames, sequence_493_frames, sequence_494_frames, sequence_495_frames
    .4byte  sequence_496_frames, sequence_497_frames, sequence_498_frames, sequence_499_frames
    .4byte  sequence_500_frames, sequence_501_frames, sequence_502_frames, sequence_503_frames
    .4byte  sequence_504_frames, sequence_505_frames, sequence_506_frames, sequence_507_frames
    .4byte  sequence_508_frames, sequence_509_frames, sequence_510_frames, sequence_511_frames
    .4byte  sequence_512_frames, sequence_513_frames, sequence_514_frames, sequence_515_frames
    .4byte  sequence_516_frames, sequence_517_frames, sequence_518_frames, sequence_519_frames
    .4byte  sequence_520_frames, sequence_521_frames, sequence_522_frames, sequence_523_frames
    .4byte  sequence_524_frames, sequence_525_frames, sequence_526_frames, sequence_527_frames
    .4byte  sequence_528_frames, sequence_529_frames, sequence_530_frames, sequence_531_frames
    .4byte  sequence_532_frames, sequence_533_frames, sequence_534_frames, sequence_535_frames
    .4byte  sequence_536_frames, sequence_537_frames, sequence_538_frames, sequence_539_frames
    .4byte  sequence_540_frames, sequence_541_frames, sequence_542_frames, sequence_543_frames
    .4byte  sequence_544_frames, sequence_545_frames, sequence_546_frames, sequence_547_frames
    .4byte  sequence_548_frames, sequence_549_frames, sequence_550_frames, sequence_551_frames
    .4byte  sequence_552_frames, sequence_553_frames, sequence_554_frames, sequence_555_frames
    .4byte  sequence_556_frames, sequence_557_frames, sequence_558_frames, sequence_559_frames
    .4byte  sequence_560_frames, sequence_561_frames, sequence_562_frames, sequence_563_frames
    .4byte  sequence_564_frames, sequence_565_frames, sequence_566_frames, sequence_567_frames
    .4byte  sequence_568_frames, sequence_569_frames, sequence_570_frames, sequence_571_frames
    .4byte  sequence_572_frames, sequence_573_frames, sequence_574_frames, sequence_575_frames
    .4byte  sequence_576_frames, sequence_577_frames, sequence_578_frames, sequence_579_frames
    .4byte  sequence_580_frames, sequence_581_frames, sequence_582_frames, sequence_583_frames
    .4byte  sequence_584_frames, sequence_585_frames, sequence_586_frames, sequence_587_frames
    .4byte  sequence_588_frames, sequence_589_frames, sequence_590_frames, sequence_591_frames
    .4byte  sequence_592_frames, sequence_593_frames, sequence_594_frames, sequence_595_frames
    .4byte  sequence_596_frames, sequence_597_frames, sequence_598_frames, sequence_599_frames
    .4byte  sequence_600_frames, sequence_601_frames, sequence_602_frames, sequence_603_frames
    .4byte  sequence_604_frames, sequence_605_frames, sequence_606_frames, sequence_607_frames
    .4byte  sequence_608_frames, sequence_609_frames, sequence_610_frames, sequence_611_frames
    .4byte  sequence_612_frames, sequence_613_frames, sequence_614_frames, sequence_615_frames
    .4byte  sequence_616_frames, sequence_617_frames, sequence_618_frames, sequence_619_frames
    .4byte  sequence_620_frames, sequence_621_frames, sequence_622_frames, sequence_623_frames
    .4byte  sequence_624_frames, sequence_625_frames, sequence_626_frames, sequence_627_frames
    .4byte  sequence_628_frames, sequence_629_frames, sequence_630_frames, sequence_631_frames
    .4byte  sequence_632_frames, sequence_633_frames, sequence_634_frames, sequence_635_frames
    .4byte  sequence_636_frames, sequence_637_frames, sequence_638_frames, sequence_639_frames
    .4byte  sequence_640_frames, sequence_641_frames, sequence_642_frames, sequence_643_frames
    .4byte  sequence_644_frames, sequence_645_frames, sequence_646_frames, sequence_647_frames
    .4byte  sequence_648_frames, sequence_649_frames, sequence_650_frames, sequence_651_frames
    .4byte  sequence_652_frames, sequence_653_frames, sequence_654_frames, sequence_655_frames
    .4byte  sequence_656_frames, sequence_657_frames, sequence_658_frames, sequence_659_frames
    .4byte  sequence_660_frames, sequence_661_frames, sequence_662_frames, sequence_663_frames
    .4byte  sequence_664_frames, sequence_665_frames, sequence_666_frames, sequence_667_frames
    .4byte  sequence_668_frames, sequence_669_frames, sequence_670_frames, sequence_671_frames
    .4byte  sequence_672_frames, sequence_673_frames, sequence_674_frames, sequence_675_frames
    .4byte  sequence_676_frames, sequence_677_frames, sequence_678_frames, sequence_679_frames
    .4byte  sequence_680_frames, sequence_681_frames, sequence_682_frames, sequence_683_frames

# The ways to get up: six sequences, two of them listed twice. One is picked at random.
# Used by cpu_mode_rise.
entry   cpu_rise_sequences
    .2byte  678, 679, 680, 681, 682, 683, 678, 683

# The computer player's attacks, by fighter: a list and how many are in it. cpu_mode_attack takes one
# of these if none of the cases below applies.
# Used by cpu_step, cpu_mode_attack.
entry   cpu_attacks
    .4byte  grace_cpu_attacks, 110                          # 0 GRACE
    .4byte  bahn_cpu_attacks, 55                            # 1 BAHN
    .4byte  raxel_cpu_attacks, 56                           # 2 RAXEL
    .4byte  tokio_cpu_attacks, 76                           # 3 TOKIO
    .4byte  sanman_cpu_attacks, 39                          # 4 SANMAN
    .4byte  jane_cpu_attacks, 39                            # 5 JANE
    .4byte  honey_cpu_attacks, 61                           # 6 HONEY
    .4byte  picky_cpu_attacks, 63                           # 7 PICKY
    .4byte  mahler_cpu_attacks, 43                          # 8 MAHLER
    .4byte  bm_cpu_attacks, 22                              # 9 BM
    .4byte  charlie_cpu_attacks, 39                         # 10 CHARLIE
    .4byte  emi_cpu_attacks, 29                             # 11 EMI
    .4byte  kuhn_cpu_attacks, 67                            # 12 KUHN
    .4byte  kuhn_cpu_attacks, 67                            # 13 KUHN
    .4byte  mahler_cpu_attacks, 43                          # 14 DELSOL
    .4byte  mahler_cpu_attacks, 43                          # 15 KUMA

# The same while the opponent attacks (bit emy_attack of cpu_flag).
# Used by cpu_mode_attack.
entry   cpu_attacks_foe_attacks
    .4byte  grace_cpu_attacks_foe_attacks; .2byte  0, 28    # 0 GRACE
    .4byte  bahn_cpu_attacks_foe_attacks; .2byte  0, 7      # 1 BAHN
    .4byte  raxel_cpu_attacks_foe_attacks; .2byte  0, 7     # 2 RAXEL
    .4byte  tokio_cpu_attacks_foe_attacks; .2byte  0, 9     # 3 TOKIO
    .4byte  sanman_cpu_attacks_foe_attacks; .2byte  0, 11   # 4 SANMAN
    .4byte  jane_cpu_attacks_foe_attacks; .2byte  0, 14     # 5 JANE
    .4byte  honey_cpu_attacks_foe_attacks; .2byte  0, 12    # 6 HONEY
    .4byte  picky_cpu_attacks_foe_attacks; .2byte  0, 16    # 7 PICKY
    .4byte  mahler_cpu_attacks_foe_attacks; .2byte  0, 19   # 8 MAHLER
    .4byte  bm_cpu_attacks_foe_attacks; .2byte  0, 19       # 9 BM
    .4byte  charlie_cpu_attacks_foe_attacks; .2byte  0, 3   # 10 CHARLIE
    .4byte  emi_cpu_attacks_foe_attacks; .2byte  0, 11      # 11 EMI
    .4byte  kuhn_cpu_attacks_foe_attacks; .2byte  0, 23     # 12 KUHN
    .4byte  kuhn_cpu_attacks_foe_attacks; .2byte  0, 23     # 13 KUHN
    .4byte  mahler_cpu_attacks_foe_attacks; .2byte  0, 19   # 14 DELSOL
    .4byte  mahler_cpu_attacks_foe_attacks; .2byte  0, 19   # 15 KUMA

# The same while the opponent attacks and the fighter itself crouches.
# Used by cpu_mode_attack.
entry   cpu_attacks_crouching
    .4byte  grace_cpu_attacks_crouching; .2byte  0, 23      # 0 GRACE
    .4byte  bahn_cpu_attacks_crouching; .2byte  0, 4        # 1 BAHN
    .4byte  raxel_cpu_attacks_crouching; .2byte  0, 3       # 2 RAXEL
    .4byte  tokio_cpu_attacks_crouching; .2byte  0, 23      # 3 TOKIO
    .4byte  sanman_cpu_attacks_crouching; .2byte  0, 5      # 4 SANMAN
    .4byte  jane_cpu_attacks_crouching; .2byte  0, 14       # 5 JANE
    .4byte  honey_cpu_attacks_crouching; .2byte  0, 12      # 6 HONEY
    .4byte  picky_cpu_attacks_crouching; .2byte  0, 9       # 7 PICKY
    .4byte  mahler_cpu_attacks_crouching; .2byte  0, 7      # 8 MAHLER
    .4byte  bm_cpu_attacks_crouching; .2byte  0, 12         # 9 BM
    .4byte  charlie_cpu_attacks_crouching; .2byte  0, 2     # 10 CHARLIE
    .4byte  emi_cpu_attacks_crouching; .2byte  0, 3         # 11 EMI
    .4byte  kuhn_cpu_attacks_crouching; .2byte  0, 7        # 12 KUHN
    .4byte  kuhn_cpu_attacks_crouching; .2byte  0, 7        # 13 KUHN
    .4byte  mahler_cpu_attacks_crouching; .2byte  0, 7      # 14 DELSOL
    .4byte  mahler_cpu_attacks_crouching; .2byte  0, 7      # 15 KUMA

# Its attacks while it is in the air: one list for all.
# Used by cpu_mode_attack.
entry   cpu_attacks_air
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 0 GRACE
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 1 BAHN
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 2 RAXEL
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 3 TOKIO
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 4 SANMAN
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 5 JANE
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 6 HONEY
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 7 PICKY
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 8 MAHLER
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 9 BM
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 10 CHARLIE
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 11 EMI
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 12 KUHN
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 13 KUHN
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 14 DELSOL
    .4byte  grace_cpu_attacks_air; .2byte  0, 6             # 15 KUMA

# Its attacks at an opponent who lies on the ground (bit down_attack_ok of cpu_flag).
# Used by cpu_mode_attack.
entry   cpu_attacks_foe_down
    .4byte  grace_cpu_attacks_foe_down; .2byte  0, 1        # 0 GRACE
    .4byte  bahn_cpu_attacks_foe_down; .2byte  0, 2         # 1 BAHN
    .4byte  raxel_cpu_attacks_foe_down; .2byte  0, 1        # 2 RAXEL
    .4byte  tokio_cpu_attacks_foe_down; .2byte  0, 1        # 3 TOKIO
    .4byte  sanman_cpu_attacks_foe_down; .2byte  0, 1       # 4 SANMAN
    .4byte  jane_cpu_attacks_foe_down; .2byte  0, 2         # 5 JANE
    .4byte  honey_cpu_attacks_foe_down; .2byte  0, 6        # 6 HONEY
    .4byte  picky_cpu_attacks_foe_down; .2byte  0, 4        # 7 PICKY
    .4byte  mahler_cpu_attacks_foe_down; .2byte  0, 1       # 8 MAHLER
    .4byte  bm_cpu_attacks_foe_down; .2byte  0, 1           # 9 BM
    .4byte  charlie_cpu_attacks_foe_down; .2byte  0, 3      # 10 CHARLIE
    .4byte  emi_cpu_attacks_foe_down; .2byte  0, 2          # 11 EMI
    .4byte  kuhn_cpu_attacks_foe_down; .2byte  0, 2         # 12 KUHN
    .4byte  kuhn_cpu_attacks_foe_down; .2byte  0, 2         # 13 KUHN
    .4byte  mahler_cpu_attacks_foe_down; .2byte  0, 1       # 14 DELSOL
    .4byte  mahler_cpu_attacks_foe_down; .2byte  0, 1       # 15 KUMA

# Its attacks at an opponent close behind it (nearer than 2.0), by fighter.
# Used by cpu_mode_turn.
entry   cpu_attacks_foe_behind
    .4byte  grace_cpu_attacks_foe_behind; .byte   0, 0; .2byte  10  # 0 GRACE
    .4byte  bahn_cpu_attacks_foe_behind; .byte   0, 0; .2byte  5  # 1 BAHN
    .4byte  raxel_cpu_attacks_foe_behind; .byte   0, 0; .2byte  6  # 2 RAXEL
    .4byte  tokio_cpu_attacks_foe_behind; .byte   0, 0; .2byte  24  # 3 TOKIO
    .4byte  sanman_cpu_attacks_foe_behind; .byte   0, 0; .2byte  5  # 4 SANMAN
    .4byte  jane_cpu_attacks_foe_behind; .byte   0, 0; .2byte  6  # 5 JANE
    .4byte  honey_cpu_attacks_foe_behind; .byte   0, 0; .2byte  7  # 6 HONEY
    .4byte  picky_cpu_attacks_foe_behind; .byte   0, 0; .2byte  6  # 7 PICKY
    .4byte  mahler_cpu_attacks_foe_behind; .byte   0, 0; .2byte  6  # 8 MAHLER
    .4byte  bm_cpu_attacks_foe_behind; .byte   0, 0; .2byte  7  # 9 BM
    .4byte  charlie_cpu_attacks_foe_behind; .byte   0, 0; .2byte  8  # 10 CHARLIE
    .4byte  emi_cpu_attacks_foe_behind; .byte   0, 0; .2byte  6  # 11 EMI
    .4byte  kuhn_cpu_attacks_foe_behind; .byte   0, 0; .2byte  5  # 12 KUHN
    .4byte  kuhn_cpu_attacks_foe_behind; .byte   0, 0; .2byte  5  # 13 KUHN
    .4byte  mahler_cpu_attacks_foe_behind; .byte   0, 0; .2byte  6  # 14 DELSOL
    .4byte  mahler_cpu_attacks_foe_behind; .byte   0, 0; .2byte  6  # 15 KUMA

# Its throws, by fighter.
# Used by cpu_mode_throw.
entry   cpu_throws
    .4byte  grace_cpu_throws; .2byte  0, 3                  # 0 GRACE
    .4byte  bahn_cpu_throws; .2byte  0, 5                   # 1 BAHN
    .4byte  raxel_cpu_throws; .2byte  0, 7                  # 2 RAXEL
    .4byte  tokio_cpu_throws; .2byte  0, 7                  # 3 TOKIO
    .4byte  sanman_cpu_throws; .2byte  0, 66                # 4 SANMAN
    .4byte  jane_cpu_throws; .2byte  0, 9                   # 5 JANE
    .4byte  honey_cpu_throws; .2byte  0, 6                  # 6 HONEY
    .4byte  picky_cpu_throws; .2byte  0, 5                  # 7 PICKY
    .4byte  mahler_cpu_throws; .2byte  0, 12                # 8 MAHLER
    .4byte  bm_cpu_throws; .2byte  0, 4                     # 9 BM
    .4byte  charlie_cpu_throws; .2byte  0, 7                # 10 CHARLIE
    .4byte  emi_cpu_throws; .2byte  0, 7                    # 11 EMI
    .4byte  kuhn_cpu_throws; .2byte  0, 4                   # 12 KUHN
    .4byte  kuhn_cpu_throws; .2byte  0, 4                   # 13 KUHN
    .4byte  mahler_cpu_throws; .2byte  0, 12                # 14 DELSOL
    .4byte  mahler_cpu_throws; .2byte  0, 12                # 15 KUMA

# Its throws at an opponent who crouches.
# Used by cpu_mode_throw.
entry   cpu_throws_foe_crouches
    .4byte  grace_cpu_throws_foe_crouches; .2byte  0, 1     # 0 GRACE
    .4byte  bahn_cpu_throws_foe_crouches; .2byte  0, 1      # 1 BAHN
    .4byte  raxel_cpu_throws_foe_crouches; .2byte  0, 1     # 2 RAXEL
    .4byte  tokio_cpu_throws_foe_crouches; .2byte  0, 1     # 3 TOKIO
    .4byte  sanman_cpu_throws_foe_crouches; .2byte  0, 1    # 4 SANMAN
    .4byte  jane_cpu_throws_foe_crouches; .2byte  0, 1      # 5 JANE
    .4byte  honey_cpu_throws_foe_crouches; .2byte  0, 1     # 6 HONEY
    .4byte  picky_cpu_throws_foe_crouches; .2byte  0, 1     # 7 PICKY
    .4byte  mahler_cpu_throws_foe_crouches; .2byte  0, 1    # 8 MAHLER
    .4byte  bm_cpu_throws_foe_crouches; .2byte  0, 1        # 9 BM
    .4byte  charlie_cpu_throws_foe_crouches; .2byte  0, 1   # 10 CHARLIE
    .4byte  emi_cpu_throws_foe_crouches; .2byte  0, 1       # 11 EMI
    .4byte  kuhn_cpu_throws_foe_crouches; .2byte  0, 1      # 12 KUHN
    .4byte  kuhn_cpu_throws_foe_crouches; .2byte  0, 1      # 13 KUHN
    .4byte  mahler_cpu_throws_foe_crouches; .2byte  0, 1    # 14 DELSOL
    .4byte  mahler_cpu_throws_foe_crouches; .2byte  0, 1    # 15 KUMA

# Its throws from behind the opponent (bit from_behind of the opponent's en_flag).
# Used by cpu_mode_throw.
entry   cpu_back_throws
    .4byte  grace_cpu_back_throws; .2byte  0, 1             # 0 GRACE
    .4byte  bahn_cpu_back_throws; .2byte  0, 1              # 1 BAHN
    .4byte  raxel_cpu_back_throws; .2byte  0, 1             # 2 RAXEL
    .4byte  tokio_cpu_back_throws; .2byte  0, 1             # 3 TOKIO
    .4byte  sanman_cpu_back_throws; .2byte  0, 1            # 4 SANMAN
    .4byte  jane_cpu_back_throws; .2byte  0, 2              # 5 JANE
    .4byte  honey_cpu_back_throws; .2byte  0, 2             # 6 HONEY
    .4byte  picky_cpu_back_throws; .2byte  0, 1             # 7 PICKY
    .4byte  mahler_cpu_back_throws; .2byte  0, 2            # 8 MAHLER
    .4byte  bm_cpu_back_throws; .2byte  0, 1                # 9 BM
    .4byte  charlie_cpu_back_throws; .2byte  0, 1           # 10 CHARLIE
    .4byte  emi_cpu_back_throws; .2byte  0, 1               # 11 EMI
    .4byte  kuhn_cpu_back_throws; .2byte  0, 1              # 12 KUHN
    .4byte  kuhn_cpu_back_throws; .2byte  0, 1              # 13 KUHN
    .4byte  mahler_cpu_back_throws; .2byte  0, 2            # 14 DELSOL
    .4byte  mahler_cpu_back_throws; .2byte  0, 2            # 15 KUMA

# The same at one who crouches.
# Used by cpu_mode_throw.
entry   cpu_back_throws_crouches
    .4byte  grace_cpu_back_throws_crouches; .2byte  0, 1    # 0 GRACE
    .4byte  bahn_cpu_back_throws_crouches; .2byte  0, 1     # 1 BAHN
    .4byte  raxel_cpu_back_throws_crouches; .2byte  0, 1    # 2 RAXEL
    .4byte  tokio_cpu_back_throws_crouches; .2byte  0, 1    # 3 TOKIO
    .4byte  sanman_cpu_back_throws_crouches; .2byte  0, 1   # 4 SANMAN
    .4byte  jane_cpu_back_throws_crouches; .2byte  0, 1     # 5 JANE
    .4byte  honey_cpu_back_throws_crouches; .2byte  0, 1    # 6 HONEY
    .4byte  picky_cpu_back_throws_crouches; .2byte  0, 1    # 7 PICKY
    .4byte  mahler_cpu_back_throws_crouches; .2byte  0, 1   # 8 MAHLER
    .4byte  bm_cpu_back_throws_crouches; .2byte  0, 1       # 9 BM
    .4byte  charlie_cpu_back_throws_crouches; .2byte  0, 1  # 10 CHARLIE
    .4byte  emi_cpu_back_throws_crouches; .2byte  0, 1      # 11 EMI
    .4byte  kuhn_cpu_back_throws_crouches; .2byte  0, 1     # 12 KUHN
    .4byte  kuhn_cpu_back_throws_crouches; .2byte  0, 1     # 13 KUHN
    .4byte  mahler_cpu_back_throws_crouches; .2byte  0, 1   # 14 DELSOL
    .4byte  mahler_cpu_back_throws_crouches; .2byte  0, 1   # 15 KUMA

# Its attacks in a special stance (bit sp_kamae of mot_kind): CHARLIE on the bike, EMI in the stance
# of the motion NE_POSE.
# Used by cpu_mode_attack.
entry   cpu_attacks_stance
    .4byte  0; .2byte  0, 0                                 # 0 GRACE
    .4byte  0; .2byte  0, 0                                 # 1 BAHN
    .4byte  0; .2byte  0, 0                                 # 2 RAXEL
    .4byte  0; .2byte  0, 0                                 # 3 TOKIO
    .4byte  0; .2byte  0, 0                                 # 4 SANMAN
    .4byte  0; .2byte  0, 0                                 # 5 JANE
    .4byte  0; .2byte  0, 0                                 # 6 HONEY
    .4byte  0; .2byte  0, 0                                 # 7 PICKY
    .4byte  0; .2byte  0, 0                                 # 8 MAHLER
    .4byte  0; .2byte  0, 0                                 # 9 BM
    .4byte  charlie_cpu_attacks_stance; .2byte  0, 9        # 10 CHARLIE
    .4byte  emi_cpu_attacks_stance; .2byte  0, 10           # 11 EMI
    .4byte  0; .2byte  0, 0                                 # 12 KUHN
    .4byte  0; .2byte  0, 0                                 # 13 KUHN
    .4byte  0; .2byte  0, 0                                 # 14 DELSOL
    .4byte  0; .2byte  0, 0                                 # 15 KUMA

# The same when the opponent is behind it.
# Used by cpu_mode_attack.
entry   cpu_stance_foe_behind
    .4byte  0; .2byte  0, 0                                 # 0 GRACE
    .4byte  0; .2byte  0, 0                                 # 1 BAHN
    .4byte  0; .2byte  0, 0                                 # 2 RAXEL
    .4byte  0; .2byte  0, 0                                 # 3 TOKIO
    .4byte  0; .2byte  0, 0                                 # 4 SANMAN
    .4byte  0; .2byte  0, 0                                 # 5 JANE
    .4byte  0; .2byte  0, 0                                 # 6 HONEY
    .4byte  0; .2byte  0, 0                                 # 7 PICKY
    .4byte  0; .2byte  0, 0                                 # 8 MAHLER
    .4byte  0; .2byte  0, 0                                 # 9 BM
    .4byte  charlie_cpu_stance_foe_behind; .2byte  0, 2     # 10 CHARLIE
    .4byte  emi_cpu_stance_foe_behind; .2byte  0, 6         # 11 EMI
    .4byte  0; .2byte  0, 0                                 # 12 KUHN
    .4byte  0; .2byte  0, 0                                 # 13 KUHN
    .4byte  0; .2byte  0, 0                                 # 14 DELSOL
    .4byte  0; .2byte  0, 0                                 # 15 KUMA

# The guard attack against low blows (attk_point 2, 5 and 6), by fighter.
# Used by cpu_mode_guard_attack.
entry   cpu_low_guard_attacks
    .2byte  327, 130, 327, 327, 130, 130, 130, 327, 327, 327, 327, 327
    .2byte  327, 327, 327, 327

# Four guard attacks against all other blows, by fighter; one is picked at random.
# Used by cpu_mode_guard_attack.
entry   cpu_guard_attacks
    .2byte  279, 87, 279, 87                                # 0 GRACE
    .2byte  87, 87, 87, 87                                  # 1 BAHN
    .2byte  279, 87, 279, 87                                # 2 RAXEL
    .2byte  279, 87, 279, 279                               # 3 TOKIO
    .2byte  279, 279, 279, 279                              # 4 SANMAN
    .2byte  87, 87, 87, 87                                  # 5 JANE
    .2byte  87, 279, 591, 279                               # 6 HONEY
    .2byte  279, 87, 279, 87                                # 7 PICKY
    .2byte  279, 279, 279, 279                              # 8 MAHLER
    .2byte  279, 87, 279, 591                               # 9 BM
    .2byte  279, 279, 279, 279                              # 10 CHARLIE
    .2byte  279, 87, 279, 87                                # 11 EMI
    .2byte  279, 87, 279, 87                                # 12 KUHN
    .2byte  279, 87, 279, 87                                # 13 KUHN
    .2byte  279, 87, 279, 87                                # 14 DELSOL
    .2byte  279, 87, 279, 87                                # 15 KUMA

entry   grace_cpu_attacks_air
    .4byte  grace_cpu_attacks_air_0, grace_cpu_attacks_air_1, grace_cpu_attacks_air_2
    .4byte  grace_cpu_attacks_air_3, grace_cpu_attacks_air_4, grace_cpu_attacks_air_5

entry   grace_cpu_attacks
    .4byte  grace_cpu_attacks_0, grace_cpu_attacks_1, grace_cpu_attacks_2, grace_cpu_attacks_3
    .4byte  grace_cpu_attacks_4, grace_cpu_attacks_5, grace_cpu_attacks_6, grace_cpu_attacks_7
    .4byte  grace_cpu_attacks_8, grace_cpu_attacks_9, grace_cpu_attacks_10, grace_cpu_attacks_11
    .4byte  grace_cpu_attacks_12, grace_cpu_attacks_13, grace_cpu_attacks_14, grace_cpu_attacks_15
    .4byte  grace_cpu_attacks_16, grace_cpu_attacks_17, grace_cpu_attacks_18, grace_cpu_attacks_19
    .4byte  grace_cpu_attacks_20, grace_cpu_attacks_21, grace_cpu_attacks_22, grace_cpu_attacks_23
    .4byte  grace_cpu_attacks_24, grace_cpu_attacks_25, grace_cpu_attacks_26, grace_cpu_attacks_27
    .4byte  grace_cpu_attacks_28, grace_cpu_attacks_29, grace_cpu_attacks_30, grace_cpu_attacks_31
    .4byte  grace_cpu_attacks_32, grace_cpu_attacks_33, grace_cpu_attacks_34, grace_cpu_attacks_35
    .4byte  grace_cpu_attacks_36, grace_cpu_attacks_37, grace_cpu_attacks_38, grace_cpu_attacks_39
    .4byte  grace_cpu_attacks_40, grace_cpu_attacks_41, grace_cpu_attacks_42, grace_cpu_attacks_43
    .4byte  grace_cpu_attacks_44, grace_cpu_attacks_45, grace_cpu_attacks_46, grace_cpu_attacks_47
    .4byte  grace_cpu_attacks_48, grace_cpu_attacks_49, grace_cpu_attacks_50, grace_cpu_attacks_51
    .4byte  grace_cpu_attacks_52, grace_cpu_attacks_53, grace_cpu_attacks_54, grace_cpu_attacks_55
    .4byte  grace_cpu_attacks_56, grace_cpu_attacks_57, grace_cpu_attacks_58, grace_cpu_attacks_59
    .4byte  grace_cpu_attacks_60, grace_cpu_attacks_61, grace_cpu_attacks_62, grace_cpu_attacks_63
    .4byte  grace_cpu_attacks_64, grace_cpu_attacks_65, grace_cpu_attacks_66, grace_cpu_attacks_67
    .4byte  grace_cpu_attacks_68, grace_cpu_attacks_69, grace_cpu_attacks_70, grace_cpu_attacks_71
    .4byte  grace_cpu_attacks_72, grace_cpu_attacks_73, grace_cpu_attacks_74, grace_cpu_attacks_75
    .4byte  grace_cpu_attacks_76, grace_cpu_attacks_77, grace_cpu_attacks_78, grace_cpu_attacks_79
    .4byte  grace_cpu_attacks_80, grace_cpu_attacks_81, grace_cpu_attacks_82, grace_cpu_attacks_83
    .4byte  grace_cpu_attacks_84, grace_cpu_attacks_85, grace_cpu_attacks_86, grace_cpu_attacks_87
    .4byte  grace_cpu_attacks_88, grace_cpu_attacks_89, grace_cpu_attacks_90, grace_cpu_attacks_91
    .4byte  grace_cpu_attacks_92, grace_cpu_attacks_93, grace_cpu_attacks_94, grace_cpu_attacks_95
    .4byte  grace_cpu_attacks_96, grace_cpu_attacks_97, grace_cpu_attacks_98, grace_cpu_attacks_99
    .4byte  grace_cpu_attacks_100, grace_cpu_attacks_101, grace_cpu_attacks_102, grace_cpu_attacks_103
    .4byte  grace_cpu_attacks_104, grace_cpu_attacks_105, grace_cpu_attacks_106, grace_cpu_attacks_107
    .4byte  grace_cpu_attacks_108, grace_cpu_attacks_109

entry   grace_cpu_attacks_foe_attacks
    .4byte  grace_cpu_attacks_foe_attacks_0, grace_cpu_attacks_foe_attacks_1
    .4byte  grace_cpu_attacks_foe_attacks_2, grace_cpu_attacks_foe_attacks_3
    .4byte  grace_cpu_attacks_foe_attacks_4, grace_cpu_attacks_foe_attacks_5
    .4byte  grace_cpu_attacks_foe_attacks_6, grace_cpu_attacks_foe_attacks_7
    .4byte  grace_cpu_attacks_foe_attacks_8, grace_cpu_attacks_foe_attacks_9
    .4byte  grace_cpu_attacks_foe_attacks_10, grace_cpu_attacks_foe_attacks_11
    .4byte  grace_cpu_attacks_foe_attacks_12, grace_cpu_attacks_foe_attacks_13
    .4byte  grace_cpu_attacks_foe_attacks_14, grace_cpu_attacks_foe_attacks_15
    .4byte  grace_cpu_attacks_foe_attacks_16, grace_cpu_attacks_foe_attacks_17
    .4byte  grace_cpu_attacks_foe_attacks_18, grace_cpu_attacks_foe_attacks_19
    .4byte  grace_cpu_attacks_foe_attacks_20, grace_cpu_attacks_foe_attacks_21
    .4byte  grace_cpu_attacks_foe_attacks_22, grace_cpu_attacks_foe_attacks_23
    .4byte  grace_cpu_attacks_foe_attacks_24, grace_cpu_attacks_foe_attacks_25
    .4byte  grace_cpu_attacks_foe_attacks_26, grace_cpu_attacks_foe_attacks_27

entry   grace_cpu_attacks_crouching
    .4byte  grace_cpu_attacks_crouching_0, grace_cpu_attacks_crouching_1, grace_cpu_attacks_crouching_2
    .4byte  grace_cpu_attacks_crouching_3, grace_cpu_attacks_crouching_4, grace_cpu_attacks_crouching_5
    .4byte  grace_cpu_attacks_crouching_6, grace_cpu_attacks_crouching_7, grace_cpu_attacks_crouching_8
    .4byte  grace_cpu_attacks_crouching_9, grace_cpu_attacks_crouching_10
    .4byte  grace_cpu_attacks_crouching_11, grace_cpu_attacks_crouching_12
    .4byte  grace_cpu_attacks_crouching_13, grace_cpu_attacks_crouching_14
    .4byte  grace_cpu_attacks_crouching_15, grace_cpu_attacks_crouching_16
    .4byte  grace_cpu_attacks_crouching_17, grace_cpu_attacks_crouching_18
    .4byte  grace_cpu_attacks_crouching_19, grace_cpu_attacks_crouching_20
    .4byte  grace_cpu_attacks_crouching_21, grace_cpu_attacks_crouching_22

entry   grace_cpu_attacks_foe_behind
    .4byte  grace_cpu_attacks_foe_behind_0, grace_cpu_attacks_foe_behind_1
    .4byte  grace_cpu_attacks_foe_behind_2, grace_cpu_attacks_foe_behind_3
    .4byte  grace_cpu_attacks_foe_behind_4, grace_cpu_attacks_foe_behind_5
    .4byte  grace_cpu_attacks_foe_behind_6, grace_cpu_attacks_foe_behind_7
    .4byte  grace_cpu_attacks_foe_behind_8, grace_cpu_attacks_foe_behind_9

entry   grace_cpu_attacks_foe_down
    .4byte  grace_cpu_attacks_foe_down_0

entry   grace_cpu_throws
    .4byte  grace_cpu_throws_0, grace_cpu_throws_1, grace_cpu_throws_2

entry   grace_cpu_throws_foe_crouches
    .4byte  grace_cpu_throws_foe_crouches_0

entry   grace_cpu_back_throws
    .4byte  grace_cpu_back_throws_0

entry   grace_cpu_back_throws_crouches
    .4byte  grace_cpu_back_throws_crouches_0

entry   bahn_cpu_attacks
    .4byte  bahn_cpu_attacks_0, bahn_cpu_attacks_1, bahn_cpu_attacks_2, bahn_cpu_attacks_3
    .4byte  bahn_cpu_attacks_4, bahn_cpu_attacks_5, bahn_cpu_attacks_6, bahn_cpu_attacks_7
    .4byte  bahn_cpu_attacks_8, bahn_cpu_attacks_9, bahn_cpu_attacks_10, bahn_cpu_attacks_11
    .4byte  bahn_cpu_attacks_12, bahn_cpu_attacks_13, bahn_cpu_attacks_14, bahn_cpu_attacks_15
    .4byte  bahn_cpu_attacks_16, bahn_cpu_attacks_17, bahn_cpu_attacks_18, bahn_cpu_attacks_19
    .4byte  bahn_cpu_attacks_20, bahn_cpu_attacks_21, bahn_cpu_attacks_22, bahn_cpu_attacks_23
    .4byte  bahn_cpu_attacks_24, bahn_cpu_attacks_25, bahn_cpu_attacks_26, bahn_cpu_attacks_27
    .4byte  bahn_cpu_attacks_28, bahn_cpu_attacks_29, bahn_cpu_attacks_30, bahn_cpu_attacks_31
    .4byte  bahn_cpu_attacks_32, bahn_cpu_attacks_33, bahn_cpu_attacks_34, bahn_cpu_attacks_35
    .4byte  bahn_cpu_attacks_36, bahn_cpu_attacks_37, bahn_cpu_attacks_38, bahn_cpu_attacks_39
    .4byte  bahn_cpu_attacks_40, bahn_cpu_attacks_41, bahn_cpu_attacks_42, bahn_cpu_attacks_43
    .4byte  bahn_cpu_attacks_44, bahn_cpu_attacks_45, bahn_cpu_attacks_46, bahn_cpu_attacks_47
    .4byte  bahn_cpu_attacks_48, bahn_cpu_attacks_49, bahn_cpu_attacks_50, bahn_cpu_attacks_51
    .4byte  bahn_cpu_attacks_52, bahn_cpu_attacks_53, bahn_cpu_attacks_54

entry   bahn_cpu_attacks_foe_attacks
    .4byte  bahn_cpu_attacks_foe_attacks_0, bahn_cpu_attacks_foe_attacks_1
    .4byte  bahn_cpu_attacks_foe_attacks_2, bahn_cpu_attacks_foe_attacks_3
    .4byte  bahn_cpu_attacks_foe_attacks_4, bahn_cpu_attacks_foe_attacks_5
    .4byte  bahn_cpu_attacks_foe_attacks_6

entry   bahn_cpu_attacks_crouching
    .4byte  bahn_cpu_attacks_crouching_0, bahn_cpu_attacks_crouching_1, bahn_cpu_attacks_crouching_2
    .4byte  bahn_cpu_attacks_crouching_3

entry   bahn_cpu_attacks_foe_down
    .4byte  bahn_cpu_attacks_foe_down_0, bahn_cpu_attacks_foe_down_1

entry   bahn_cpu_attacks_foe_behind
    .4byte  bahn_cpu_attacks_foe_behind_0, bahn_cpu_attacks_foe_behind_1, bahn_cpu_attacks_foe_behind_2
    .4byte  bahn_cpu_attacks_foe_behind_3, bahn_cpu_attacks_foe_behind_4

entry   bahn_cpu_throws
    .4byte  bahn_cpu_throws_0, bahn_cpu_throws_1, bahn_cpu_throws_2, bahn_cpu_throws_3
    .4byte  bahn_cpu_throws_4

entry   bahn_cpu_throws_foe_crouches
    .4byte  bahn_cpu_throws_foe_crouches_0

entry   bahn_cpu_back_throws
    .4byte  bahn_cpu_back_throws_0

entry   bahn_cpu_back_throws_crouches
    .4byte  bahn_cpu_back_throws_crouches_0

entry   raxel_cpu_attacks
    .4byte  raxel_cpu_attacks_0, raxel_cpu_attacks_1, raxel_cpu_attacks_2, raxel_cpu_attacks_3
    .4byte  raxel_cpu_attacks_4, raxel_cpu_attacks_5, raxel_cpu_attacks_6, raxel_cpu_attacks_7
    .4byte  raxel_cpu_attacks_8, raxel_cpu_attacks_9, raxel_cpu_attacks_10, raxel_cpu_attacks_11
    .4byte  raxel_cpu_attacks_12, raxel_cpu_attacks_13, raxel_cpu_attacks_14, raxel_cpu_attacks_15
    .4byte  raxel_cpu_attacks_16, raxel_cpu_attacks_17, raxel_cpu_attacks_18, raxel_cpu_attacks_19
    .4byte  raxel_cpu_attacks_20, raxel_cpu_attacks_21, raxel_cpu_attacks_22, raxel_cpu_attacks_23
    .4byte  raxel_cpu_attacks_24, raxel_cpu_attacks_25, raxel_cpu_attacks_26, raxel_cpu_attacks_27
    .4byte  raxel_cpu_attacks_28, raxel_cpu_attacks_29, raxel_cpu_attacks_30, raxel_cpu_attacks_31
    .4byte  raxel_cpu_attacks_32, raxel_cpu_attacks_33, raxel_cpu_attacks_34, raxel_cpu_attacks_35
    .4byte  raxel_cpu_attacks_36, raxel_cpu_attacks_37, raxel_cpu_attacks_38, raxel_cpu_attacks_39
    .4byte  raxel_cpu_attacks_40, raxel_cpu_attacks_41, raxel_cpu_attacks_42, raxel_cpu_attacks_43
    .4byte  raxel_cpu_attacks_44, raxel_cpu_attacks_45, raxel_cpu_attacks_46, raxel_cpu_attacks_47
    .4byte  raxel_cpu_attacks_48, raxel_cpu_attacks_49, raxel_cpu_attacks_50, raxel_cpu_attacks_51
    .4byte  raxel_cpu_attacks_52, raxel_cpu_attacks_53, raxel_cpu_attacks_54, raxel_cpu_attacks_55

entry   raxel_cpu_attacks_foe_attacks
    .4byte  raxel_cpu_attacks_foe_attacks_0, raxel_cpu_attacks_foe_attacks_1
    .4byte  raxel_cpu_attacks_foe_attacks_2, raxel_cpu_attacks_foe_attacks_3
    .4byte  raxel_cpu_attacks_foe_attacks_4, raxel_cpu_attacks_foe_attacks_5
    .4byte  raxel_cpu_attacks_foe_attacks_6

entry   raxel_cpu_attacks_crouching
    .4byte  raxel_cpu_attacks_crouching_0, raxel_cpu_attacks_crouching_1, raxel_cpu_attacks_crouching_2

entry   raxel_cpu_attacks_foe_down
    .4byte  raxel_cpu_attacks_foe_down_0

entry   raxel_cpu_attacks_foe_behind
    .4byte  raxel_cpu_attacks_foe_behind_0, raxel_cpu_attacks_foe_behind_1
    .4byte  raxel_cpu_attacks_foe_behind_2, raxel_cpu_attacks_foe_behind_3
    .4byte  raxel_cpu_attacks_foe_behind_4, raxel_cpu_attacks_foe_behind_5

entry   raxel_cpu_throws
    .4byte  raxel_cpu_throws_0, raxel_cpu_throws_1, raxel_cpu_throws_2, raxel_cpu_throws_3
    .4byte  raxel_cpu_throws_4, raxel_cpu_throws_5, raxel_cpu_throws_6

entry   raxel_cpu_throws_foe_crouches
    .4byte  raxel_cpu_throws_foe_crouches_0

entry   raxel_cpu_back_throws
    .4byte  raxel_cpu_back_throws_0

entry   raxel_cpu_back_throws_crouches
    .4byte  raxel_cpu_back_throws_crouches_0

entry   tokio_cpu_attacks
    .4byte  tokio_cpu_attacks_0, tokio_cpu_attacks_1, tokio_cpu_attacks_2, tokio_cpu_attacks_3
    .4byte  tokio_cpu_attacks_4, tokio_cpu_attacks_5, tokio_cpu_attacks_6, tokio_cpu_attacks_7
    .4byte  tokio_cpu_attacks_8, tokio_cpu_attacks_9, tokio_cpu_attacks_10, tokio_cpu_attacks_11
    .4byte  tokio_cpu_attacks_12, tokio_cpu_attacks_13, tokio_cpu_attacks_14, tokio_cpu_attacks_15
    .4byte  tokio_cpu_attacks_16, tokio_cpu_attacks_17, tokio_cpu_attacks_18, tokio_cpu_attacks_19
    .4byte  tokio_cpu_attacks_20, tokio_cpu_attacks_21, tokio_cpu_attacks_22, tokio_cpu_attacks_23
    .4byte  tokio_cpu_attacks_24, tokio_cpu_attacks_25, tokio_cpu_attacks_26, tokio_cpu_attacks_27
    .4byte  tokio_cpu_attacks_28, tokio_cpu_attacks_29, tokio_cpu_attacks_30, tokio_cpu_attacks_31
    .4byte  tokio_cpu_attacks_32, tokio_cpu_attacks_33, tokio_cpu_attacks_34, tokio_cpu_attacks_35
    .4byte  tokio_cpu_attacks_36, tokio_cpu_attacks_37, tokio_cpu_attacks_38, tokio_cpu_attacks_39
    .4byte  tokio_cpu_attacks_40, tokio_cpu_attacks_41, tokio_cpu_attacks_42, tokio_cpu_attacks_43
    .4byte  tokio_cpu_attacks_44, tokio_cpu_attacks_45, tokio_cpu_attacks_46, tokio_cpu_attacks_47
    .4byte  tokio_cpu_attacks_48, tokio_cpu_attacks_49, tokio_cpu_attacks_50, tokio_cpu_attacks_51
    .4byte  tokio_cpu_attacks_52, tokio_cpu_attacks_53, tokio_cpu_attacks_54, tokio_cpu_attacks_55
    .4byte  tokio_cpu_attacks_56, tokio_cpu_attacks_57, tokio_cpu_attacks_58, tokio_cpu_attacks_59
    .4byte  tokio_cpu_attacks_60, tokio_cpu_attacks_61, tokio_cpu_attacks_62, tokio_cpu_attacks_63
    .4byte  tokio_cpu_attacks_64, tokio_cpu_attacks_65, tokio_cpu_attacks_66, tokio_cpu_attacks_67
    .4byte  tokio_cpu_attacks_68, tokio_cpu_attacks_69, tokio_cpu_attacks_70, tokio_cpu_attacks_71
    .4byte  tokio_cpu_attacks_72, tokio_cpu_attacks_73, tokio_cpu_attacks_74, tokio_cpu_attacks_75

entry   tokio_cpu_attacks_foe_attacks
    .4byte  tokio_cpu_attacks_foe_attacks_0, tokio_cpu_attacks_foe_attacks_1
    .4byte  tokio_cpu_attacks_foe_attacks_2, tokio_cpu_attacks_foe_attacks_3
    .4byte  tokio_cpu_attacks_foe_attacks_4, tokio_cpu_attacks_foe_attacks_5
    .4byte  tokio_cpu_attacks_foe_attacks_6, tokio_cpu_attacks_foe_attacks_7
    .4byte  tokio_cpu_attacks_foe_attacks_8

entry   tokio_cpu_attacks_crouching
    .4byte  tokio_cpu_attacks_crouching_0, tokio_cpu_attacks_crouching_1, tokio_cpu_attacks_crouching_2
    .4byte  tokio_cpu_attacks_crouching_3, tokio_cpu_attacks_crouching_4, tokio_cpu_attacks_crouching_5
    .4byte  tokio_cpu_attacks_crouching_6, tokio_cpu_attacks_crouching_7, tokio_cpu_attacks_crouching_8
    .4byte  tokio_cpu_attacks_crouching_9, tokio_cpu_attacks_crouching_10
    .4byte  tokio_cpu_attacks_crouching_11, tokio_cpu_attacks_crouching_12
    .4byte  tokio_cpu_attacks_crouching_13, tokio_cpu_attacks_crouching_14
    .4byte  tokio_cpu_attacks_crouching_15, tokio_cpu_attacks_crouching_16
    .4byte  tokio_cpu_attacks_crouching_17, tokio_cpu_attacks_crouching_18
    .4byte  tokio_cpu_attacks_crouching_19, tokio_cpu_attacks_crouching_20
    .4byte  tokio_cpu_attacks_crouching_21, tokio_cpu_attacks_crouching_22

entry   tokio_cpu_attacks_foe_down
    .4byte  tokio_cpu_attacks_foe_down_0

entry   tokio_cpu_attacks_foe_behind
    .4byte  tokio_cpu_attacks_foe_behind_0, tokio_cpu_attacks_foe_behind_1
    .4byte  tokio_cpu_attacks_foe_behind_2, tokio_cpu_attacks_foe_behind_3
    .4byte  tokio_cpu_attacks_foe_behind_4, tokio_cpu_attacks_foe_behind_5
    .4byte  tokio_cpu_attacks_foe_behind_6, tokio_cpu_attacks_foe_behind_7
    .4byte  tokio_cpu_attacks_foe_behind_8, tokio_cpu_attacks_foe_behind_9
    .4byte  tokio_cpu_attacks_foe_behind_10, tokio_cpu_attacks_foe_behind_11
    .4byte  tokio_cpu_attacks_foe_behind_12, tokio_cpu_attacks_foe_behind_13
    .4byte  tokio_cpu_attacks_foe_behind_14, tokio_cpu_attacks_foe_behind_15
    .4byte  tokio_cpu_attacks_foe_behind_16, tokio_cpu_attacks_foe_behind_17
    .4byte  tokio_cpu_attacks_foe_behind_18, tokio_cpu_attacks_foe_behind_19
    .4byte  tokio_cpu_attacks_foe_behind_20, tokio_cpu_attacks_foe_behind_21
    .4byte  tokio_cpu_attacks_foe_behind_22, tokio_cpu_attacks_foe_behind_23

entry   tokio_cpu_throws
    .4byte  tokio_cpu_throws_0, tokio_cpu_throws_1, tokio_cpu_throws_2, tokio_cpu_throws_3
    .4byte  tokio_cpu_throws_4, tokio_cpu_throws_5, tokio_cpu_throws_6

entry   tokio_cpu_throws_foe_crouches
    .4byte  tokio_cpu_throws_foe_crouches_0

entry   tokio_cpu_back_throws
    .4byte  tokio_cpu_back_throws_0

entry   tokio_cpu_back_throws_crouches
    .4byte  tokio_cpu_back_throws_crouches_0

entry   sanman_cpu_attacks
    .4byte  sanman_cpu_attacks_0, sanman_cpu_attacks_1, sanman_cpu_attacks_2, sanman_cpu_attacks_3
    .4byte  sanman_cpu_attacks_4, sanman_cpu_attacks_5, sanman_cpu_attacks_6, sanman_cpu_attacks_7
    .4byte  sanman_cpu_attacks_8, sanman_cpu_attacks_9, sanman_cpu_attacks_10, sanman_cpu_attacks_11
    .4byte  sanman_cpu_attacks_12, sanman_cpu_attacks_13, sanman_cpu_attacks_14, sanman_cpu_attacks_15
    .4byte  sanman_cpu_attacks_16, sanman_cpu_attacks_17, sanman_cpu_attacks_18, sanman_cpu_attacks_19
    .4byte  sanman_cpu_attacks_20, sanman_cpu_attacks_21, sanman_cpu_attacks_22, sanman_cpu_attacks_23
    .4byte  sanman_cpu_attacks_24, sanman_cpu_attacks_25, sanman_cpu_attacks_26, sanman_cpu_attacks_27
    .4byte  sanman_cpu_attacks_28, sanman_cpu_attacks_29, sanman_cpu_attacks_30, sanman_cpu_attacks_31
    .4byte  sanman_cpu_attacks_32, sanman_cpu_attacks_33, sanman_cpu_attacks_34, sanman_cpu_attacks_35
    .4byte  sanman_cpu_attacks_36, sanman_cpu_attacks_37, sanman_cpu_attacks_38

entry   sanman_cpu_attacks_foe_attacks
    .4byte  sanman_cpu_attacks_foe_attacks_0, sanman_cpu_attacks_foe_attacks_1
    .4byte  sanman_cpu_attacks_foe_attacks_2, sanman_cpu_attacks_foe_attacks_3
    .4byte  sanman_cpu_attacks_foe_attacks_4, sanman_cpu_attacks_foe_attacks_5
    .4byte  sanman_cpu_attacks_foe_attacks_6, sanman_cpu_attacks_foe_attacks_7
    .4byte  sanman_cpu_attacks_foe_attacks_8, sanman_cpu_attacks_foe_attacks_9
    .4byte  sanman_cpu_attacks_foe_attacks_10

entry   sanman_cpu_attacks_crouching
    .4byte  sanman_cpu_attacks_crouching_0, sanman_cpu_attacks_crouching_1
    .4byte  sanman_cpu_attacks_crouching_2, sanman_cpu_attacks_crouching_3
    .4byte  sanman_cpu_attacks_crouching_4

entry   sanman_cpu_attacks_foe_down
    .4byte  sanman_cpu_attacks_foe_down_0

entry   sanman_cpu_attacks_foe_behind
    .4byte  sanman_cpu_attacks_foe_behind_0, sanman_cpu_attacks_foe_behind_1
    .4byte  sanman_cpu_attacks_foe_behind_2, sanman_cpu_attacks_foe_behind_3
    .4byte  sanman_cpu_attacks_foe_behind_4

entry   sanman_cpu_throws
    .4byte  sanman_cpu_throws_0, sanman_cpu_throws_1, sanman_cpu_throws_2, sanman_cpu_throws_3
    .4byte  sanman_cpu_throws_4, sanman_cpu_throws_5, sanman_cpu_throws_6, sanman_cpu_throws_7
    .4byte  sanman_cpu_throws_8, sanman_cpu_throws_9, sanman_cpu_throws_10, sanman_cpu_throws_11
    .4byte  sanman_cpu_throws_12, sanman_cpu_throws_13, sanman_cpu_throws_14, sanman_cpu_throws_15
    .4byte  sanman_cpu_throws_16, sanman_cpu_throws_17, sanman_cpu_throws_18, sanman_cpu_throws_19
    .4byte  sanman_cpu_throws_20, sanman_cpu_throws_21, sanman_cpu_throws_22, sanman_cpu_throws_23
    .4byte  sanman_cpu_throws_24, sanman_cpu_throws_25, sanman_cpu_throws_26, sanman_cpu_throws_27
    .4byte  sanman_cpu_throws_28, sanman_cpu_throws_29, sanman_cpu_throws_30, sanman_cpu_throws_31
    .4byte  sanman_cpu_throws_32, sanman_cpu_throws_33, sanman_cpu_throws_34, sanman_cpu_throws_35
    .4byte  sanman_cpu_throws_36, sanman_cpu_throws_37, sanman_cpu_throws_38, sanman_cpu_throws_39
    .4byte  sanman_cpu_throws_40, sanman_cpu_throws_41, sanman_cpu_throws_42, sanman_cpu_throws_43
    .4byte  sanman_cpu_throws_44, sanman_cpu_throws_45, sanman_cpu_throws_46, sanman_cpu_throws_47
    .4byte  sanman_cpu_throws_48, sanman_cpu_throws_49, sanman_cpu_throws_50, sanman_cpu_throws_51
    .4byte  sanman_cpu_throws_52, sanman_cpu_throws_53, sanman_cpu_throws_54, sanman_cpu_throws_55
    .4byte  sanman_cpu_throws_56, sanman_cpu_throws_57, sanman_cpu_throws_58, sanman_cpu_throws_59
    .4byte  sanman_cpu_throws_60, sanman_cpu_throws_61, sanman_cpu_throws_62, sanman_cpu_throws_63
    .4byte  sanman_cpu_throws_64, sanman_cpu_throws_65

entry   sanman_cpu_throws_foe_crouches
    .4byte  sanman_cpu_throws_foe_crouches_0

entry   sanman_cpu_back_throws
    .4byte  sanman_cpu_back_throws_0

entry   sanman_cpu_back_throws_crouches
    .4byte  sanman_cpu_back_throws_crouches_0

entry   jane_cpu_attacks
    .4byte  jane_cpu_attacks_0, jane_cpu_attacks_1, jane_cpu_attacks_2, jane_cpu_attacks_3
    .4byte  jane_cpu_attacks_4, jane_cpu_attacks_5, jane_cpu_attacks_6, jane_cpu_attacks_7
    .4byte  jane_cpu_attacks_8, jane_cpu_attacks_9, jane_cpu_attacks_10, jane_cpu_attacks_11
    .4byte  jane_cpu_attacks_12, jane_cpu_attacks_13, jane_cpu_attacks_14, jane_cpu_attacks_15
    .4byte  jane_cpu_attacks_16, jane_cpu_attacks_17, jane_cpu_attacks_18, jane_cpu_attacks_19
    .4byte  jane_cpu_attacks_20, jane_cpu_attacks_21, jane_cpu_attacks_22, jane_cpu_attacks_23
    .4byte  jane_cpu_attacks_24, jane_cpu_attacks_25, jane_cpu_attacks_26, jane_cpu_attacks_27
    .4byte  jane_cpu_attacks_28, jane_cpu_attacks_29, jane_cpu_attacks_30, jane_cpu_attacks_31
    .4byte  jane_cpu_attacks_32, jane_cpu_attacks_33, jane_cpu_attacks_34, jane_cpu_attacks_35
    .4byte  jane_cpu_attacks_36, jane_cpu_attacks_37, jane_cpu_attacks_38

entry   jane_cpu_attacks_foe_attacks
    .4byte  jane_cpu_attacks_foe_attacks_0, jane_cpu_attacks_foe_attacks_1
    .4byte  jane_cpu_attacks_foe_attacks_2, jane_cpu_attacks_foe_attacks_3
    .4byte  jane_cpu_attacks_foe_attacks_4, jane_cpu_attacks_foe_attacks_5
    .4byte  jane_cpu_attacks_foe_attacks_6, jane_cpu_attacks_foe_attacks_7
    .4byte  jane_cpu_attacks_foe_attacks_8, jane_cpu_attacks_foe_attacks_9
    .4byte  jane_cpu_attacks_foe_attacks_10, jane_cpu_attacks_foe_attacks_11
    .4byte  jane_cpu_attacks_foe_attacks_12, jane_cpu_attacks_foe_attacks_13

entry   jane_cpu_attacks_crouching
    .4byte  jane_cpu_attacks_crouching_0, jane_cpu_attacks_crouching_1, jane_cpu_attacks_crouching_2
    .4byte  jane_cpu_attacks_crouching_3, jane_cpu_attacks_crouching_4, jane_cpu_attacks_crouching_5
    .4byte  jane_cpu_attacks_crouching_6, jane_cpu_attacks_crouching_7, jane_cpu_attacks_crouching_8
    .4byte  jane_cpu_attacks_crouching_9, jane_cpu_attacks_crouching_10, jane_cpu_attacks_crouching_11
    .4byte  jane_cpu_attacks_crouching_12, jane_cpu_attacks_crouching_13

entry   jane_cpu_attacks_foe_down
    .4byte  jane_cpu_attacks_foe_down_0, jane_cpu_attacks_foe_down_1

entry   jane_cpu_attacks_foe_behind
    .4byte  jane_cpu_attacks_foe_behind_0, jane_cpu_attacks_foe_behind_1, jane_cpu_attacks_foe_behind_2
    .4byte  jane_cpu_attacks_foe_behind_3, jane_cpu_attacks_foe_behind_4, jane_cpu_attacks_foe_behind_5

entry   jane_cpu_throws
    .4byte  jane_cpu_throws_0, jane_cpu_throws_1, jane_cpu_throws_2, jane_cpu_throws_3
    .4byte  jane_cpu_throws_4, jane_cpu_throws_5, jane_cpu_throws_6, jane_cpu_throws_7
    .4byte  jane_cpu_throws_8

entry   jane_cpu_throws_foe_crouches
    .4byte  jane_cpu_throws_foe_crouches_0

entry   jane_cpu_back_throws
    .4byte  jane_cpu_back_throws_0, jane_cpu_back_throws_1

entry   jane_cpu_back_throws_crouches
    .4byte  jane_cpu_back_throws_crouches_0

entry   honey_cpu_attacks
    .4byte  honey_cpu_attacks_0, honey_cpu_attacks_1, honey_cpu_attacks_2, honey_cpu_attacks_3
    .4byte  honey_cpu_attacks_4, honey_cpu_attacks_5, honey_cpu_attacks_6, honey_cpu_attacks_7
    .4byte  honey_cpu_attacks_8, honey_cpu_attacks_9, honey_cpu_attacks_10, honey_cpu_attacks_11
    .4byte  honey_cpu_attacks_12, honey_cpu_attacks_13, honey_cpu_attacks_14, honey_cpu_attacks_15
    .4byte  honey_cpu_attacks_16, honey_cpu_attacks_17, honey_cpu_attacks_18, honey_cpu_attacks_19
    .4byte  honey_cpu_attacks_20, honey_cpu_attacks_21, honey_cpu_attacks_22, honey_cpu_attacks_23
    .4byte  honey_cpu_attacks_24, honey_cpu_attacks_25, honey_cpu_attacks_26, honey_cpu_attacks_27
    .4byte  honey_cpu_attacks_28, honey_cpu_attacks_29, honey_cpu_attacks_30, honey_cpu_attacks_31
    .4byte  honey_cpu_attacks_32, honey_cpu_attacks_33, honey_cpu_attacks_34, honey_cpu_attacks_35
    .4byte  honey_cpu_attacks_36, honey_cpu_attacks_37, honey_cpu_attacks_38, honey_cpu_attacks_39
    .4byte  honey_cpu_attacks_40, honey_cpu_attacks_41, honey_cpu_attacks_42, honey_cpu_attacks_43
    .4byte  honey_cpu_attacks_44, honey_cpu_attacks_45, honey_cpu_attacks_46, honey_cpu_attacks_47
    .4byte  honey_cpu_attacks_48, honey_cpu_attacks_49, honey_cpu_attacks_50, honey_cpu_attacks_51
    .4byte  honey_cpu_attacks_52, honey_cpu_attacks_53, honey_cpu_attacks_54, honey_cpu_attacks_55
    .4byte  honey_cpu_attacks_56, honey_cpu_attacks_57, honey_cpu_attacks_58, honey_cpu_attacks_59
    .4byte  honey_cpu_attacks_60

entry   honey_cpu_attacks_foe_attacks
    .4byte  honey_cpu_attacks_foe_attacks_0, honey_cpu_attacks_foe_attacks_1
    .4byte  honey_cpu_attacks_foe_attacks_2, honey_cpu_attacks_foe_attacks_3
    .4byte  honey_cpu_attacks_foe_attacks_4, honey_cpu_attacks_foe_attacks_5
    .4byte  honey_cpu_attacks_foe_attacks_6, honey_cpu_attacks_foe_attacks_7
    .4byte  honey_cpu_attacks_foe_attacks_8, honey_cpu_attacks_foe_attacks_9
    .4byte  honey_cpu_attacks_foe_attacks_10, honey_cpu_attacks_foe_attacks_11

entry   honey_cpu_attacks_crouching
    .4byte  honey_cpu_attacks_crouching_0, honey_cpu_attacks_crouching_1, honey_cpu_attacks_crouching_2
    .4byte  honey_cpu_attacks_crouching_3, honey_cpu_attacks_crouching_4, honey_cpu_attacks_crouching_5
    .4byte  honey_cpu_attacks_crouching_6, honey_cpu_attacks_crouching_7, honey_cpu_attacks_crouching_8
    .4byte  honey_cpu_attacks_crouching_9, honey_cpu_attacks_crouching_10
    .4byte  honey_cpu_attacks_crouching_11

entry   honey_cpu_attacks_foe_down
    .4byte  honey_cpu_attacks_foe_down_0, honey_cpu_attacks_foe_down_1, honey_cpu_attacks_foe_down_2
    .4byte  honey_cpu_attacks_foe_down_3, honey_cpu_attacks_foe_down_4, honey_cpu_attacks_foe_down_5

entry   honey_cpu_attacks_foe_behind
    .4byte  honey_cpu_attacks_foe_behind_0, honey_cpu_attacks_foe_behind_1
    .4byte  honey_cpu_attacks_foe_behind_2, honey_cpu_attacks_foe_behind_3
    .4byte  honey_cpu_attacks_foe_behind_4, honey_cpu_attacks_foe_behind_5
    .4byte  honey_cpu_attacks_foe_behind_6

entry   honey_cpu_throws
    .4byte  honey_cpu_throws_0, honey_cpu_throws_1, honey_cpu_throws_2, honey_cpu_throws_3
    .4byte  honey_cpu_throws_4, honey_cpu_throws_5

entry   honey_cpu_throws_foe_crouches
    .4byte  honey_cpu_throws_foe_crouches_0

entry   honey_cpu_back_throws
    .4byte  honey_cpu_back_throws_0, honey_cpu_back_throws_1

entry   honey_cpu_back_throws_crouches
    .4byte  honey_cpu_back_throws_crouches_0

entry   picky_cpu_attacks
    .4byte  picky_cpu_attacks_0, picky_cpu_attacks_1, picky_cpu_attacks_2, picky_cpu_attacks_3
    .4byte  picky_cpu_attacks_4, picky_cpu_attacks_5, picky_cpu_attacks_6, picky_cpu_attacks_7
    .4byte  picky_cpu_attacks_8, picky_cpu_attacks_9, picky_cpu_attacks_10, picky_cpu_attacks_11
    .4byte  picky_cpu_attacks_12, picky_cpu_attacks_13, picky_cpu_attacks_14, picky_cpu_attacks_15
    .4byte  picky_cpu_attacks_16, picky_cpu_attacks_17, picky_cpu_attacks_18, picky_cpu_attacks_19
    .4byte  picky_cpu_attacks_20, picky_cpu_attacks_21, picky_cpu_attacks_22, picky_cpu_attacks_23
    .4byte  picky_cpu_attacks_24, picky_cpu_attacks_25, picky_cpu_attacks_26, picky_cpu_attacks_27
    .4byte  picky_cpu_attacks_28, picky_cpu_attacks_29, picky_cpu_attacks_30, picky_cpu_attacks_31
    .4byte  picky_cpu_attacks_32, picky_cpu_attacks_33, picky_cpu_attacks_34, picky_cpu_attacks_35
    .4byte  picky_cpu_attacks_36, picky_cpu_attacks_37, picky_cpu_attacks_38, picky_cpu_attacks_39
    .4byte  picky_cpu_attacks_40, picky_cpu_attacks_41, picky_cpu_attacks_42, picky_cpu_attacks_43
    .4byte  picky_cpu_attacks_44, picky_cpu_attacks_45, picky_cpu_attacks_46, picky_cpu_attacks_47
    .4byte  picky_cpu_attacks_48, picky_cpu_attacks_49, picky_cpu_attacks_50, picky_cpu_attacks_51
    .4byte  picky_cpu_attacks_52, picky_cpu_attacks_53, picky_cpu_attacks_54, picky_cpu_attacks_55
    .4byte  picky_cpu_attacks_56, picky_cpu_attacks_57, picky_cpu_attacks_58, picky_cpu_attacks_59
    .4byte  picky_cpu_attacks_60, picky_cpu_attacks_61, picky_cpu_attacks_62

entry   picky_cpu_attacks_foe_attacks
    .4byte  picky_cpu_attacks_foe_attacks_0, picky_cpu_attacks_foe_attacks_1
    .4byte  picky_cpu_attacks_foe_attacks_2, picky_cpu_attacks_foe_attacks_3
    .4byte  picky_cpu_attacks_foe_attacks_4, picky_cpu_attacks_foe_attacks_5
    .4byte  picky_cpu_attacks_foe_attacks_6, picky_cpu_attacks_foe_attacks_7
    .4byte  picky_cpu_attacks_foe_attacks_8, picky_cpu_attacks_foe_attacks_9
    .4byte  picky_cpu_attacks_foe_attacks_10, picky_cpu_attacks_foe_attacks_11
    .4byte  picky_cpu_attacks_foe_attacks_12, picky_cpu_attacks_foe_attacks_13
    .4byte  picky_cpu_attacks_foe_attacks_14, picky_cpu_attacks_foe_attacks_15

entry   picky_cpu_attacks_crouching
    .4byte  picky_cpu_attacks_crouching_0, picky_cpu_attacks_crouching_1, picky_cpu_attacks_crouching_2
    .4byte  picky_cpu_attacks_crouching_3, picky_cpu_attacks_crouching_4, picky_cpu_attacks_crouching_5
    .4byte  picky_cpu_attacks_crouching_6, picky_cpu_attacks_crouching_7, picky_cpu_attacks_crouching_8

entry   picky_cpu_attacks_foe_down
    .4byte  picky_cpu_attacks_foe_down_0, picky_cpu_attacks_foe_down_1, picky_cpu_attacks_foe_down_2
    .4byte  picky_cpu_attacks_foe_down_3

entry   picky_cpu_attacks_foe_behind
    .4byte  picky_cpu_attacks_foe_behind_0, picky_cpu_attacks_foe_behind_1
    .4byte  picky_cpu_attacks_foe_behind_2, picky_cpu_attacks_foe_behind_3
    .4byte  picky_cpu_attacks_foe_behind_4, picky_cpu_attacks_foe_behind_5

entry   picky_cpu_throws
    .4byte  picky_cpu_throws_0, picky_cpu_throws_1, picky_cpu_throws_2, picky_cpu_throws_3
    .4byte  picky_cpu_throws_4

entry   picky_cpu_throws_foe_crouches
    .4byte  picky_cpu_throws_foe_crouches_0

entry   picky_cpu_back_throws
    .4byte  picky_cpu_back_throws_0

entry   picky_cpu_back_throws_crouches
    .4byte  picky_cpu_back_throws_crouches_0

entry   mahler_cpu_attacks
    .4byte  mahler_cpu_attacks_0, mahler_cpu_attacks_1, mahler_cpu_attacks_2, mahler_cpu_attacks_3
    .4byte  mahler_cpu_attacks_4, mahler_cpu_attacks_5, mahler_cpu_attacks_6, mahler_cpu_attacks_7
    .4byte  mahler_cpu_attacks_8, mahler_cpu_attacks_9, mahler_cpu_attacks_10, mahler_cpu_attacks_11
    .4byte  mahler_cpu_attacks_12, mahler_cpu_attacks_13, mahler_cpu_attacks_14, mahler_cpu_attacks_15
    .4byte  mahler_cpu_attacks_16, mahler_cpu_attacks_17, mahler_cpu_attacks_18, mahler_cpu_attacks_19
    .4byte  mahler_cpu_attacks_20, mahler_cpu_attacks_21, mahler_cpu_attacks_22, mahler_cpu_attacks_23
    .4byte  mahler_cpu_attacks_24, mahler_cpu_attacks_25, mahler_cpu_attacks_26, mahler_cpu_attacks_27
    .4byte  mahler_cpu_attacks_28, mahler_cpu_attacks_29, mahler_cpu_attacks_30, mahler_cpu_attacks_31
    .4byte  mahler_cpu_attacks_32, mahler_cpu_attacks_33, mahler_cpu_attacks_34, mahler_cpu_attacks_35
    .4byte  mahler_cpu_attacks_36, mahler_cpu_attacks_37, mahler_cpu_attacks_38, mahler_cpu_attacks_39
    .4byte  mahler_cpu_attacks_40, mahler_cpu_attacks_41, mahler_cpu_attacks_42

entry   mahler_cpu_attacks_foe_attacks
    .4byte  mahler_cpu_attacks_foe_attacks_0, mahler_cpu_attacks_foe_attacks_1
    .4byte  mahler_cpu_attacks_foe_attacks_2, mahler_cpu_attacks_foe_attacks_3
    .4byte  mahler_cpu_attacks_foe_attacks_4, mahler_cpu_attacks_foe_attacks_5
    .4byte  mahler_cpu_attacks_foe_attacks_6, mahler_cpu_attacks_foe_attacks_7
    .4byte  mahler_cpu_attacks_foe_attacks_8, mahler_cpu_attacks_foe_attacks_9
    .4byte  mahler_cpu_attacks_foe_attacks_10, mahler_cpu_attacks_foe_attacks_11
    .4byte  mahler_cpu_attacks_foe_attacks_12, mahler_cpu_attacks_foe_attacks_13
    .4byte  mahler_cpu_attacks_foe_attacks_14, mahler_cpu_attacks_foe_attacks_15
    .4byte  mahler_cpu_attacks_foe_attacks_16, mahler_cpu_attacks_foe_attacks_17
    .4byte  mahler_cpu_attacks_foe_attacks_18

entry   mahler_cpu_attacks_crouching
    .4byte  mahler_cpu_attacks_crouching_0, mahler_cpu_attacks_crouching_1
    .4byte  mahler_cpu_attacks_crouching_2, mahler_cpu_attacks_crouching_3
    .4byte  mahler_cpu_attacks_crouching_4, mahler_cpu_attacks_crouching_5
    .4byte  mahler_cpu_attacks_crouching_6

entry   mahler_cpu_attacks_foe_down
    .4byte  mahler_cpu_attacks_foe_down_0

entry   mahler_cpu_attacks_foe_behind
    .4byte  mahler_cpu_attacks_foe_behind_0, mahler_cpu_attacks_foe_behind_1
    .4byte  mahler_cpu_attacks_foe_behind_2, mahler_cpu_attacks_foe_behind_3
    .4byte  mahler_cpu_attacks_foe_behind_4, mahler_cpu_attacks_foe_behind_5

entry   mahler_cpu_throws
    .4byte  mahler_cpu_throws_0, mahler_cpu_throws_1, mahler_cpu_throws_2, mahler_cpu_throws_3
    .4byte  mahler_cpu_throws_4, mahler_cpu_throws_5, mahler_cpu_throws_6, mahler_cpu_throws_7
    .4byte  mahler_cpu_throws_8, mahler_cpu_throws_9, mahler_cpu_throws_10, mahler_cpu_throws_11

entry   mahler_cpu_throws_foe_crouches
    .4byte  mahler_cpu_throws_foe_crouches_0

entry   mahler_cpu_back_throws
    .4byte  mahler_cpu_back_throws_0, mahler_cpu_back_throws_1

entry   mahler_cpu_back_throws_crouches
    .4byte  mahler_cpu_back_throws_crouches_0

entry   bm_cpu_attacks
    .4byte  bm_cpu_attacks_0, bm_cpu_attacks_1, bm_cpu_attacks_2, bm_cpu_attacks_3, bm_cpu_attacks_4
    .4byte  bm_cpu_attacks_5, bm_cpu_attacks_6, bm_cpu_attacks_7, bm_cpu_attacks_8, bm_cpu_attacks_9
    .4byte  bm_cpu_attacks_10, bm_cpu_attacks_11, bm_cpu_attacks_12, bm_cpu_attacks_13
    .4byte  bm_cpu_attacks_14, bm_cpu_attacks_15, bm_cpu_attacks_16, bm_cpu_attacks_17
    .4byte  bm_cpu_attacks_18, bm_cpu_attacks_19, bm_cpu_attacks_20, bm_cpu_attacks_21

entry   bm_cpu_attacks_foe_attacks
    .4byte  bm_cpu_attacks_foe_attacks_0, bm_cpu_attacks_foe_attacks_1, bm_cpu_attacks_foe_attacks_2
    .4byte  bm_cpu_attacks_foe_attacks_3, bm_cpu_attacks_foe_attacks_4, bm_cpu_attacks_foe_attacks_5
    .4byte  bm_cpu_attacks_foe_attacks_6, bm_cpu_attacks_foe_attacks_7, bm_cpu_attacks_foe_attacks_8
    .4byte  bm_cpu_attacks_foe_attacks_9, bm_cpu_attacks_foe_attacks_10, bm_cpu_attacks_foe_attacks_11
    .4byte  bm_cpu_attacks_foe_attacks_12, bm_cpu_attacks_foe_attacks_13, bm_cpu_attacks_foe_attacks_14
    .4byte  bm_cpu_attacks_foe_attacks_15, bm_cpu_attacks_foe_attacks_16, bm_cpu_attacks_foe_attacks_17
    .4byte  bm_cpu_attacks_foe_attacks_18

entry   bm_cpu_attacks_crouching
    .4byte  bm_cpu_attacks_crouching_0, bm_cpu_attacks_crouching_1, bm_cpu_attacks_crouching_2
    .4byte  bm_cpu_attacks_crouching_3, bm_cpu_attacks_crouching_4, bm_cpu_attacks_crouching_5
    .4byte  bm_cpu_attacks_crouching_6, bm_cpu_attacks_crouching_7, bm_cpu_attacks_crouching_8
    .4byte  bm_cpu_attacks_crouching_9, bm_cpu_attacks_crouching_10, bm_cpu_attacks_crouching_11

entry   bm_cpu_attacks_foe_down
    .4byte  bm_cpu_attacks_foe_down_0

entry   bm_cpu_attacks_foe_behind
    .4byte  bm_cpu_attacks_foe_behind_0, bm_cpu_attacks_foe_behind_1, bm_cpu_attacks_foe_behind_2
    .4byte  bm_cpu_attacks_foe_behind_3, bm_cpu_attacks_foe_behind_4, bm_cpu_attacks_foe_behind_5
    .4byte  bm_cpu_attacks_foe_behind_6

entry   bm_cpu_throws
    .4byte  bm_cpu_throws_0, bm_cpu_throws_1, bm_cpu_throws_2, bm_cpu_throws_3

entry   bm_cpu_throws_foe_crouches
    .4byte  bm_cpu_throws_foe_crouches_0

entry   bm_cpu_back_throws
    .4byte  bm_cpu_back_throws_0

entry   bm_cpu_back_throws_crouches
    .4byte  bm_cpu_back_throws_crouches_0

entry   charlie_cpu_attacks
    .4byte  charlie_cpu_attacks_0, charlie_cpu_attacks_1, charlie_cpu_attacks_2, charlie_cpu_attacks_3
    .4byte  charlie_cpu_attacks_4, charlie_cpu_attacks_5, charlie_cpu_attacks_6, charlie_cpu_attacks_7
    .4byte  charlie_cpu_attacks_8, charlie_cpu_attacks_9, charlie_cpu_attacks_10, charlie_cpu_attacks_11
    .4byte  charlie_cpu_attacks_12, charlie_cpu_attacks_13, charlie_cpu_attacks_14
    .4byte  charlie_cpu_attacks_15, charlie_cpu_attacks_16, charlie_cpu_attacks_17
    .4byte  charlie_cpu_attacks_18, charlie_cpu_attacks_19, charlie_cpu_attacks_20
    .4byte  charlie_cpu_attacks_21, charlie_cpu_attacks_22, charlie_cpu_attacks_23
    .4byte  charlie_cpu_attacks_24, charlie_cpu_attacks_25, charlie_cpu_attacks_26
    .4byte  charlie_cpu_attacks_27, charlie_cpu_attacks_28, charlie_cpu_attacks_29
    .4byte  charlie_cpu_attacks_30, charlie_cpu_attacks_31, charlie_cpu_attacks_32
    .4byte  charlie_cpu_attacks_33, charlie_cpu_attacks_34, charlie_cpu_attacks_35
    .4byte  charlie_cpu_attacks_36, charlie_cpu_attacks_37, charlie_cpu_attacks_38

entry   charlie_cpu_attacks_foe_attacks
    .4byte  charlie_cpu_attacks_foe_attacks_0, charlie_cpu_attacks_foe_attacks_1
    .4byte  charlie_cpu_attacks_foe_attacks_2

entry   charlie_cpu_attacks_crouching
    .4byte  charlie_cpu_attacks_crouching_0, charlie_cpu_attacks_crouching_1

entry   charlie_cpu_attacks_foe_down
    .4byte  charlie_cpu_attacks_foe_down_0, charlie_cpu_attacks_foe_down_1
    .4byte  charlie_cpu_attacks_foe_down_2

entry   charlie_cpu_attacks_foe_behind
    .4byte  charlie_cpu_attacks_foe_behind_0, charlie_cpu_attacks_foe_behind_1
    .4byte  charlie_cpu_attacks_foe_behind_2, charlie_cpu_attacks_foe_behind_3
    .4byte  charlie_cpu_attacks_foe_behind_4, charlie_cpu_attacks_foe_behind_5
    .4byte  charlie_cpu_attacks_foe_behind_6, charlie_cpu_attacks_foe_behind_7

entry   charlie_cpu_throws
    .4byte  charlie_cpu_throws_0, charlie_cpu_throws_1, charlie_cpu_throws_2, charlie_cpu_throws_3
    .4byte  charlie_cpu_throws_4, charlie_cpu_throws_5, charlie_cpu_throws_6

entry   charlie_cpu_throws_foe_crouches
    .4byte  charlie_cpu_throws_foe_crouches_0

entry   charlie_cpu_back_throws
    .4byte  charlie_cpu_back_throws_0

entry   charlie_cpu_back_throws_crouches
    .4byte  charlie_cpu_back_throws_crouches_0

entry   charlie_cpu_attacks_stance
    .4byte  charlie_cpu_attacks_stance_0, charlie_cpu_attacks_stance_1, charlie_cpu_attacks_stance_2
    .4byte  charlie_cpu_attacks_stance_3, charlie_cpu_attacks_stance_4, charlie_cpu_attacks_stance_5
    .4byte  charlie_cpu_attacks_stance_6, charlie_cpu_attacks_stance_7, charlie_cpu_attacks_stance_8

entry   charlie_cpu_stance_foe_behind
    .4byte  charlie_cpu_stance_foe_behind_0, charlie_cpu_stance_foe_behind_1

entry   emi_cpu_attacks
    .4byte  emi_cpu_attacks_0, emi_cpu_attacks_1, emi_cpu_attacks_2, emi_cpu_attacks_3
    .4byte  emi_cpu_attacks_4, emi_cpu_attacks_5, emi_cpu_attacks_6, emi_cpu_attacks_7
    .4byte  emi_cpu_attacks_8, emi_cpu_attacks_9, emi_cpu_attacks_10, emi_cpu_attacks_11
    .4byte  emi_cpu_attacks_12, emi_cpu_attacks_13, emi_cpu_attacks_14, emi_cpu_attacks_15
    .4byte  emi_cpu_attacks_16, emi_cpu_attacks_17, emi_cpu_attacks_18, emi_cpu_attacks_19
    .4byte  emi_cpu_attacks_20, emi_cpu_attacks_21, emi_cpu_attacks_22, emi_cpu_attacks_23
    .4byte  emi_cpu_attacks_24, emi_cpu_attacks_25, emi_cpu_attacks_26, emi_cpu_attacks_27
    .4byte  emi_cpu_attacks_28

entry   emi_cpu_attacks_foe_attacks
    .4byte  emi_cpu_attacks_foe_attacks_0, emi_cpu_attacks_foe_attacks_1, emi_cpu_attacks_foe_attacks_2
    .4byte  emi_cpu_attacks_foe_attacks_3, emi_cpu_attacks_foe_attacks_4, emi_cpu_attacks_foe_attacks_5
    .4byte  emi_cpu_attacks_foe_attacks_6, emi_cpu_attacks_foe_attacks_7, emi_cpu_attacks_foe_attacks_8
    .4byte  emi_cpu_attacks_foe_attacks_9, emi_cpu_attacks_foe_attacks_10

entry   emi_cpu_attacks_crouching
    .4byte  emi_cpu_attacks_crouching_0, emi_cpu_attacks_crouching_1, emi_cpu_attacks_crouching_2

entry   emi_cpu_attacks_foe_down
    .4byte  emi_cpu_attacks_foe_down_0, emi_cpu_attacks_foe_down_1

entry   emi_cpu_attacks_foe_behind
    .4byte  emi_cpu_attacks_foe_behind_0, emi_cpu_attacks_foe_behind_1, emi_cpu_attacks_foe_behind_2
    .4byte  emi_cpu_attacks_foe_behind_3, emi_cpu_attacks_foe_behind_4, emi_cpu_attacks_foe_behind_5

entry   emi_cpu_throws
    .4byte  emi_cpu_throws_0, emi_cpu_throws_1, emi_cpu_throws_2, emi_cpu_throws_3, emi_cpu_throws_4
    .4byte  emi_cpu_throws_5, emi_cpu_throws_6

entry   emi_cpu_throws_foe_crouches
    .4byte  emi_cpu_throws_foe_crouches_0

entry   emi_cpu_back_throws
    .4byte  emi_cpu_back_throws_0

entry   emi_cpu_back_throws_crouches
    .4byte  emi_cpu_back_throws_crouches_0

entry   emi_cpu_attacks_stance
    .4byte  emi_cpu_attacks_stance_0, emi_cpu_attacks_stance_1, emi_cpu_attacks_stance_2
    .4byte  emi_cpu_attacks_stance_3, emi_cpu_attacks_stance_4, emi_cpu_attacks_stance_5
    .4byte  emi_cpu_attacks_stance_6, emi_cpu_attacks_stance_7, emi_cpu_attacks_stance_8
    .4byte  emi_cpu_attacks_stance_9

entry   emi_cpu_stance_foe_behind
    .4byte  emi_cpu_stance_foe_behind_0, emi_cpu_stance_foe_behind_1, emi_cpu_stance_foe_behind_2
    .4byte  emi_cpu_stance_foe_behind_3, emi_cpu_stance_foe_behind_4, emi_cpu_stance_foe_behind_5

entry   kuhn_cpu_attacks
    .4byte  kuhn12_cpu_attacks_0, kuhn12_cpu_attacks_1, kuhn12_cpu_attacks_2, kuhn12_cpu_attacks_3
    .4byte  kuhn12_cpu_attacks_4, kuhn12_cpu_attacks_5, kuhn12_cpu_attacks_6, kuhn12_cpu_attacks_7
    .4byte  kuhn12_cpu_attacks_8, kuhn12_cpu_attacks_9, kuhn12_cpu_attacks_10, kuhn12_cpu_attacks_11
    .4byte  kuhn12_cpu_attacks_12, kuhn12_cpu_attacks_13, kuhn12_cpu_attacks_14, kuhn12_cpu_attacks_15
    .4byte  kuhn12_cpu_attacks_16, kuhn12_cpu_attacks_17, kuhn12_cpu_attacks_18, kuhn12_cpu_attacks_19
    .4byte  kuhn12_cpu_attacks_20, kuhn12_cpu_attacks_21, kuhn12_cpu_attacks_22, kuhn12_cpu_attacks_23
    .4byte  kuhn12_cpu_attacks_24, kuhn12_cpu_attacks_25, kuhn12_cpu_attacks_26, kuhn12_cpu_attacks_27
    .4byte  kuhn12_cpu_attacks_28, kuhn12_cpu_attacks_29, kuhn12_cpu_attacks_30, kuhn12_cpu_attacks_31
    .4byte  kuhn12_cpu_attacks_32, kuhn12_cpu_attacks_33, kuhn12_cpu_attacks_34, kuhn12_cpu_attacks_35
    .4byte  kuhn12_cpu_attacks_36, kuhn12_cpu_attacks_37, kuhn12_cpu_attacks_38, kuhn12_cpu_attacks_39
    .4byte  kuhn12_cpu_attacks_40, kuhn12_cpu_attacks_41, kuhn12_cpu_attacks_42, kuhn12_cpu_attacks_43
    .4byte  kuhn12_cpu_attacks_44, kuhn12_cpu_attacks_45, kuhn12_cpu_attacks_46, kuhn12_cpu_attacks_47
    .4byte  kuhn12_cpu_attacks_48, kuhn12_cpu_attacks_49, kuhn12_cpu_attacks_50, kuhn12_cpu_attacks_51
    .4byte  kuhn12_cpu_attacks_52, kuhn12_cpu_attacks_53, kuhn12_cpu_attacks_54, kuhn12_cpu_attacks_55
    .4byte  kuhn12_cpu_attacks_56, kuhn12_cpu_attacks_57, kuhn12_cpu_attacks_58, kuhn12_cpu_attacks_59
    .4byte  kuhn12_cpu_attacks_60, kuhn12_cpu_attacks_61, kuhn12_cpu_attacks_62, kuhn12_cpu_attacks_63
    .4byte  kuhn12_cpu_attacks_64, kuhn12_cpu_attacks_65, kuhn12_cpu_attacks_66

entry   kuhn_cpu_attacks_foe_attacks
    .4byte  kuhn12_cpu_attacks_foe_attacks_0, kuhn12_cpu_attacks_foe_attacks_1
    .4byte  kuhn12_cpu_attacks_foe_attacks_2, kuhn12_cpu_attacks_foe_attacks_3
    .4byte  kuhn12_cpu_attacks_foe_attacks_4, kuhn12_cpu_attacks_foe_attacks_5
    .4byte  kuhn12_cpu_attacks_foe_attacks_6, kuhn12_cpu_attacks_foe_attacks_7
    .4byte  kuhn12_cpu_attacks_foe_attacks_8, kuhn12_cpu_attacks_foe_attacks_9
    .4byte  kuhn12_cpu_attacks_foe_attacks_10, kuhn12_cpu_attacks_foe_attacks_11
    .4byte  kuhn12_cpu_attacks_foe_attacks_12, kuhn12_cpu_attacks_foe_attacks_13
    .4byte  kuhn12_cpu_attacks_foe_attacks_14, kuhn12_cpu_attacks_foe_attacks_15
    .4byte  kuhn12_cpu_attacks_foe_attacks_16, kuhn12_cpu_attacks_foe_attacks_17
    .4byte  kuhn12_cpu_attacks_foe_attacks_18, kuhn12_cpu_attacks_foe_attacks_19
    .4byte  kuhn12_cpu_attacks_foe_attacks_20, kuhn12_cpu_attacks_foe_attacks_21
    .4byte  kuhn12_cpu_attacks_foe_attacks_22

entry   kuhn_cpu_attacks_crouching
    .4byte  kuhn12_cpu_attacks_crouching_0, kuhn12_cpu_attacks_crouching_1
    .4byte  kuhn12_cpu_attacks_crouching_2, kuhn12_cpu_attacks_crouching_3
    .4byte  kuhn12_cpu_attacks_crouching_4, kuhn12_cpu_attacks_crouching_5
    .4byte  kuhn12_cpu_attacks_crouching_6

entry   kuhn_cpu_attacks_foe_behind
    .4byte  kuhn12_cpu_attacks_foe_behind_0, kuhn12_cpu_attacks_foe_behind_1
    .4byte  kuhn12_cpu_attacks_foe_behind_2, kuhn12_cpu_attacks_foe_behind_3
    .4byte  kuhn12_cpu_attacks_foe_behind_4

entry   kuhn_cpu_attacks_foe_down
    .4byte  kuhn12_cpu_attacks_foe_down_0, kuhn12_cpu_attacks_foe_down_1

entry   kuhn_cpu_throws
    .4byte  kuhn12_cpu_throws_0, kuhn12_cpu_throws_1, kuhn12_cpu_throws_2, kuhn12_cpu_throws_3

entry   kuhn_cpu_throws_foe_crouches
    .4byte  kuhn12_cpu_throws_foe_crouches_0

entry   kuhn_cpu_back_throws
    .4byte  kuhn12_cpu_back_throws_0

entry   kuhn_cpu_back_throws_crouches
    .4byte  kuhn12_cpu_back_throws_crouches_0
