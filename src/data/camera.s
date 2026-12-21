/* DATA 0x279C08 */
# Camera paths
#
# The curves the camera follows. Each is a list of keys: time in seconds, slope before and after,
# value. The tracks that put eight such curves together (position, point looked at, two angles) are in
# src/asm/camera.s.

    .include "asm.inc"

    .data

entry   view_ang_45
    .float  0.0, 0.0, 0.0, 45.0

entry   view_ang_45_n
    .4byte  1

entry   zang_0
    .space  16

entry   zang_0_n
    .4byte  1

entry   building_flight_at_x
    .space  16

entry   building_flight_at_x_n
    .4byte  1

entry   building_flight_at_y
    .space  16

entry   building_flight_at_y_n
    .4byte  1

entry   building_flight_at_z
    .space  16

entry   building_flight_at_z_n
    .4byte  1

entry   honey_opening_1_x
    .float  0.0, 0.0, 0.0, 10.299209, 2.633333, -0.014702
    .float  -0.014702, 5.112708, 2.666667, 4.290569, 4.290569, 2.049283
    .float  8.0, 0.0, 0.0, 12.344642

entry   honey_opening_1_x_n
    .4byte  4

entry   honey_opening_1_y
    .float  0.0, 0.0, 0.0, 19.452196, 2.633333, -0.007422
    .float  -0.007422, 16.34029, 2.666667, -0.033006, -0.033006, 18.9476
    .float  8.0, 0.0, 0.0, 14.110439

entry   honey_opening_1_y_n
    .4byte  4

entry   honey_opening_1_z
    .float  0.0, 0.0, 0.0, -22.579548, 2.633333, 0.023196
    .float  0.023196, -12.206548, 2.666667, -0.253469, -0.253469, 16.899708
    .float  6.633333, -10.749434, -10.749434, 0.0, 8.0, 0.0
    .float  0.0, -5.571883

entry   honey_opening_1_z_n
    .4byte  5

entry   honey_opening_1_at_x
    .float  0.0, 0.0, 0.0, -1.026738, 2.633333, 0.0
    .float  0.0, -1.026738, 2.666667, 0.0, 0.0, -1.026738
    .float  8.0, 0.0, 0.0, -1.026738

entry   honey_opening_1_at_x_n
    .4byte  4

entry   honey_opening_1_at_y
    .float  0.0, 0.0, 0.0, 10.713741, 2.633333, -0.021629
    .float  -0.021629, 10.713741, 2.666667, -0.00875, -0.00875, 13.825642
    .float  8.0, 0.0, 0.0, 12.984896

entry   honey_opening_1_at_y_n
    .4byte  4

entry   honey_opening_1_at_z
    .float  0.0, 0.0, 0.0, 2.040227, 2.633333, 0.0
    .float  0.0, 2.040227, 2.666667, -0.722282, -0.722282, 2.040227
    .float  8.0, 0.0, 0.0, -1.836018

entry   honey_opening_1_at_z_n
    .4byte  4

entry   honey_opening_1_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   honey_opening_1_view_ang_n
    .4byte  1

entry   honey_opening_1_zang
    .space  16

entry   honey_opening_1_zang_n
    .4byte  1

entry   honey_opening_0_x
    .float  0.0, 0.0, 0.0, -2.625817, 2.1, 0.0
    .float  0.0, 8.692525, 2.133333, 0.0, 0.0, 21.953472
    .float  6.666667, 0.0, 0.0, 11.498584

entry   honey_opening_0_x_n
    .4byte  4

entry   honey_opening_0_y
    .float  0.0, 0.0, 0.0, 10.47812, 2.1, 0.0
    .float  0.0, 11.000752, 2.133333, 0.0, 0.0, 13.199171
    .float  6.666667, 0.0, 0.0, 13.749539

entry   honey_opening_0_y_n
    .4byte  4

entry   honey_opening_0_z
    .float  0.0, 0.0, 0.0, -13.896772, 2.1, -0.630036
    .float  -0.630036, -9.077331, 2.133333, 0.0, 0.0, 13.57181
    .float  6.666667, 0.0, 0.0, -4.378043

entry   honey_opening_0_z_n
    .4byte  4

entry   honey_opening_0_at_x
    .float  0.0, 0.0, 0.0, -1.399938, 6.666667, 0.0
    .float  0.0, -1.703847

entry   honey_opening_0_at_x_n
    .4byte  2

entry   honey_opening_0_at_y
    .float  0.0, 0.0, 0.0, 12.436592, 2.1, 0.0
    .float  0.0, 14.902666, 2.133333, 0.0, 0.0, 11.87791
    .float  3.066667, 5.948067, 5.948067, 13.125106, 3.366667, 29.785805
    .float  29.785805, 20.629505, 3.833333, 0.0, 0.0, 26.881174
    .float  5.0, 0.0, 0.0, 6.784325, 5.333333, 0.0
    .float  0.0, 6.784325, 6.666667, 0.0, 0.0, 14.088132

entry   honey_opening_0_at_y_n
    .4byte  9

entry   honey_opening_0_at_z
    .float  0.0, 0.0, 0.0, 1.665169, 2.1, 0.0
    .float  0.0, 1.897265, 2.133333, 0.0, 0.0, 1.068967
    .float  6.666667, 0.0, 0.0, -1.737361

entry   honey_opening_0_at_z_n
    .4byte  4

entry   honey_opening_0_view_ang
    .float  0.0, 0.0, 0.0, 43.860603, 6.666667, 0.0
    .float  0.0, 43.978897

entry   honey_opening_0_view_ang_n
    .4byte  2

entry   honey_opening_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 2.1, 0.0
    .float  0.0, 0.0, 2.133333, 0.0, 0.0, 0.0
    .float  3.066667, 0.0, 0.0, 0.0, 3.833333, 0.0
    .float  0.0, 0.0, 5.0, 0.0, 0.0, 0.0
    .float  5.333333, 0.0, 0.0, 0.0, 6.666667, 0.0
    .float  0.0, 0.0

entry   honey_opening_0_zang_n
    .4byte  8

entry   honey_opening_2_x
    .float  0.0, 0.22609, 0.22609, 16.258274, 2.6, 0.401726
    .float  0.401726, -0.774236, 2.633333, -2.525693, -2.525693, -14.653507
    .float  4.566667, 0.023383, 0.023383, -12.702851, 4.6, 5.286487
    .float  5.286487, 9.936127, 6.0, 0.0, 0.0, 11.918616

entry   honey_opening_2_x_n
    .4byte  6

entry   honey_opening_2_y
    .float  0.0, 0.0, 0.0, 16.723303, 2.6, -0.389149
    .float  -0.389149, 17.899178, 2.633333, 0.055076, 0.055076, 13.959448
    .float  4.566667, 0.025901, 0.025901, 13.564267, 4.6, -2.936719
    .float  -2.936719, 16.67903, 6.0, 0.0, 0.0, 15.59903

entry   honey_opening_2_y_n
    .4byte  6

entry   honey_opening_2_z
    .float  0.0, 0.0, 0.0, -17.841978, 2.6, -0.010914
    .float  -0.010914, -21.2158, 2.633333, 0.052217, 0.052217, 7.184093
    .float  4.566667, -0.005622, -0.005622, 16.582502, 4.6, 20.007381
    .float  20.007381, -12.46773, 6.0, 0.0, 0.0, -4.278916

entry   honey_opening_2_z_n
    .4byte  6

entry   honey_opening_2_at_x
    .float  0.0, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   honey_opening_2_at_x_n
    .4byte  2

entry   honey_opening_2_at_y
    .float  0.0, 0.0, 0.0, 10.157697, 6.0, 0.0
    .float  0.0, 13.57916

entry   honey_opening_2_at_y_n
    .4byte  2

entry   honey_opening_2_at_z
    .float  0.0, 0.0, 0.0, 2.837365, 6.0, 0.0
    .float  0.0, -0.800707

entry   honey_opening_2_at_z_n
    .4byte  2

entry   grace_opening_0_x
    .float  0.0, 0.0, 0.0, 22.14002, 2.1, 0.013894
    .float  0.013894, 22.14002, 2.133333, 0.086836, 0.086836, -5.203085
    .float  4.666667, -0.004778, -0.004778, -5.117239, 4.7, 0.0
    .float  0.0, 11.985379, 8.0, 0.0, 0.0, 11.946061

entry   grace_opening_0_x_n
    .4byte  6

entry   grace_opening_0_y
    .float  0.0, 0.0, 0.0, 9.43867, 2.1, 0.061814
    .float  0.061814, 9.43867, 2.133333, 0.009431, 0.009431, 17.307663
    .float  4.666667, 0.012151, 0.012151, 17.30413, 4.7, -0.008163
    .float  -0.008163, 13.857089, 8.0, 0.0, 0.0, 13.835161

entry   grace_opening_0_y_n
    .4byte  6

entry   grace_opening_0_z
    .float  0.0, 0.0, 0.0, 19.164164, 2.1, -0.014087
    .float  -0.014087, 19.164164, 2.133333, 0.023356, 0.023356, -22.596056
    .float  4.666667, -0.005815, -0.005815, -22.623297, 4.7, 0.016764
    .float  0.016764, -5.254051, 8.0, 0.0, 0.0, -5.283826

entry   grace_opening_0_z_n
    .4byte  6

entry   grace_opening_0_at_x
    .float  0.0, 0.0, 0.0, 0.0, 2.1, 0.000527
    .float  0.000527, 0.001072, 2.133333, 0.002412, 0.002412, -0.909993
    .float  4.666667, -0.004447, -0.004447, -0.903853, 4.7, -0.000086
    .float  -0.000086, -0.572244, 8.0, 0.0, 0.0, -0.577139

entry   grace_opening_0_at_x_n
    .4byte  6

entry   grace_opening_0_at_y
    .float  0.0, 0.0, 0.0, 12.100005, 2.1, 0.004684
    .float  0.004684, 12.109667, 2.133333, 0.014252, 0.014252, 13.992973
    .float  4.666667, 0.009606, 0.009606, 14.029222, 4.7, 0.003647
    .float  0.003647, 13.496275, 8.0, 0.0, 0.0, 13.590993

entry   grace_opening_0_at_y_n
    .4byte  6

entry   grace_opening_0_at_z
    .float  0.0, 0.0, 0.0, 17.669458, 2.1, 0.021644
    .float  0.021644, 0.0, 2.133333, -0.003736, -0.003736, -7.984271
    .float  4.666667, 0.007178, 0.007178, -7.982822, 4.7, -0.001899
    .float  -0.001899, -1.809267, 8.0, 0.0, 0.0, -1.809702

entry   grace_opening_0_at_z_n
    .4byte  6

entry   grace_opening_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   grace_opening_0_view_ang_n
    .4byte  1

entry   grace_opening_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 8.0, 0.0
    .float  0.0, 0.0

entry   grace_opening_0_zang_n
    .4byte  2

entry   raxel_opening_1_x
    .float  0.0, 0.0, 0.0, 20.572113, 2.133333, -0.061664
    .float  -0.061664, 20.572113, 2.170335, -0.000233, -0.000233, -1.674083
    .float  5.3, -0.067323, -0.067323, -1.674083, 5.333333, -0.226505
    .float  -0.226505, 23.040707, 8.0, 0.0, 0.0, 13.792159

entry   raxel_opening_1_x_n
    .4byte  6

entry   raxel_opening_1_y
    .float  0.0, 0.0, 0.0, 9.331287, 2.133333, 0.056225
    .float  0.056225, 9.331287, 2.165053, 0.002638, 0.002638, 15.477356
    .float  5.3, -0.00495, -0.00495, 15.477356, 5.333333, -0.029817
    .float  -0.029817, 17.042404, 8.0, 0.0, 0.0, 13.455385

entry   raxel_opening_1_y_n
    .4byte  6

entry   raxel_opening_1_z
    .float  0.0, 0.0, 0.0, 15.426291, 2.133333, -0.000881
    .float  -0.000881, 15.426291, 2.171332, -0.076235, -0.076235, -19.648012
    .float  5.3, 0.008464, 0.008464, -19.648012, 5.333333, 0.049309
    .float  0.049309, -15.573198, 8.0, 0.0, 0.0, -6.728662

entry   raxel_opening_1_z_n
    .4byte  6

entry   raxel_opening_1_at_x
    .float  0.0, 0.0, 0.0, 0.0, 2.133333, -0.01949
    .float  -0.01949, 0.0, 2.167704, 0.002146, 0.002146, -1.804615
    .float  5.3, 0.015266, 0.015266, -1.804615, 5.333333, 0.013892
    .float  0.013892, 0.0, 5.366667, 0.0, 0.0, 0.000452
    .float  8.0, 0.0, 0.0, 0.0

entry   raxel_opening_1_at_x_n
    .4byte  7

entry   raxel_opening_1_at_y
    .float  0.0, 0.0, 0.0, 13.263702, 2.133333, 0.000897
    .float  0.000897, 13.263702, 2.171428, 0.008829, 0.008829, 13.573643
    .float  5.30056, -0.005386, -0.005386, 13.589149, 5.333948, -0.01098
    .float  -0.01098, 11.712039, 8.0, 0.0, 0.0, 11.727209

entry   raxel_opening_1_at_y_n
    .4byte  6

entry   raxel_opening_1_at_z
    .float  0.0, -0.803019, -0.803019, 6.302701, 2.13582, -6.812854
    .float  -6.812854, -1.662685, 2.166667, -0.247355, -0.247355, -8.458484
    .float  5.3, 0.012382, 0.012382, -8.452, 5.333333, 0.003562
    .float  0.003562, -3.131648, 5.366667, 0.0, 0.0, -3.131532
    .float  8.0, 0.0, 0.0, -3.131648

entry   raxel_opening_1_at_z_n
    .4byte  7

entry   raxel_opening_1_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 8.0, 0.0
    .float  0.0, 45.0

entry   raxel_opening_1_view_ang_n
    .4byte  2

entry   raxel_opening_1_zang
    .float  0.0, 0.0, 0.0, 0.0, 8.0, 0.0
    .float  0.0, 0.0

entry   raxel_opening_1_zang_n
    .4byte  2

entry   emi_opening_2_x
    .float  0.0, 0.0, 0.0, -2.978126, 3.833333, 0.011574
    .float  0.011574, -2.93604, 3.866667, 0.147572, 0.147572, 14.384337
    .float  6.0, 0.0, 0.0, 11.155942

entry   emi_opening_2_x_n
    .4byte  4

entry   emi_opening_2_y
    .float  0.0, 0.0, 0.0, 2.705688, 3.833333, 0.015669
    .float  0.015669, 2.66672, 3.866667, 0.482569, 0.482569, 17.829502
    .float  6.0, 0.0, 0.0, 12.766708

entry   emi_opening_2_y_n
    .4byte  4

entry   emi_opening_2_z
    .float  0.0, 0.0, 0.0, -27.253494, 3.833333, -0.010719
    .float  -0.010719, -27.295021, 3.866667, 5.298154, 5.298154, -12.949559
    .float  6.0, 0.0, 0.0, -5.913448

entry   emi_opening_2_z_n
    .4byte  4

entry   emi_opening_2_at_x
    .float  0.0, 0.0, 0.0, 0.0, 3.833333, -0.000921
    .float  -0.000921, -0.003884, 6.0, 0.0, 0.0, -0.005526

entry   emi_opening_2_at_x_n
    .4byte  3

entry   emi_opening_2_at_y
    .float  0.0, 0.0, 0.0, 8.640697, 3.833333, 0.015077
    .float  0.015077, 8.629736, 3.866667, 0.008444, 0.008444, 11.858101
    .float  6.0, 0.0, 0.0, 11.832645

entry   emi_opening_2_at_y_n
    .4byte  4

entry   emi_opening_2_at_z
    .float  0.0, 0.0, 0.0, -4.70721, 3.8, -0.009129
    .float  -0.009129, -4.721276, 3.833333, 0.19578, 0.19578, -4.742204
    .float  3.866667, 3.294144, 3.294144, -4.708224, 6.0, 0.0
    .float  0.0, -2.619658

entry   emi_opening_2_at_z_n
    .4byte  5

entry   mahler_opening_1_x
    .float  0.0, 0.0, 0.0, 5.394234, 3.966667, -0.01068
    .float  -0.01068, 5.441299, 4.0, -0.026992, -0.026992, 14.285545
    .float  6.0, 0.0, 0.0, 14.299458

entry   mahler_opening_1_x_n
    .4byte  4

entry   mahler_opening_1_y
    .float  0.0, 0.0, 0.0, 12.462649, 3.966667, -0.012347
    .float  -0.012347, 12.446979, 4.0, -0.015828, -0.015828, 14.5297
    .float  6.0, 0.0, 0.0, 14.505311

entry   mahler_opening_1_y_n
    .4byte  4

entry   mahler_opening_1_z
    .float  0.0, 0.0, 0.0, -28.1736, 3.966667, -0.024304
    .float  -0.024304, -28.202555, 4.0, -0.018479, -0.018479, -5.889761
    .float  6.0, 0.0, 0.0, -5.83188

entry   mahler_opening_1_z_n
    .4byte  4

entry   mahler_opening_1_at_x
    .float  0.0, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   mahler_opening_1_at_x_n
    .4byte  2

entry   mahler_opening_1_at_y
    .float  0.0, 0.0, 0.0, 14.727711, 6.0, 0.0
    .float  0.0, 14.727713

entry   mahler_opening_1_at_y_n
    .4byte  2

entry   mahler_opening_1_at_z
    .float  0.0, 0.0, 0.0, 14.414746, 3.966667, 0.031048
    .float  0.031048, 14.410757, 4.0, 0.008269, 0.008269, -1.891265
    .float  6.0, 0.0, 0.0, -1.879911

entry   mahler_opening_1_at_z_n
    .4byte  4

entry   mahler_opening_1_view_ang
    .float  0.0, 0.0, 0.0, 20.980242, 3.966667, 0.0
    .float  0.0, 45.0

entry   mahler_opening_1_view_ang_n
    .4byte  2

entry   mahler_opening_1_zang
    .space  16

entry   mahler_opening_1_zang_n
    .4byte  1

entry   mahler_opening_2_x
    .float  0.0, 0.0, 0.0, 25.851435, 1.966667, 0.052456
    .float  0.052456, 25.84424, 2.0, 3.755058, 3.755058, 12.097667
    .float  5.980475, -1.339865, -1.339865, 17.686384, 7.333333, 0.0
    .float  0.0, 12.878798

entry   mahler_opening_2_x_n
    .4byte  5

entry   mahler_opening_2_y
    .float  0.0, 0.0, 0.0, 16.551043, 1.966667, 0.008264
    .float  0.008264, 16.585533, 2.0, 0.109777, 0.109777, 13.152281
    .float  7.333333, 0.0, 0.0, 13.756503

entry   mahler_opening_2_y_n
    .4byte  4

entry   mahler_opening_2_z
    .float  0.0, 0.0, 0.0, 27.559532, 1.966667, 0.053067
    .float  0.053067, 27.558926, 2.0, -0.488751, -0.488751, -32.296417
    .float  7.333333, 0.0, 0.0, -10.680434

entry   mahler_opening_2_z_n
    .4byte  4

entry   mahler_opening_2_at_x
    .float  0.0, 0.0, 0.0, 0.0, 1.966667, 0.0
    .float  0.0, 0.0, 2.0, 0.0, 0.0, 0.0
    .float  7.333333, 0.0, 0.0, 0.0

entry   mahler_opening_2_at_x_n
    .4byte  4

entry   mahler_opening_2_at_y
    .float  0.0, 0.0, 0.0, 11.848987, 1.966667, 0.010803
    .float  0.010803, 11.851792, 2.0, 0.194148, 0.194148, 8.290895
    .float  7.333333, 0.0, 0.0, 13.115291

entry   mahler_opening_2_at_y_n
    .4byte  4

entry   mahler_opening_2_at_z
    .float  0.0, 0.0, 0.0, 6.910885, 1.966667, 0.020083
    .float  0.020083, 6.925282, 2.0, -0.666079, -0.666079, -0.789693
    .float  7.333333, 0.0, 0.0, -4.344404

entry   mahler_opening_2_at_z_n
    .4byte  4

entry   mahler_opening_2_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   mahler_opening_2_view_ang_n
    .4byte  1

entry   mahler_opening_2_zang
    .space  16

entry   mahler_opening_2_zang_n
    .4byte  1

entry   sanman_opening_0_x
    .float  0.0, 0.0, 0.0, -26.038498, 2.9, 0.006474
    .float  0.006474, -26.162783, 2.933298, -0.177525, -0.177525, -14.062037
    .float  7.333333, 0.0, 0.0, -14.062037

entry   sanman_opening_0_x_n
    .4byte  4

entry   sanman_opening_0_y
    .float  0.0, -0.020421, -0.020421, 3.648698, 2.9, 0.004078
    .float  0.004078, 3.61499, 2.9333, -0.037335, -0.037335, 14.27086
    .float  7.333333, 0.0, 0.0, 14.27086

entry   sanman_opening_0_y_n
    .4byte  4

entry   sanman_opening_0_z
    .float  0.0, -9.970934, -9.970934, 30.764963, 2.9, -10.579363
    .float  -10.579363, 8.762923, 2.933298, -0.020025, -0.020025, -0.267465
    .float  4.633333, 0.00905, 0.00905, -0.267465, 7.333333, 0.0
    .float  0.0, -0.267465

entry   sanman_opening_0_z_n
    .4byte  5

entry   sanman_opening_0_at_x
    .float  0.0, 0.0, 0.0, -2.065914, 2.9, -0.000515
    .float  -0.000515, -2.067426, 2.933333, 0.006678, 0.006678, 0.002088
    .float  7.333333, 0.0, 0.0, -0.036341

entry   sanman_opening_0_at_x_n
    .4byte  4

entry   sanman_opening_0_at_y
    .float  0.0, 0.0, 0.0, 9.037832, 2.9, 0.005108
    .float  0.005108, 9.037843, 2.933944, 0.003934, 0.003934, 14.247342
    .float  4.633333, 0.007427, 0.007427, 14.248387, 7.333333, 0.0
    .float  0.0, 12.285625

entry   sanman_opening_0_at_y_n
    .4byte  5

entry   sanman_opening_0_at_z
    .float  0.0, 0.0, 0.0, -3.779852, 2.9, 0.0
    .float  0.0, -3.779852, 2.933333, 0.0, 0.0, -0.004904
    .float  4.633333, 0.02672, 0.02672, -0.004904, 4.764272, -4.426792
    .float  -4.426792, -0.050719, 7.333333, 0.0, 0.0, -3.779852

entry   sanman_opening_0_at_z_n
    .4byte  6

entry   sanman_opening_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   sanman_opening_0_view_ang_n
    .4byte  1

entry   sanman_opening_0_zang
    .space  16

entry   sanman_opening_0_zang_n
    .4byte  1

entry   nage_24_mirror_x
    .float  0.039671, 0.0, 0.0, -41.928276, 4.206338, 0.0
    .float  0.0, -41.928276

entry   nage_24_mirror_x_n
    .4byte  2

entry   nage_24_mirror_y
    .float  0.033333, 0.0, 0.0, 5.393964, 4.2, 0.0
    .float  0.0, 5.393964

entry   nage_24_mirror_y_n
    .4byte  2

entry   nage_24_mirror_z
    .float  0.033333, 0.0, 0.0, -34.250782, 4.2, 0.0
    .float  0.0, -34.250782

entry   nage_24_mirror_z_n
    .4byte  2

entry   nage_24_mirror_at_x
    .float  0.033333, 0.0, 0.0, 0.065068, 4.2, 0.0
    .float  0.0, -4.476

entry   nage_24_mirror_at_x_n
    .4byte  2

entry   nage_24_mirror_at_y
    .float  0.033333, 0.0, 0.0, 11.613483, 3.933333, 0.0
    .float  0.0, 11.613483

entry   nage_24_mirror_at_y_n
    .4byte  2

entry   nage_24_mirror_at_z
    .float  0.033333, 0.0, 0.0, -5.935248, 3.933333, 0.0
    .float  0.0, -14.563276

entry   nage_24_mirror_at_z_n
    .4byte  2

entry   nage_24_mirror_view_ang
    .float  0.033333, 5.470923, 5.470923, 33.36654, 2.169251, 0.0
    .float  0.0, 41.360855, 3.803115, 0.0, 0.0, 41.360855
    .float  4.2, 0.0, 0.0, 45.0

entry   nage_24_mirror_view_ang_n
    .4byte  4

entry   nage_24_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0, 4.2, 0.0
    .float  0.0, 0.0

entry   nage_24_mirror_zang_n
    .4byte  2

entry   nage_24_x
    .float  0.039671, 0.0, 0.0, 36.101154, 4.206338, 0.0
    .float  0.0, 36.101154

entry   nage_24_x_n
    .4byte  2

entry   nage_24_y
    .float  0.033333, 0.0, 0.0, 5.393964, 4.2, 0.0
    .float  0.0, 5.393964

entry   nage_24_y_n
    .4byte  2

entry   nage_24_z
    .float  0.033333, 0.0, 0.0, -34.250782, 4.2, 0.0
    .float  0.0, -34.250782

entry   nage_24_z_n
    .4byte  2

entry   nage_24_at_x
    .float  0.033333, 0.0, 0.0, 0.065068, 4.2, 0.0
    .float  0.0, -4.476

entry   nage_24_at_x_n
    .4byte  2

entry   nage_24_at_y
    .float  0.033333, 0.0, 0.0, 11.613483, 3.933333, 0.0
    .float  0.0, 11.613483

entry   nage_24_at_y_n
    .4byte  2

entry   nage_24_at_z
    .float  0.033333, 0.0, 0.0, -5.935248, 3.933333, 0.0
    .float  0.0, -14.563276

entry   nage_24_at_z_n
    .4byte  2

entry   nage_24_view_ang
    .float  0.033333, 5.470923, 5.470923, 33.36654, 2.169251, 0.0
    .float  0.0, 41.360855, 3.803115, 0.0, 0.0, 41.360855
    .float  4.2, 0.0, 0.0, 45.0

entry   nage_24_view_ang_n
    .4byte  4

entry   nage_24_zang
    .float  0.033333, 0.0, 0.0, 0.0, 4.2, 0.0
    .float  0.0, 0.0

entry   nage_24_zang_n
    .4byte  2

entry   opening_3_x
    .float  0.033333, 0.0, 0.0, 0.0, 1.433333, 0.050374
    .float  0.050374, 0.0, 1.466667, -0.005846, -0.005846, 24.866396
    .float  3.302646, -0.173383, -0.173383, 24.810406, 3.335234, -0.054227
    .float  -0.054227, -0.005574, 7.333333, 0.0, 0.0, 0.0

entry   opening_3_x_n
    .4byte  6

entry   opening_3_y
    .float  0.033333, 0.0, 0.0, 24.28512, 1.433333, 0.114969
    .float  0.114969, 14.181783, 1.466667, 0.711481, 0.711481, 0.886018
    .float  3.266669, -0.039516, -0.039516, 1.056286, 3.299257, 0.028082
    .float  0.028082, 16.149422, 7.333333, 0.0, 0.0, 16.150692

entry   opening_3_y_n
    .4byte  6

entry   opening_3_z
    .float  0.033333, 0.0, 0.0, -46.30887, 1.433333, -0.159743
    .float  -0.159743, -29.058666, 1.466667, -0.207052, -0.207052, -12.279685
    .float  3.302924, 0.030635, 0.030635, -12.35774, 3.335512, -0.010634
    .float  -0.010634, -22.777245, 7.333333, 0.0, 0.0, -22.778221

entry   opening_3_z_n
    .4byte  6

entry   opening_3_at_x
    .float  0.033333, 0.0, 0.0, -0.354572, 1.433333, -0.008194
    .float  -0.008194, -0.354572, 1.466667, 0.003737, 0.003737, -0.050955
    .float  7.333333, 0.0, 0.0, -0.051

entry   opening_3_at_x_n
    .4byte  4

entry   opening_3_at_y
    .float  0.033333, 0.0, 0.0, 11.181109, 1.433333, 0.0006
    .float  0.0006, 11.186613, 1.466667, 0.019015, 0.019015, 14.74091
    .float  7.333333, 0.0, 0.0, 14.734152

entry   opening_3_at_y_n
    .4byte  4

entry   opening_3_at_z
    .float  0.033333, 0.0, 0.0, 6.609209, 1.433333, 0.001082
    .float  0.001082, 6.609209, 1.466667, -0.000065, -0.000065, -3.890104
    .float  7.333333, 0.0, 0.0, -3.896068

entry   opening_3_at_z_n
    .4byte  4

entry   opening_3_view_ang
    .float  0.033333, 0.0, 0.0, 44.718132, 7.333333, 0.0
    .float  0.0, 44.718132

entry   opening_3_view_ang_n
    .4byte  2

entry   opening_3_zang
    .float  0.033333, 0.0, 0.0, 0.0, 1.433333, 0.001381
    .float  0.001381, 0.0, 1.466667, -0.001989, -0.001989, 13.419388
    .float  3.270213, 0.0061, 0.0061, 13.340327, 3.304425, 0.030549
    .float  0.030549, 0.066491, 7.333333, 0.0, 0.0, 0.0

entry   opening_3_zang_n
    .4byte  6

entry   sanman_opening_2_x
    .float  0.0, 0.0, 0.0, 8.106875, 2.766667, 0.002283
    .float  0.002283, 8.106875, 3.666667, 5.386464, 5.386464, 3.628888
    .float  6.0, 0.0, 0.0, 12.973203

entry   sanman_opening_2_x_n
    .4byte  4

entry   sanman_opening_2_y
    .float  0.0, 0.0, 0.0, 11.971262, 2.766667, 0.051755
    .float  0.051755, 11.971262, 3.666667, -0.18141, -0.18141, 12.161032
    .float  6.0, 0.0, 0.0, 11.384703

entry   sanman_opening_2_y_n
    .4byte  4

entry   sanman_opening_2_z
    .float  0.0, 0.0, 0.0, -27.818092, 2.766667, 0.028388
    .float  0.028388, -27.818092, 3.666667, 6.727359, 6.727359, -14.719803
    .float  6.0, 0.0, 0.0, -6.066299

entry   sanman_opening_2_z_n
    .4byte  4

entry   sanman_opening_2_at_x
    .float  0.0, 0.0, 0.0, -0.396356, 3.366667, 0.01601
    .float  0.01601, -3.116779, 6.0, 0.0, 0.0, -0.300294

entry   sanman_opening_2_at_x_n
    .4byte  3

entry   sanman_opening_2_at_y
    .float  0.0, 0.0, 0.0, 12.161453, 3.366667, 0.040607
    .float  0.040607, 12.305203, 6.0, 0.0, 0.0, 12.405097

entry   sanman_opening_2_at_y_n
    .4byte  3

entry   sanman_opening_2_at_z
    .float  0.0, 0.0, 0.0, 3.101081, 3.366667, -0.780815
    .float  -0.780815, -3.754479, 6.0, 0.0, 0.0, -1.58381

entry   sanman_opening_2_at_z_n
    .4byte  3

entry   sanman_opening_2_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   sanman_opening_2_view_ang_n
    .4byte  1

entry   sanman_opening_2_zang
    .space  16

entry   sanman_opening_2_zang_n
    .4byte  1

entry   nage_4_x
    .float  -0.333333, 0.0, 0.0, 42.251797, 2.4, 0.0
    .float  0.0, 42.251797

entry   nage_4_x_n
    .4byte  2

entry   nage_4_y
    .float  -0.333333, 0.0, 0.0, 14.877381, 2.4, 0.0
    .float  0.0, 14.877381

entry   nage_4_y_n
    .4byte  2

entry   nage_4_z
    .float  -0.333333, 0.0, 0.0, 7.600582, 2.4, 0.0
    .float  0.0, 7.600582

entry   nage_4_z_n
    .4byte  2

entry   nage_4_at_x
    .float  -0.333333, 0.0, 0.0, -0.265612, 2.4, 0.0
    .float  0.0, -0.265612

entry   nage_4_at_x_n
    .4byte  2

entry   nage_4_at_y
    .float  -0.333333, 0.0, 0.0, 10.555835, 2.4, 0.0
    .float  0.0, 12.131366

entry   nage_4_at_y_n
    .4byte  2

entry   nage_4_at_z
    .float  -0.333333, 0.0, 0.0, -6.807189, 1.00139, 0.248689
    .float  0.248689, -12.182365, 1.045788, 26.956966, 26.956966, -11.312441
    .float  2.4, 0.0, 0.0, -0.401796

entry   nage_4_at_z_n
    .4byte  4

entry   nage_4_view_ang
    .float  -0.333333, 0.0, 0.0, 27.626099, 2.4, 0.0
    .float  0.0, 45.0

entry   nage_4_view_ang_n
    .4byte  2

entry   nage_4_zang
    .float  -0.333333, 0.0, 0.0, 0.0, 2.4, 0.0
    .float  0.0, 0.0

entry   nage_4_zang_n
    .4byte  2

entry   nage_4_mirror_x
    .float  -0.333333, 0.0, 0.0, -41.643158, 2.4, 0.0
    .float  0.0, -41.643158

entry   nage_4_mirror_x_n
    .4byte  2

entry   nage_4_mirror_y
    .float  -0.333333, 0.0, 0.0, 14.877381, 2.4, 0.0
    .float  0.0, 14.877381

entry   nage_4_mirror_y_n
    .4byte  2

entry   nage_4_mirror_z
    .float  -0.333333, 0.0, 0.0, 7.600582, 2.4, 0.0
    .float  0.0, 7.600582

entry   nage_4_mirror_z_n
    .4byte  2

entry   nage_4_mirror_at_x
    .float  -0.333333, 0.0, 0.0, -0.265612, 2.4, 0.0
    .float  0.0, -0.265612

entry   nage_4_mirror_at_x_n
    .4byte  2

entry   nage_4_mirror_at_y
    .float  -0.333333, 0.0, 0.0, 10.555835, 2.4, 0.0
    .float  0.0, 12.131366

entry   nage_4_mirror_at_y_n
    .4byte  2

entry   nage_4_mirror_at_z
    .float  -0.333333, 0.0, 0.0, -6.807189, 1.00139, 0.248689
    .float  0.248689, -12.182365, 1.045788, 26.956966, 26.956966, -11.312441
    .float  2.4, 0.0, 0.0, -0.401796

entry   nage_4_mirror_at_z_n
    .4byte  4

entry   nage_4_mirror_view_ang
    .float  -0.333333, 0.0, 0.0, 27.626099, 2.4, 0.0
    .float  0.0, 45.0

entry   nage_4_mirror_view_ang_n
    .4byte  2

entry   nage_4_mirror_zang
    .float  -0.333333, 0.0, 0.0, 0.0, 2.4, 0.0
    .float  0.0, 0.0

entry   nage_4_mirror_zang_n
    .4byte  2

entry   nage_9_x
    .float  0.0, 0.0, 0.0, 35.77141, 4.466667, 0.0
    .float  0.0, 35.77141

entry   nage_9_x_n
    .4byte  2

entry   nage_9_y
    .float  0.0, 0.0, 0.0, 7.932889, 4.466667, 0.0
    .float  0.0, 7.932889

entry   nage_9_y_n
    .4byte  2

entry   nage_9_z
    .float  0.0, 0.0, 0.0, -35.73538, 4.466667, 0.0
    .float  0.0, -35.73538

entry   nage_9_z_n
    .4byte  2

entry   nage_9_at_x
    .float  0.0, 0.0, 0.0, 0.155174, 4.466667, 0.0
    .float  0.0, 0.155174

entry   nage_9_at_x_n
    .4byte  2

entry   nage_9_at_y
    .float  0.0, 0.0, 0.0, 13.16435, 1.033333, 0.021336
    .float  0.021336, 13.16435, 1.663467, -2.53438, -2.53438, 14.842886
    .float  2.327612, -2.313206, -2.313206, 5.440088, 4.466667, 0.0
    .float  0.0, 10.155962

entry   nage_9_at_y_n
    .4byte  5

entry   nage_9_at_z
    .float  0.0, -7.797567, -7.797567, -9.214298, 4.466667, 0.0
    .float  0.0, -19.50866

entry   nage_9_at_z_n
    .4byte  2

entry   nage_9_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   nage_9_view_ang_n
    .4byte  1

entry   nage_9_zang
    .space  16

entry   nage_9_zang_n
    .4byte  1

entry   nage_9_mirror_x
    .float  0.0, 0.0, 0.0, -35.236282, 4.466667, 0.0
    .float  0.0, -35.236282

entry   nage_9_mirror_x_n
    .4byte  2

entry   nage_9_mirror_y
    .float  0.0, 0.0, 0.0, 7.932889, 4.466667, 0.0
    .float  0.0, 7.932889

entry   nage_9_mirror_y_n
    .4byte  2

entry   nage_9_mirror_z
    .float  0.0, 0.0, 0.0, -35.73538, 4.466667, 0.0
    .float  0.0, -35.73538

entry   nage_9_mirror_z_n
    .4byte  2

entry   nage_9_mirror_at_x
    .float  0.0, 0.0, 0.0, 0.155174, 4.466667, 0.0
    .float  0.0, 0.155174

entry   nage_9_mirror_at_x_n
    .4byte  2

entry   nage_9_mirror_at_y
    .float  0.0, 0.0, 0.0, 13.16435, 1.033333, 0.021336
    .float  0.021336, 13.16435, 1.663467, -2.53438, -2.53438, 14.842886
    .float  2.327612, -2.313206, -2.313206, 5.440088, 4.466667, 0.0
    .float  0.0, 10.155962

entry   nage_9_mirror_at_y_n
    .4byte  5

entry   nage_9_mirror_at_z
    .float  0.0, -7.797567, -7.797567, -9.214298, 4.466667, 0.0
    .float  0.0, -19.50866

entry   nage_9_mirror_at_z_n
    .4byte  2

entry   nage_9_mirror_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   nage_9_mirror_view_ang_n
    .4byte  1

entry   nage_9_mirror_zang
    .space  16

entry   nage_9_mirror_zang_n
    .4byte  1

entry   mahler_opening_0_x
    .float  0.0, 0.0, 0.0, -3.448767, 4.366667, 4.150974
    .float  4.150974, 16.628336, 8.0, 0.0, 0.0, 12.164149

entry   mahler_opening_0_x_n
    .4byte  3

entry   mahler_opening_0_y
    .float  0.0, 0.0, 0.0, 18.012035, 2.566667, -5.017203
    .float  -5.017203, 5.027013, 5.666667, 0.226789, 0.226789, 9.839774
    .float  8.0, 0.0, 0.0, 9.939579

entry   mahler_opening_0_y_n
    .4byte  4

entry   mahler_opening_0_z
    .float  0.0, -3.774941, -3.774941, -11.732726, 8.0, 0.0
    .float  0.0, -8.294415

entry   mahler_opening_0_z_n
    .4byte  2

entry   mahler_opening_0_at_x
    .float  0.0, 0.0, 0.0, 0.0, 8.0, 0.0
    .float  0.0, 0.0

entry   mahler_opening_0_at_x_n
    .4byte  2

entry   mahler_opening_0_at_y
    .float  0.0, 0.0, 0.0, 14.862076, 8.0, 0.0
    .float  0.0, 12.336412

entry   mahler_opening_0_at_y_n
    .4byte  2

entry   mahler_opening_0_at_z
    .float  0.0, 0.0, 0.0, 1.687558, 8.0, 0.0
    .float  0.0, -2.287626

entry   mahler_opening_0_at_z_n
    .4byte  2

entry   mahler_opening_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 8.0, 0.0
    .float  0.0, 45.0

entry   mahler_opening_0_view_ang_n
    .4byte  2

entry   mahler_opening_0_zang
    .float  8.0, 0.0, 0.0, 0.0

entry   mahler_opening_0_zang_n
    .4byte  1

entry   nage_20_mirror_x
    .float  0.033333, 0.0, 0.0, -32.48433, 6.1, 0.0
    .float  0.0, -32.48433

entry   nage_20_mirror_x_n
    .4byte  2

entry   nage_20_mirror_y
    .float  0.033333, 0.0, 0.0, 34.29314, 6.1, 0.0
    .float  0.0, 34.293575

entry   nage_20_mirror_y_n
    .4byte  2

entry   nage_20_mirror_z
    .float  0.033333, 0.0, 0.0, 34.784718, 6.1, 0.0
    .float  0.0, 34.78512

entry   nage_20_mirror_z_n
    .4byte  2

entry   nage_20_mirror_at_x
    .float  0.033333, 0.0, 0.0, 0.127, 6.1, 0.0
    .float  0.0, 0.127

entry   nage_20_mirror_at_x_n
    .4byte  2

entry   nage_20_mirror_at_y
    .float  0.033333, -0.277945, -0.277945, 11.875854, 1.244083, 2.724045
    .float  2.724045, 12.804637, 2.166667, -2.171435, -2.171435, 17.68715
    .float  2.766667, -2.502805, -2.502805, 9.498446, 6.1, 0.0
    .float  0.0, 7.842782

entry   nage_20_mirror_at_y_n
    .4byte  5

entry   nage_20_mirror_at_z
    .float  0.024105, 2.983403, 2.983403, -6.897, 6.1, 0.0
    .float  0.0, 7.081719

entry   nage_20_mirror_at_z_n
    .4byte  2

entry   nage_20_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 2.414062, -6.946493
    .float  -6.946493, 44.89258, 2.766667, -27.658562, -27.658562, 26.012918
    .float  3.097629, 0.0, 0.0, 25.986103, 6.1, 0.0
    .float  0.0, 26.012918

entry   nage_20_mirror_view_ang_n
    .4byte  5

entry   nage_20_mirror_zang
    .float  0.033333, 0.0, 0.0, -0.000635, 6.1, 0.0
    .float  0.0, -0.000635

entry   nage_20_mirror_zang_n
    .4byte  2

entry   nage_20_x
    .float  0.033333, 0.0, 0.0, 31.935747, 6.1, 0.0
    .float  0.0, 31.935747

entry   nage_20_x_n
    .4byte  2

entry   nage_20_y
    .float  0.033333, 0.0, 0.0, 34.29314, 6.1, 0.0
    .float  0.0, 34.293575

entry   nage_20_y_n
    .4byte  2

entry   nage_20_z
    .float  0.033333, 0.0, 0.0, 34.784718, 6.1, 0.0
    .float  0.0, 34.78512

entry   nage_20_z_n
    .4byte  2

entry   nage_20_at_x
    .float  0.033333, 0.0, 0.0, 0.127, 6.1, 0.0
    .float  0.0, 0.127

entry   nage_20_at_x_n
    .4byte  2

entry   nage_20_at_y
    .float  0.033333, -0.277945, -0.277945, 11.875854, 1.244083, 2.724045
    .float  2.724045, 12.804637, 2.166667, -2.171435, -2.171435, 17.68715
    .float  2.766667, -2.502805, -2.502805, 9.498446, 6.1, 0.0
    .float  0.0, 7.842782

entry   nage_20_at_y_n
    .4byte  5

entry   nage_20_at_z
    .float  0.024105, 2.983403, 2.983403, -6.897, 6.1, 0.0
    .float  0.0, 7.081719

entry   nage_20_at_z_n
    .4byte  2

entry   nage_20_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 2.414062, -6.946493
    .float  -6.946493, 44.89258, 2.766667, -27.658562, -27.658562, 26.012918
    .float  3.097629, 0.0, 0.0, 25.986103, 6.1, 0.0
    .float  0.0, 26.012918

entry   nage_20_view_ang_n
    .4byte  5

entry   nage_20_zang
    .float  0.033333, 0.0, 0.0, -0.000635, 6.1, 0.0
    .float  0.0, -0.000635

entry   nage_20_zang_n
    .4byte  2

entry   nage_17_x
    .float  0.033333, -9.356716, -9.356716, -33.673992, 4.1, 0.0
    .float  0.0, -25.459242

entry   nage_17_x_n
    .4byte  2

entry   nage_17_y
    .float  0.033333, -8.060169, -8.060169, 43.65838, 4.1, 0.0
    .float  0.0, 9.883576

entry   nage_17_y_n
    .4byte  2

entry   nage_17_z
    .float  0.033333, -0.240198, -0.240198, -45.60218, 4.1, 0.0
    .float  0.0, -7.485768

entry   nage_17_z_n
    .4byte  2

entry   nage_17_at_x
    .float  0.033333, 0.0, 0.0, 0.026165, 4.1, 0.0
    .float  0.0, 0.026165

entry   nage_17_at_x_n
    .4byte  2

entry   nage_17_at_y
    .float  0.033333, 2.318102, 2.318102, 11.789195, 1.906075, -1.581248
    .float  -1.581248, 16.10466, 2.758445, 0.021152, 0.021152, 7.480118
    .float  4.1, 0.0, 0.0, 7.471113

entry   nage_17_at_y_n
    .4byte  4

entry   nage_17_at_z
    .float  0.033333, 0.0, 0.0, -4.564684, 4.1, 0.0
    .float  0.0, -10.076376

entry   nage_17_at_z_n
    .4byte  2

entry   nage_17_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 4.1, 0.0
    .float  0.0, 45.0

entry   nage_17_view_ang_n
    .4byte  2

entry   nage_17_zang
    .float  0.033333, 0.0, 0.0, 0.0, 4.1, 0.0
    .float  0.0, 0.0

entry   nage_17_zang_n
    .4byte  2

entry   nage_17_mirror_x
    .float  0.033333, 0.681668, 0.681668, 35.99003, 4.1, 0.0
    .float  0.0, 24.66487

entry   nage_17_mirror_x_n
    .4byte  2

entry   nage_17_mirror_y
    .float  0.033333, -8.060169, -8.060169, 43.65838, 4.1, 0.0
    .float  0.0, 9.883576

entry   nage_17_mirror_y_n
    .4byte  2

entry   nage_17_mirror_z
    .float  0.033333, -0.240198, -0.240198, -45.60218, 4.1, 0.0
    .float  0.0, -7.485768

entry   nage_17_mirror_z_n
    .4byte  2

entry   nage_17_mirror_at_x
    .float  0.033333, 0.0, 0.0, 0.026165, 4.1, 0.0
    .float  0.0, 0.026165

entry   nage_17_mirror_at_x_n
    .4byte  2

entry   nage_17_mirror_at_y
    .float  0.033333, 2.318102, 2.318102, 11.789195, 1.906075, -1.581248
    .float  -1.581248, 16.10466, 2.758445, 0.021152, 0.021152, 7.480118
    .float  4.1, 0.0, 0.0, 7.471113

entry   nage_17_mirror_at_y_n
    .4byte  4

entry   nage_17_mirror_at_z
    .float  0.033333, 0.0, 0.0, -4.564684, 4.1, 0.0
    .float  0.0, -10.076376

entry   nage_17_mirror_at_z_n
    .4byte  2

entry   nage_17_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 4.1, 0.0
    .float  0.0, 45.0

entry   nage_17_mirror_view_ang_n
    .4byte  2

entry   nage_17_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0, 4.1, 0.0
    .float  0.0, 0.0

entry   nage_17_mirror_zang_n
    .4byte  2

entry   nage_30_mirror_x
    .float  0.0, 0.0, 0.0, -39.030388, 0.866667, 11.427391
    .float  11.427391, -13.880043, 6.066667, 0.0, 0.0, 30.295784

entry   nage_30_mirror_x_n
    .4byte  3

entry   nage_30_mirror_y
    .float  0.0, 0.0, 0.0, 12.670809, 0.866667, 1.190282
    .float  1.190282, 30.412178, 6.066667, 0.0, 0.0, 19.891853

entry   nage_30_mirror_y_n
    .4byte  3

entry   nage_30_mirror_z
    .float  0.0, 0.0, 0.0, -7.56886, 0.866667, 2.734582
    .float  2.734582, 20.358444, 6.066667, 0.0, 0.0, 9.020939

entry   nage_30_mirror_z_n
    .4byte  3

entry   nage_30_mirror_at_x
    .float  0.0, 0.0, 0.0, 0.0, 4.266667, -0.995441
    .float  -0.995441, 0.0, 4.5, -2.488334, -2.488334, -4.479485
    .float  6.066667, 0.0, 0.0, -4.479

entry   nage_30_mirror_at_x_n
    .4byte  4

entry   nage_30_mirror_at_y
    .float  0.0, 0.0, 0.0, 8.588182, 4.266667, -0.615902
    .float  -0.615902, 8.588182, 4.5, -1.539546, -1.539546, 5.816623
    .float  6.066667, 0.0, 0.0, 5.817

entry   nage_30_mirror_at_y_n
    .4byte  4

entry   nage_30_mirror_at_z
    .float  0.0, 0.0, 0.0, -9.201, 4.266667, 1.746595
    .float  1.746595, -9.201, 4.5, 4.366667, 4.366667, -1.341321
    .float  6.066667, 0.0, 0.0, -1.341

entry   nage_30_mirror_at_z_n
    .4byte  4

entry   nage_30_mirror_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 4.266667, -3.55391
    .float  -3.55391, 45.0, 4.5, 0.0, 0.0, 29.007404
    .float  6.066667, 0.0, 0.0, 45.0

entry   nage_30_mirror_view_ang_n
    .4byte  4

entry   nage_30_mirror_zang
    .space  16

entry   nage_30_mirror_zang_n
    .4byte  1

entry   nage_30_x
    .float  0.0, 0.0, 0.0, 38.912994, 0.866667, -15.58982
    .float  -15.58982, 15.42155, 6.066667, 0.0, 0.0, -30.0699

entry   nage_30_x_n
    .4byte  3

entry   nage_30_y
    .float  0.0, 0.0, 0.0, 12.670809, 0.866667, 1.190282
    .float  1.190282, 30.412178, 6.066667, 0.0, 0.0, 19.891853

entry   nage_30_y_n
    .4byte  3

entry   nage_30_z
    .float  0.0, 0.0, 0.0, -7.56886, 0.866667, 2.734582
    .float  2.734582, 20.358444, 6.066667, 0.0, 0.0, 9.020939

entry   nage_30_z_n
    .4byte  3

entry   nage_30_at_x
    .float  0.0, 0.0, 0.0, 0.0, 4.266667, -0.995441
    .float  -0.995441, 0.0, 4.5, -2.488334, -2.488334, -4.479485
    .float  6.066667, 0.0, 0.0, -4.479

entry   nage_30_at_x_n
    .4byte  4

entry   nage_30_at_y
    .float  0.0, 0.0, 0.0, 8.588182, 4.266667, -0.615902
    .float  -0.615902, 8.588182, 4.5, -1.539546, -1.539546, 5.816623
    .float  6.066667, 0.0, 0.0, 5.817

entry   nage_30_at_y_n
    .4byte  4

entry   nage_30_at_z
    .float  0.0, 0.0, 0.0, -9.201, 4.266667, 1.746595
    .float  1.746595, -9.201, 4.5, 4.366667, 4.366667, -1.341321
    .float  6.066667, 0.0, 0.0, -1.341

entry   nage_30_at_z_n
    .4byte  4

entry   nage_30_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 4.266667, -3.55391
    .float  -3.55391, 45.0, 4.5, 0.0, 0.0, 29.007404
    .float  6.066667, 0.0, 0.0, 45.0

entry   nage_30_view_ang_n
    .4byte  4

entry   nage_30_zang
    .space  16

entry   nage_30_zang_n
    .4byte  1

entry   nage_16_mirror_x
    .float  0.033333, 0.0, 0.0, -19.081034, 3.833333, 0.0
    .float  0.0, -3.875214

entry   nage_16_mirror_x_n
    .4byte  2

entry   nage_16_mirror_y
    .float  0.033333, 0.0, 0.0, 29.96471, 3.833333, 0.0
    .float  0.0, 17.843914

entry   nage_16_mirror_y_n
    .4byte  2

entry   nage_16_mirror_z
    .float  0.033333, 0.0, 0.0, -31.462194, 3.833333, 0.0
    .float  0.0, -52.510303

entry   nage_16_mirror_z_n
    .4byte  2

entry   nage_16_mirror_at_x
    .float  0.033333, 0.0, 0.0, 0.050423, 3.833333, 0.0
    .float  0.0, 0.050423

entry   nage_16_mirror_at_x_n
    .4byte  2

entry   nage_16_mirror_at_y
    .float  0.033333, 7.54432, 7.54432, 10.480981, 3.833333, 0.0
    .float  0.0, 3.544843

entry   nage_16_mirror_at_y_n
    .4byte  2

entry   nage_16_mirror_at_z
    .float  0.033333, 0.0, 0.0, -6.407791, 1.866667, -0.00384
    .float  -0.00384, -6.407791, 1.9, -22.61065, -22.61065, -6.420615
    .float  3.833333, 0.0, 0.0, -21.312956

entry   nage_16_mirror_at_z_n
    .4byte  4

entry   nage_16_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_16_mirror_view_ang_n
    .4byte  1

entry   nage_16_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_16_mirror_zang_n
    .4byte  1

entry   nage_16_x
    .float  0.033333, 0.0, 0.0, 19.382887, 3.833333, 0.0
    .float  0.0, 4.236225

entry   nage_16_x_n
    .4byte  2

entry   nage_16_y
    .float  0.033333, 0.0, 0.0, 29.96471, 3.833333, 0.0
    .float  0.0, 17.843914

entry   nage_16_y_n
    .4byte  2

entry   nage_16_z
    .float  0.033333, 0.0, 0.0, -31.462194, 3.833333, 0.0
    .float  0.0, -52.510303

entry   nage_16_z_n
    .4byte  2

entry   nage_16_at_x
    .float  0.033333, 0.0, 0.0, 0.050423, 3.833333, 0.0
    .float  0.0, 0.050423

entry   nage_16_at_x_n
    .4byte  2

entry   nage_16_at_y
    .float  0.033333, 7.54432, 7.54432, 10.480981, 3.833333, 0.0
    .float  0.0, 3.544843

entry   nage_16_at_y_n
    .4byte  2

entry   nage_16_at_z
    .float  0.033333, 0.0, 0.0, -6.407791, 1.866667, -0.00384
    .float  -0.00384, -6.407791, 1.9, -22.61065, -22.61065, -6.420615
    .float  3.833333, 0.0, 0.0, -21.312956

entry   nage_16_at_z_n
    .4byte  4

entry   nage_16_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_16_view_ang_n
    .4byte  1

entry   nage_16_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_16_zang_n
    .4byte  1

entry   nage_18_x
    .float  0.0, 0.0, 0.0, 39.822777, 4.433333, 0.0
    .float  0.0, 39.822777

entry   nage_18_x_n
    .4byte  2

entry   nage_18_y
    .float  0.0, 0.0, 0.0, 21.14187, 4.433333, 0.0
    .float  0.0, 21.14187

entry   nage_18_y_n
    .4byte  2

entry   nage_18_z
    .float  0.0, 0.0, 0.0, 38.99795, 4.433333, 0.0
    .float  0.0, 38.99795

entry   nage_18_z_n
    .4byte  2

entry   nage_18_at_x
    .float  0.0, 0.0, 0.0, 0.275517, 2.066667, 0.610442
    .float  0.610442, 0.275517, 2.933333, 0.756604, 0.756604, 2.066147
    .float  4.433333, 0.0, 0.0, 2.066147

entry   nage_18_at_x_n
    .4byte  4

entry   nage_18_at_y
    .float  0.0, 0.0, 0.0, 12.869545, 2.066667, -2.33708
    .float  -2.33708, 12.869545, 2.933333, -2.400291, -2.400291, 6.01411
    .float  4.432449, 0.0, 0.0, 7.190978

entry   nage_18_at_y_n
    .4byte  4

entry   nage_18_at_z
    .float  0.0, 0.0, 0.0, 0.032095, 2.066667, 8.968389
    .float  8.968389, 0.032095, 2.876972, 10.64754, 10.64754, 14.872427
    .float  4.432912, 0.0, 0.0, 18.601013

entry   nage_18_at_z_n
    .4byte  4

entry   nage_18_view_ang
    .float  -0.006219, 0.0, 0.0, 36.1169, 2.033851, 0.004425
    .float  0.004425, 36.11253, 4.433333, 0.0, 0.0, 44.99999

entry   nage_18_view_ang_n
    .4byte  3

entry   nage_18_zang
    .space  16

entry   nage_18_zang_n
    .4byte  1

entry   nage_18_mirror_x
    .float  0.0, 0.0, 0.0, -30.374546, 4.433333, 0.0
    .float  0.0, -30.374546

entry   nage_18_mirror_x_n
    .4byte  2

entry   nage_18_mirror_y
    .float  0.0, 0.0, 0.0, 21.14187, 4.433333, 0.0
    .float  0.0, 21.14187

entry   nage_18_mirror_y_n
    .4byte  2

entry   nage_18_mirror_z
    .float  0.0, 0.0, 0.0, 38.99795, 4.433333, 0.0
    .float  0.0, 38.99795

entry   nage_18_mirror_z_n
    .4byte  2

entry   nage_18_mirror_at_x
    .float  0.0, 0.0, 0.0, 0.275517, 2.066667, 0.610442
    .float  0.610442, 0.275517, 2.933333, 0.756604, 0.756604, 2.066147
    .float  4.433333, 0.0, 0.0, 2.066147

entry   nage_18_mirror_at_x_n
    .4byte  4

entry   nage_18_mirror_at_y
    .float  0.0, 0.0, 0.0, 12.869545, 2.066667, -2.33708
    .float  -2.33708, 12.869545, 2.933333, -2.400291, -2.400291, 6.01411
    .float  4.432449, 0.0, 0.0, 7.190978

entry   nage_18_mirror_at_y_n
    .4byte  4

entry   nage_18_mirror_at_z
    .float  0.0, 0.0, 0.0, 0.032095, 2.066667, 8.968389
    .float  8.968389, 0.032095, 2.876972, 10.64754, 10.64754, 14.872427
    .float  4.432912, 0.0, 0.0, 18.601013

entry   nage_18_mirror_at_z_n
    .4byte  4

entry   nage_18_mirror_view_ang
    .float  -0.006219, 0.0, 0.0, 36.1169, 2.033851, 0.004425
    .float  0.004425, 36.11253, 4.433333, 0.0, 0.0, 44.99999

entry   nage_18_mirror_view_ang_n
    .4byte  3

entry   nage_18_mirror_zang
    .space  16

entry   nage_18_mirror_zang_n
    .4byte  1

entry   nage_3_mirror_x
    .float  0.033333, 0.0, 0.0, -27.84211, 2.133098, 0.016933
    .float  0.016933, -27.84211, 2.166431, -0.062349, -0.062349, -18.605465
    .float  4.666667, 0.0, 0.0, -18.605465

entry   nage_3_mirror_x_n
    .4byte  4

entry   nage_3_mirror_y
    .float  0.033333, 0.0, 0.0, 25.006756, 2.133098, -0.00103
    .float  -0.00103, 25.006756, 2.166431, 0.066682, 0.066682, 0.789142
    .float  4.666667, 0.0, 0.0, 0.789142

entry   nage_3_mirror_y_n
    .4byte  4

entry   nage_3_mirror_z
    .float  0.033333, 0.0, 0.0, -11.98469, 2.133098, 0.014348
    .float  0.014348, -11.98469, 2.166431, 0.024286, 0.024286, -24.032238
    .float  4.666667, 0.0, 0.0, -24.032238

entry   nage_3_mirror_z_n
    .4byte  4

entry   nage_3_mirror_at_x
    .float  0.033333, 0.0, 0.0, -0.018752, 4.666667, 0.0
    .float  0.0, -0.018752

entry   nage_3_mirror_at_x_n
    .4byte  2

entry   nage_3_mirror_at_y
    .float  0.033333, 0.0, 0.0, 11.552926, 2.133122, 0.000558
    .float  0.000558, 11.532685, 2.165828, -0.769368, -0.769368, 10.564447
    .float  4.666667, 0.0, 0.0, 9.583457

entry   nage_3_mirror_at_y_n
    .4byte  4

entry   nage_3_mirror_at_z
    .float  0.033333, 0.0, 0.0, -0.710696, 2.13253, 0.0
    .float  0.0, -0.7133, 2.165828, -3.735388, -3.735388, -5.46299
    .float  4.666667, 0.0, 0.0, -10.179282

entry   nage_3_mirror_at_z_n
    .4byte  4

entry   nage_3_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_3_mirror_view_ang_n
    .4byte  1

entry   nage_3_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_3_mirror_zang_n
    .4byte  1

entry   nage_3_x
    .float  0.033333, 0.0, 0.0, 26.053623, 2.134348, 0.016933
    .float  0.016933, 26.053623, 2.167681, -0.00087, -0.00087, 21.601831
    .float  4.666667, 0.0, 0.0, 21.601831

entry   nage_3_x_n
    .4byte  4

entry   nage_3_y
    .float  0.033333, 0.0, 0.0, 26.318958, 2.134348, -0.00103
    .float  -0.00103, 26.318958, 2.167681, 0.066682, 0.066682, 0.602374
    .float  4.666667, 0.0, 0.0, 0.602374

entry   nage_3_y_n
    .4byte  4

entry   nage_3_z
    .float  0.033333, 0.0, 0.0, -11.98469, 2.134348, 0.014348
    .float  0.014348, -11.98469, 2.167681, 0.024286, 0.024286, -24.032238
    .float  4.666667, 0.0, 0.0, -24.032238

entry   nage_3_z_n
    .4byte  4

entry   nage_3_at_x
    .float  0.033333, 0.0, 0.0, -0.018752, 4.666667, 0.0
    .float  0.0, -0.018752

entry   nage_3_at_x_n
    .4byte  2

entry   nage_3_at_y
    .float  0.033333, 0.0, 0.0, 11.552926, 2.13324, 0.000558
    .float  0.000558, 11.532685, 2.165945, -0.769404, -0.769404, 10.564447
    .float  4.666667, 0.0, 0.0, 9.583457

entry   nage_3_at_y_n
    .4byte  4

entry   nage_3_at_z
    .float  0.033333, 0.0, 0.0, -0.710696, 2.132648, 0.0
    .float  0.0, -0.7133, 2.165945, -3.735561, -3.735561, -5.46299
    .float  4.666667, 0.0, 0.0, -10.179282

entry   nage_3_at_z_n
    .4byte  4

entry   nage_3_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_3_view_ang_n
    .4byte  1

entry   nage_3_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_3_zang_n
    .4byte  1

entry   nage_28_mirror_x
    .float  0.033333, 0.0, 0.0, 34.11874, 1.933153, -0.22551
    .float  -0.22551, 34.02871, 1.966667, -0.031885, -0.031885, 27.3345
    .float  4.4, 0.0, 0.0, 34.102192

entry   nage_28_mirror_x_n
    .4byte  4

entry   nage_28_mirror_y
    .float  0.033333, 0.0, 0.0, 36.475597, 1.933153, -0.003712
    .float  -0.003712, 36.361126, 1.966667, -0.025904, -0.025904, 3.717146
    .float  4.4, 0.0, 0.0, 11.873077

entry   nage_28_mirror_y_n
    .4byte  4

entry   nage_28_mirror_z
    .float  0.033333, 0.0, 0.0, -18.181705, 1.933153, -0.061106
    .float  -0.061106, -18.221205, 1.966667, -0.046611, -0.046611, 8.904894
    .float  4.4, 0.0, 0.0, -4.28342

entry   nage_28_mirror_z_n
    .4byte  4

entry   nage_28_mirror_at_x
    .float  0.033333, 0.0, 0.0, -0.081861, 1.9, 0.0
    .float  0.0, -0.081861, 1.966667, 0.0, 0.0, -0.081861

entry   nage_28_mirror_at_x_n
    .4byte  3

entry   nage_28_mirror_at_y
    .float  0.033333, 0.0, 0.0, 8.107441, 1.9, 0.0
    .float  0.0, 8.107441, 1.966667, 0.0, 0.0, 8.107441

entry   nage_28_mirror_at_y_n
    .4byte  3

entry   nage_28_mirror_at_z
    .float  0.033333, 0.0, 0.0, -8.590509, 1.93272, -0.001961
    .float  -0.001961, -8.653146, 1.966667, 0.0, 0.0, -14.574852

entry   nage_28_mirror_at_z_n
    .4byte  3

entry   nage_28_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 1.9, 0.0
    .float  0.0, 45.0

entry   nage_28_mirror_view_ang_n
    .4byte  2

entry   nage_28_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_28_mirror_zang_n
    .4byte  1

entry   nage_28_x
    .float  0.033333, 0.0, 0.0, -33.63558, 1.933153, -0.22551
    .float  -0.22551, -33.72561, 1.966667, -0.031885, -0.031885, -22.621819
    .float  4.4, 0.0, 0.0, -28.863708

entry   nage_28_x_n
    .4byte  4

entry   nage_28_y
    .float  0.033333, 0.0, 0.0, 36.475597, 1.933153, -0.003712
    .float  -0.003712, 36.361126, 1.966667, -0.025904, -0.025904, 3.717146
    .float  4.4, 0.0, 0.0, 11.873077

entry   nage_28_y_n
    .4byte  4

entry   nage_28_z
    .float  0.033333, 0.0, 0.0, -18.181705, 1.933153, -0.061106
    .float  -0.061106, -18.221205, 1.966667, -0.046611, -0.046611, 8.904894
    .float  4.4, 0.0, 0.0, -4.28342

entry   nage_28_z_n
    .4byte  4

entry   nage_28_at_x
    .float  0.033333, 0.0, 0.0, -0.081861, 1.9, 0.0
    .float  0.0, -0.081861, 1.966667, 0.0, 0.0, -0.081861

entry   nage_28_at_x_n
    .4byte  3

entry   nage_28_at_y
    .float  0.033333, 0.0, 0.0, 8.107441, 1.9, 0.0
    .float  0.0, 8.107441, 1.966667, 0.0, 0.0, 8.107441

entry   nage_28_at_y_n
    .4byte  3

entry   nage_28_at_z
    .float  0.033333, 0.0, 0.0, -8.590509, 1.93272, -0.001961
    .float  -0.001961, -8.653146, 1.966667, 0.0, 0.0, -14.574852

entry   nage_28_at_z_n
    .4byte  3

entry   nage_28_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 1.9, 0.0
    .float  0.0, 45.0

entry   nage_28_view_ang_n
    .4byte  2

entry   nage_28_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_28_zang_n
    .4byte  1

entry   nage_10_mirror_x
    .float  0.033333, 0.0, 0.0, 32.40579, 5.0, 0.0
    .float  0.0, 32.40579

entry   nage_10_mirror_x_n
    .4byte  2

entry   nage_10_mirror_y
    .float  0.033333, -0.021532, -0.021532, 29.155315, 5.0, 0.0
    .float  0.0, 14.957937

entry   nage_10_mirror_y_n
    .4byte  2

entry   nage_10_mirror_z
    .float  0.033333, 0.0, 0.0, 15.016844, 5.0, 0.0
    .float  0.0, 15.016844

entry   nage_10_mirror_z_n
    .4byte  2

entry   nage_10_mirror_at_x
    .float  0.033333, 0.0, 0.0, 1.036978, 5.0, 0.0
    .float  0.0, 1.036978

entry   nage_10_mirror_at_x_n
    .4byte  2

entry   nage_10_mirror_at_y
    .float  0.033333, 0.0, 0.0, 9.089384, 5.0, 0.0
    .float  0.0, 9.089384

entry   nage_10_mirror_at_y_n
    .4byte  2

entry   nage_10_mirror_at_z
    .float  0.033333, 0.0, 0.0, -6.624657, 5.0, 0.0
    .float  0.0, -6.624657

entry   nage_10_mirror_at_z_n
    .4byte  2

entry   nage_10_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 2.234515, -0.008937
    .float  -0.008937, 45.0, 2.833333, -21.395508, -21.395508, 31.469133
    .float  3.109145, 0.0, 0.0, 31.445415, 5.0, 0.0
    .float  0.0, 31.469133

entry   nage_10_mirror_view_ang_n
    .4byte  5

entry   nage_10_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0, 5.0, 0.0
    .float  0.0, 0.0

entry   nage_10_mirror_zang_n
    .4byte  2

entry   nage_10_x
    .float  0.033333, 0.0, 0.0, -28.392553, 5.0, 0.0
    .float  0.0, -28.392553

entry   nage_10_x_n
    .4byte  2

entry   nage_10_y
    .float  0.033333, -0.021532, -0.021532, 29.155315, 5.0, 0.0
    .float  0.0, 14.957937

entry   nage_10_y_n
    .4byte  2

entry   nage_10_z
    .float  0.033333, 0.0, 0.0, 15.016844, 5.0, 0.0
    .float  0.0, 15.016844

entry   nage_10_z_n
    .4byte  2

entry   nage_10_at_x
    .float  0.033333, 0.0, 0.0, 1.036978, 5.0, 0.0
    .float  0.0, 1.036978

entry   nage_10_at_x_n
    .4byte  2

entry   nage_10_at_y
    .float  0.033333, 0.0, 0.0, 9.089384, 5.0, 0.0
    .float  0.0, 9.089384

entry   nage_10_at_y_n
    .4byte  2

entry   nage_10_at_z
    .float  0.033333, 0.0, 0.0, -6.624657, 5.0, 0.0
    .float  0.0, -6.624657

entry   nage_10_at_z_n
    .4byte  2

entry   nage_10_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 2.234515, -0.008937
    .float  -0.008937, 45.0, 2.833333, -21.395508, -21.395508, 31.469133
    .float  3.109145, 0.0, 0.0, 31.445415, 5.0, 0.0
    .float  0.0, 31.469133

entry   nage_10_view_ang_n
    .4byte  5

entry   nage_10_zang
    .float  0.033333, 0.0, 0.0, 0.0, 5.0, 0.0
    .float  0.0, 0.0

entry   nage_10_zang_n
    .4byte  2

entry   kuhn_opening_2_x
    .float  0.0, 0.0, 0.0, 21.281664, 4.173913, 0.0
    .float  0.0, 21.281317

entry   kuhn_opening_2_x_n
    .4byte  2

entry   kuhn_opening_2_y
    .float  0.0, 0.0, 0.0, 14.809, 4.173913, 0.0
    .float  0.0, 14.80851

entry   kuhn_opening_2_y_n
    .4byte  2

entry   kuhn_opening_2_z
    .float  0.0, 0.0, 0.0, -12.801089, 4.173913, 0.0
    .float  0.0, -12.801066

entry   kuhn_opening_2_z_n
    .4byte  2

entry   kuhn_opening_2_at_x
    .float  0.0, 0.0, 0.0, 0.0, 4.173913, 0.0
    .float  0.0, -0.028725

entry   kuhn_opening_2_at_x_n
    .4byte  2

entry   kuhn_opening_2_at_y
    .float  0.0, 0.0, 0.0, 10.236643, 4.173913, 0.0
    .float  0.0, 13.019258

entry   kuhn_opening_2_at_y_n
    .4byte  2

entry   kuhn_opening_2_at_z
    .float  0.0, -10.345818, -10.345818, 14.163, 1.899283, -0.005469
    .float  -0.005469, 1.493702, 3.549729, -3.927046, -3.927046, 0.149954
    .float  3.917905, 0.412096, 0.412096, -2.34565, 4.179437, 0.010937
    .float  0.010937, -2.326815

entry   kuhn_opening_2_at_z_n
    .4byte  5

entry   kuhn_opening_2_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 1.944425, 0.005948
    .float  0.005948, 45.0, 4.173913, 0.0, 0.0, 25.310757

entry   kuhn_opening_2_view_ang_n
    .4byte  3

entry   kuhn_opening_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 1.582609, 0.0
    .float  0.0, 0.0

entry   kuhn_opening_2_zang_n
    .4byte  2

entry   kuhn_opening_0_x
    .float  0.0, 0.0, 0.0, 20.135693, 8.0, 0.0
    .float  0.0, 20.135693

entry   kuhn_opening_0_x_n
    .4byte  2

entry   kuhn_opening_0_y
    .float  0.0, 0.0, 0.0, 3.076119, 8.0, 0.0
    .float  0.0, 3.076119

entry   kuhn_opening_0_y_n
    .4byte  2

entry   kuhn_opening_0_z
    .float  0.0, 0.0, 0.0, -9.622424, 8.0, 0.0
    .float  0.0, -9.622424

entry   kuhn_opening_0_z_n
    .4byte  2

entry   kuhn_opening_0_at_x
    .float  0.0, 0.0, 0.0, 0.061, 5.333333, 0.0
    .float  0.0, 0.061, 8.0, 0.0, 0.0, 0.061

entry   kuhn_opening_0_at_x_n
    .4byte  3

entry   kuhn_opening_0_at_y
    .float  0.0, 0.0, 0.0, 9.364273, 5.333333, 0.0
    .float  0.0, 9.364273, 8.0, 0.0, 0.0, 9.364273

entry   kuhn_opening_0_at_y_n
    .4byte  3

entry   kuhn_opening_0_at_z
    .float  0.0, 0.0, 0.0, 8.242, 3.833333, 0.010546
    .float  0.010546, 8.23953, 5.333333, 0.000932, 0.000932, -1.136216
    .float  8.0, 0.0, 0.0, -1.136216

entry   kuhn_opening_0_at_z_n
    .4byte  4

entry   kuhn_opening_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   kuhn_opening_0_view_ang_n
    .4byte  1

entry   kuhn_opening_0_zang
    .float  0.0, 0.0, 0.0, 9.631748, 8.0, 0.0
    .float  0.0, 9.631748

entry   kuhn_opening_0_zang_n
    .4byte  2

entry   nage_21_x
    .float  0.033333, 0.0, 0.0, 28.554081, 5.666667, 0.0
    .float  0.0, 28.554081

entry   nage_21_x_n
    .4byte  2

entry   nage_21_y
    .float  0.033333, 0.0, 0.0, 11.487688, 5.666667, 0.0
    .float  0.0, 11.488

entry   nage_21_y_n
    .4byte  2

entry   nage_21_z
    .float  0.033333, 0.0, 0.0, 18.154394, 5.666667, 0.0
    .float  0.0, 18.154394

entry   nage_21_z_n
    .4byte  2

entry   nage_21_at_x
    .float  0.033333, 0.0, 0.0, 0.034934, 5.666667, 0.0
    .float  0.0, 0.034934

entry   nage_21_at_x_n
    .4byte  2

entry   nage_21_at_y
    .float  0.033333, 0.0, 0.0, 10.929532, 1.463913, 0.978256
    .float  0.978256, 11.387129, 2.328078, 0.0, 0.0, 39.37659
    .float  3.5, 3.99359, 3.99359, 6.30634, 5.666667, 0.0
    .float  0.0, 10.635692

entry   nage_21_at_y_n
    .4byte  5

entry   nage_21_at_z
    .float  0.033333, 0.0, 0.0, -9.064261, 2.5, 1.6921
    .float  1.6921, -7.869199, 3.5, 7.715463, 7.715463, 0.462477
    .float  5.666667, 0.0, 0.0, 16.563099

entry   nage_21_at_z_n
    .4byte  4

entry   nage_21_view_ang
    .float  0.033333, 0.0, 0.0, 37.171417, 1.482292, 0.002302
    .float  0.002302, 37.156494, 5.666667, 0.0, 0.0, 44.664314

entry   nage_21_view_ang_n
    .4byte  3

entry   nage_21_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_21_zang_n
    .4byte  1

entry   nage_21_mirror_x
    .float  0.033333, 0.0, 0.0, -29.202106, 5.666667, 0.0
    .float  0.0, -29.202106

entry   nage_21_mirror_x_n
    .4byte  2

entry   nage_21_mirror_y
    .float  0.033333, 0.0, 0.0, 11.487688, 5.666667, 0.0
    .float  0.0, 11.488

entry   nage_21_mirror_y_n
    .4byte  2

entry   nage_21_mirror_z
    .float  0.033333, 0.0, 0.0, 18.154394, 5.666667, 0.0
    .float  0.0, 18.154394

entry   nage_21_mirror_z_n
    .4byte  2

entry   nage_21_mirror_at_x
    .float  0.033333, 0.0, 0.0, 0.034934, 5.666667, 0.0
    .float  0.0, 0.034934

entry   nage_21_mirror_at_x_n
    .4byte  2

entry   nage_21_mirror_at_y
    .float  0.033333, 0.0, 0.0, 10.929532, 1.463913, 0.978256
    .float  0.978256, 11.387129, 2.328078, 0.0, 0.0, 39.37659
    .float  3.5, 3.99359, 3.99359, 6.30634, 5.666667, 0.0
    .float  0.0, 10.635692

entry   nage_21_mirror_at_y_n
    .4byte  5

entry   nage_21_mirror_at_z
    .float  0.033333, 0.0, 0.0, -9.064261, 2.5, 1.6921
    .float  1.6921, -7.869199, 3.5, 7.715463, 7.715463, 0.462477
    .float  5.666667, 0.0, 0.0, 16.563099

entry   nage_21_mirror_at_z_n
    .4byte  4

entry   nage_21_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 37.171417, 1.482292, 0.002302
    .float  0.002302, 37.156494, 5.666667, 0.0, 0.0, 44.664314

entry   nage_21_mirror_view_ang_n
    .4byte  3

entry   nage_21_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_21_mirror_zang_n
    .4byte  1

entry   nage_25_mirror_x
    .float  0.033333, 0.0, 0.0, -25.64231, 3.666667, 0.0
    .float  0.0, -25.64231

entry   nage_25_mirror_x_n
    .4byte  2

entry   nage_25_mirror_y
    .float  0.033333, 0.0, 0.0, 25.220303, 3.666667, 0.0
    .float  0.0, 25.220303

entry   nage_25_mirror_y_n
    .4byte  2

entry   nage_25_mirror_z
    .float  0.033333, 0.0, 0.0, 17.295216, 3.666667, 0.0
    .float  0.0, 17.295216

entry   nage_25_mirror_z_n
    .4byte  2

entry   nage_25_mirror_at_x
    .float  0.033333, 0.0, 0.0, 0.014511, 3.666667, 0.0
    .float  0.0, 0.014511

entry   nage_25_mirror_at_x_n
    .4byte  2

entry   nage_25_mirror_at_y
    .float  0.033333, 0.0, 0.0, 12.262355, 3.666667, 0.0
    .float  0.0, 12.262355

entry   nage_25_mirror_at_y_n
    .4byte  2

entry   nage_25_mirror_at_z
    .float  0.033333, 0.0, 0.0, -4.810485, 1.68446, -0.01524
    .float  -0.01524, -4.810485, 2.134546, 0.0, 0.0, -0.009311

entry   nage_25_mirror_at_z_n
    .4byte  3

entry   nage_25_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.080215, 1.639865, -6.99764
    .float  -6.99764, 45.080215, 1.839865, -6.237144, -6.237144, 29.952183
    .float  3.666667, 0.0, 0.0, 29.952183

entry   nage_25_mirror_view_ang_n
    .4byte  4

entry   nage_25_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0, 3.666667, 0.0
    .float  0.0, 0.0

entry   nage_25_mirror_zang_n
    .4byte  2

entry   nage_25_x
    .float  0.033333, 0.0, 0.0, 25.616415, 3.666667, 0.0
    .float  0.0, 25.616415

entry   nage_25_x_n
    .4byte  2

entry   nage_25_y
    .float  0.033333, 0.0, 0.0, 25.220303, 3.666667, 0.0
    .float  0.0, 25.220303

entry   nage_25_y_n
    .4byte  2

entry   nage_25_z
    .float  0.033333, 0.0, 0.0, 17.295216, 3.666667, 0.0
    .float  0.0, 17.295216

entry   nage_25_z_n
    .4byte  2

entry   nage_25_at_x
    .float  0.033333, 0.0, 0.0, 0.014511, 3.666667, 0.0
    .float  0.0, 0.014511

entry   nage_25_at_x_n
    .4byte  2

entry   nage_25_at_y
    .float  0.033333, 0.0, 0.0, 12.262355, 3.666667, 0.0
    .float  0.0, 12.262355

entry   nage_25_at_y_n
    .4byte  2

entry   nage_25_at_z
    .float  0.033333, 0.0, 0.0, -4.810485, 1.68446, -0.01524
    .float  -0.01524, -4.810485, 2.134546, 0.0, 0.0, -0.009311

entry   nage_25_at_z_n
    .4byte  3

entry   nage_25_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 1.617997, -7.083384
    .float  -7.083384, 45.0, 1.817997, -6.170568, -6.170568, 30.273022
    .float  3.666667, 0.0, 0.0, 30.273022

entry   nage_25_view_ang_n
    .4byte  4

entry   nage_25_zang
    .float  0.033333, 0.0, 0.0, 0.0, 3.666667, 0.0
    .float  0.0, 0.0

entry   nage_25_zang_n
    .4byte  2

entry   nage_22_x
    .float  -0.333333, 0.0, 0.0, 33.756615, 6.2, 0.0
    .float  0.0, 33.756615

entry   nage_22_x_n
    .4byte  2

entry   nage_22_y
    .float  -0.333333, 0.0, 0.0, 23.76876, 6.2, 0.0
    .float  0.0, 23.76876

entry   nage_22_y_n
    .4byte  2

entry   nage_22_z
    .float  -0.333333, 0.0, 0.0, -40.535767, 6.2, 0.0
    .float  0.0, -40.535767

entry   nage_22_z_n
    .4byte  2

entry   nage_22_at_x
    .float  -0.333333, 0.0, 0.0, -0.505813, 6.2, 0.0
    .float  0.0, -0.505813

entry   nage_22_at_x_n
    .4byte  2

entry   nage_22_at_y
    .float  -0.333333, 0.0, 0.0, 11.345433, 3.8, -0.552566
    .float  -0.552566, 11.345433, 6.2, 0.0, 0.0, 7.735332

entry   nage_22_at_y_n
    .4byte  3

entry   nage_22_at_z
    .float  -0.333333, -8.25431, -8.25431, -8.060353, 6.207938, -0.024232
    .float  -0.024232, -32.70922

entry   nage_22_at_z_n
    .4byte  2

entry   nage_22_view_ang
    .float  -0.333333, 0.0, 0.0, 35.25868, 2.603526, -2.739218
    .float  -2.739218, 35.099705, 3.166667, -9.568769, -9.568769, 26.31057
    .float  3.526202, -0.137724, -0.137724, 26.270828, 6.2, 0.0
    .float  0.0, 33.579697

entry   nage_22_view_ang_n
    .4byte  5

entry   nage_22_zang
    .float  -0.333333, 0.0, 0.0, 0.0

entry   nage_22_zang_n
    .4byte  1

entry   nage_22_mirror_x
    .float  -0.333333, 0.0, 0.0, -36.010338, 6.2, 0.0
    .float  0.0, -36.010338

entry   nage_22_mirror_x_n
    .4byte  2

entry   nage_22_mirror_y
    .float  -0.333333, 0.0, 0.0, 23.76876, 6.2, 0.0
    .float  0.0, 23.76876

entry   nage_22_mirror_y_n
    .4byte  2

entry   nage_22_mirror_z
    .float  -0.333333, 0.0, 0.0, -40.535767, 6.2, 0.0
    .float  0.0, -40.535767

entry   nage_22_mirror_z_n
    .4byte  2

entry   nage_22_mirror_at_x
    .float  -0.333333, 0.0, 0.0, -0.505813, 6.2, 0.0
    .float  0.0, -0.505813

entry   nage_22_mirror_at_x_n
    .4byte  2

entry   nage_22_mirror_at_y
    .float  -0.333333, 0.0, 0.0, 11.345433, 3.8, -0.338216
    .float  -0.338216, 11.345433, 6.2, 0.0, 0.0, 9.135758

entry   nage_22_mirror_at_y_n
    .4byte  3

entry   nage_22_mirror_at_z
    .float  -0.333333, -8.25431, -8.25431, -8.060353, 6.207938, -0.024232
    .float  -0.024232, -32.70922

entry   nage_22_mirror_at_z_n
    .4byte  2

entry   nage_22_mirror_view_ang
    .float  -0.333333, 0.0, 0.0, 31.980663, 2.613341, -2.739218
    .float  -2.739218, 33.290234, 3.166667, -7.68946, -7.68946, 26.31057
    .float  3.526202, -0.137724, -0.137724, 26.270828, 6.2, 0.0
    .float  0.0, 27.626099

entry   nage_22_mirror_view_ang_n
    .4byte  5

entry   nage_22_mirror_zang
    .float  -0.333333, 0.0, 0.0, 0.0

entry   nage_22_mirror_zang_n
    .4byte  1

entry   nage_12_x
    .float  0.0, 0.0, 0.0, -5.779348, 2.666667, 0.0
    .float  0.0, -5.779348

entry   nage_12_x_n
    .4byte  2

entry   nage_12_y
    .float  0.0, 0.0, 0.0, 25.370718, 2.666667, 0.0
    .float  0.0, 25.370718

entry   nage_12_y_n
    .4byte  2

entry   nage_12_z
    .float  0.0, 0.0, 0.0, 16.419617, 2.666667, 0.0
    .float  0.0, 16.419617

entry   nage_12_z_n
    .4byte  2

entry   nage_12_at_x
    .float  0.0, 0.0, 0.0, 0.023551, 2.666667, 0.0
    .float  0.0, 0.023551

entry   nage_12_at_x_n
    .4byte  2

entry   nage_12_at_y
    .float  0.0, 0.0, 0.0, 13.851175, 2.666667, 0.0
    .float  0.0, 13.851175

entry   nage_12_at_y_n
    .4byte  2

entry   nage_12_at_z
    .float  0.0, 0.0, 0.0, 1.684936, 2.666667, 0.0
    .float  0.0, 1.684936

entry   nage_12_at_z_n
    .4byte  2

entry   nage_12_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   nage_12_view_ang_n
    .4byte  1

entry   nage_12_zang
    .space  16

entry   nage_12_zang_n
    .4byte  1

entry   nage_12_mirror_x
    .float  0.0, 0.0, 0.0, 21.407104, 2.666667, 0.0
    .float  0.0, 21.407104

entry   nage_12_mirror_x_n
    .4byte  2

entry   nage_12_mirror_y
    .float  0.0, 0.0, 0.0, 23.81744, 2.666667, 0.0
    .float  0.0, 23.81744

entry   nage_12_mirror_y_n
    .4byte  2

entry   nage_12_mirror_z
    .float  0.0, 0.0, 0.0, -18.962856, 2.666667, 0.0
    .float  0.0, -18.962856

entry   nage_12_mirror_z_n
    .4byte  2

entry   nage_12_mirror_at_x
    .float  0.0, 0.0, 0.0, 4.97305, 2.666667, 0.0
    .float  0.0, 4.97305

entry   nage_12_mirror_at_x_n
    .4byte  2

entry   nage_12_mirror_at_y
    .float  0.0, 0.0, 0.0, 11.816351, 2.666667, 0.0
    .float  0.0, 11.816351

entry   nage_12_mirror_at_y_n
    .4byte  2

entry   nage_12_mirror_at_z
    .float  0.0, 0.0, 0.0, -7.7507, 2.666667, 0.0
    .float  0.0, -7.7507

entry   nage_12_mirror_at_z_n
    .4byte  2

entry   nage_12_mirror_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   nage_12_mirror_view_ang_n
    .4byte  1

entry   nage_12_mirror_zang
    .space  16

entry   nage_12_mirror_zang_n
    .4byte  1

entry   nage_29_mirror_x
    .float  0.045958, 0.0, 0.0, 31.46359, 8.345958, 0.0
    .float  0.0, 31.46359

entry   nage_29_mirror_x_n
    .4byte  2

entry   nage_29_mirror_y
    .float  0.033333, 0.0, 0.0, 26.254131, 8.333333, 0.0
    .float  0.0, 26.254131

entry   nage_29_mirror_y_n
    .4byte  2

entry   nage_29_mirror_z
    .float  0.033333, 0.0, 0.0, -14.155557, 8.333333, 0.0
    .float  0.0, -14.155557

entry   nage_29_mirror_z_n
    .4byte  2

entry   nage_29_mirror_at_x
    .float  0.033333, 0.0, 0.0, -0.195869, 8.333333, 0.0
    .float  0.0, -0.195869

entry   nage_29_mirror_at_x_n
    .4byte  2

entry   nage_29_mirror_at_y
    .float  0.033333, 1.13107, 1.13107, 12.650609, 8.333333, 0.0
    .float  0.0, 6.985764

entry   nage_29_mirror_at_y_n
    .4byte  2

entry   nage_29_mirror_at_z
    .float  0.033333, 0.0, 0.0, -8.268901, 8.333333, 0.0
    .float  0.0, -8.268901

entry   nage_29_mirror_at_z_n
    .4byte  2

entry   nage_29_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 4.533333, -4.013077
    .float  -4.013077, 44.942917, 5.3, -18.503603, -18.503603, 31.999144
    .float  5.684809, 0.0, 0.0, 31.771158, 8.333333, 0.0
    .float  0.0, 31.999144

entry   nage_29_mirror_view_ang_n
    .4byte  5

entry   nage_29_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0, 4.533333, 0.0
    .float  0.0, 0.0

entry   nage_29_mirror_zang_n
    .4byte  2

entry   nage_29_x
    .float  0.045958, 0.0, 0.0, -32.67478, 8.345958, 0.0
    .float  0.0, -32.67478

entry   nage_29_x_n
    .4byte  2

entry   nage_29_y
    .float  0.033333, 0.0, 0.0, 26.254131, 8.333333, 0.0
    .float  0.0, 26.254131

entry   nage_29_y_n
    .4byte  2

entry   nage_29_z
    .float  0.033333, 0.0, 0.0, -14.155557, 8.333333, 0.0
    .float  0.0, -14.155557

entry   nage_29_z_n
    .4byte  2

entry   nage_29_at_x
    .float  0.033333, 0.0, 0.0, -0.195869, 8.333333, 0.0
    .float  0.0, -0.195869

entry   nage_29_at_x_n
    .4byte  2

entry   nage_29_at_y
    .float  0.033333, 1.13107, 1.13107, 12.650609, 8.333333, 0.0
    .float  0.0, 6.985764

entry   nage_29_at_y_n
    .4byte  2

entry   nage_29_at_z
    .float  0.033333, 0.0, 0.0, -8.268901, 8.333333, 0.0
    .float  0.0, -8.268901

entry   nage_29_at_z_n
    .4byte  2

entry   nage_29_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 4.533333, -4.013077
    .float  -4.013077, 44.942917, 5.3, -18.503603, -18.503603, 31.999144
    .float  5.684809, 0.0, 0.0, 31.771158, 8.333333, 0.0
    .float  0.0, 31.999144

entry   nage_29_view_ang_n
    .4byte  5

entry   nage_29_zang
    .float  0.033333, 0.0, 0.0, 0.0, 4.533333, 0.0
    .float  0.0, 0.0

entry   nage_29_zang_n
    .4byte  2

entry   nage_23_mirror_x
    .float  0.033333, 0.0, 0.0, -51.59994, 5.466667, 0.0
    .float  0.0, -51.59994

entry   nage_23_mirror_x_n
    .4byte  2

entry   nage_23_mirror_y
    .float  0.033333, 0.0, 0.0, 47.83176, 5.466667, 0.0
    .float  0.0, 47.83176

entry   nage_23_mirror_y_n
    .4byte  2

entry   nage_23_mirror_z
    .float  0.033333, 0.0, 0.0, 0.21932, 5.466667, 0.0
    .float  0.0, 0.21932

entry   nage_23_mirror_z_n
    .4byte  2

entry   nage_23_mirror_at_x
    .float  0.033333, 0.012948, 0.012948, -0.099892, 5.466667, 0.0
    .float  0.0, -0.099892

entry   nage_23_mirror_at_x_n
    .4byte  2

entry   nage_23_mirror_at_y
    .float  0.033333, -0.001794, -0.001794, 11.602357, 3.418439, -2.132087
    .float  -2.132087, 10.258895, 5.466667, 0.0, 0.0, 8.715207

entry   nage_23_mirror_at_y_n
    .4byte  3

entry   nage_23_mirror_at_z
    .float  0.033333, 0.0, 0.0, -5.61142, 5.466667, 0.0
    .float  0.0, -5.611418

entry   nage_23_mirror_at_z_n
    .4byte  2

entry   nage_23_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 40.381367, 3.205644, -5.680429
    .float  -5.680429, 40.381367, 3.544039, -36.759354, -36.759354, 25.057686
    .float  3.748843, 0.001583, 0.001583, 25.03238, 5.466667, 0.0
    .float  0.0, 25.06073

entry   nage_23_mirror_view_ang_n
    .4byte  5

entry   nage_23_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_23_mirror_zang_n
    .4byte  1

entry   nage_23_x
    .float  0.033333, 0.0, 0.0, 43.667732, 5.466667, 0.0
    .float  0.0, 43.667732

entry   nage_23_x_n
    .4byte  2

entry   nage_23_y
    .float  0.033333, 0.0, 0.0, 47.83176, 5.466667, 0.0
    .float  0.0, 47.83176

entry   nage_23_y_n
    .4byte  2

entry   nage_23_z
    .float  0.033333, 0.0, 0.0, 0.21932, 5.466667, 0.0
    .float  0.0, 0.21932

entry   nage_23_z_n
    .4byte  2

entry   nage_23_at_x
    .float  0.033333, 0.012948, 0.012948, -0.099892, 5.466667, 0.0
    .float  0.0, -0.099892

entry   nage_23_at_x_n
    .4byte  2

entry   nage_23_at_y
    .float  0.033333, -0.001794, -0.001794, 11.602357, 3.418439, -2.132087
    .float  -2.132087, 10.258895, 5.466667, 0.0, 0.0, 8.715207

entry   nage_23_at_y_n
    .4byte  3

entry   nage_23_at_z
    .float  0.033333, 0.0, 0.0, -5.61142, 5.466667, 0.0
    .float  0.0, -5.611418

entry   nage_23_at_z_n
    .4byte  2

entry   nage_23_view_ang
    .float  0.033333, 0.0, 0.0, 40.381367, 3.205644, -5.680429
    .float  -5.680429, 40.381367, 3.544039, -36.759354, -36.759354, 25.057686
    .float  3.748843, 0.001583, 0.001583, 25.03238, 5.466667, 0.0
    .float  0.0, 25.06073

entry   nage_23_view_ang_n
    .4byte  5

entry   nage_23_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_23_zang_n
    .4byte  1

entry   nage_8_x
    .float  0.033333, 0.0, 0.0, 25.27416, 3.266667, 0.004881
    .float  0.004881, 25.27416, 3.3, -0.058256, -0.058256, -21.914104
    .float  5.833333, 0.0, 0.0, -21.914104

entry   nage_8_x_n
    .4byte  4

entry   nage_8_y
    .float  0.033333, 0.0, 0.0, 25.205711, 3.266667, 0.033056
    .float  0.033056, 25.205711, 3.3, 0.023919, 0.023919, 2.249928
    .float  5.833333, 0.0, 0.0, 2.249928

entry   nage_8_y_n
    .4byte  4

entry   nage_8_z
    .float  0.033333, 0.0, 0.0, -2.197886, 3.266667, 0.06377
    .float  0.06377, -2.197886, 3.3, 0.054556, 0.054556, 24.674995
    .float  5.833333, 0.0, 0.0, 24.674995

entry   nage_8_z_n
    .4byte  4

entry   nage_8_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 5.833333, 0.0
    .float  0.0, 0.0

entry   nage_8_at_x_n
    .4byte  2

entry   nage_8_at_y
    .float  0.033333, 0.0, 0.0, 13.921263, 3.267099, 0.010037
    .float  0.010037, 13.921263, 3.299212, -0.074713, -0.074713, 9.597343
    .float  5.833333, 0.0, 0.0, 9.597343

entry   nage_8_at_y_n
    .4byte  4

entry   nage_8_at_z
    .float  0.033333, 0.0, 0.0, -11.188359, 3.266667, -0.006512
    .float  -0.006512, -11.188359, 3.29332, -0.000584, -0.000584, 3.250448
    .float  5.833333, 0.0, 0.0, 3.250448

entry   nage_8_at_z_n
    .4byte  4

entry   nage_8_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 3.266667, 0.0
    .float  0.0, 45.0

entry   nage_8_view_ang_n
    .4byte  2

entry   nage_8_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_8_zang_n
    .4byte  1

entry   nage_8_mirror_x
    .float  0.033333, 0.0, 0.0, -24.578922, 3.266667, 0.004881
    .float  0.004881, -24.578922, 3.3, -0.058256, -0.058256, 20.902655
    .float  5.833333, 0.0, 0.0, 20.902655

entry   nage_8_mirror_x_n
    .4byte  4

entry   nage_8_mirror_y
    .float  0.033333, 0.0, 0.0, 25.205711, 3.266667, 0.033056
    .float  0.033056, 25.205711, 3.3, 0.023919, 0.023919, 2.249928
    .float  5.833333, 0.0, 0.0, 2.249928

entry   nage_8_mirror_y_n
    .4byte  4

entry   nage_8_mirror_z
    .float  0.033333, 0.0, 0.0, -2.197886, 3.266667, 0.06377
    .float  0.06377, -2.197886, 3.3, 0.054556, 0.054556, 24.674995
    .float  5.833333, 0.0, 0.0, 24.674995

entry   nage_8_mirror_z_n
    .4byte  4

entry   nage_8_mirror_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 5.833333, 0.0
    .float  0.0, 0.0

entry   nage_8_mirror_at_x_n
    .4byte  2

entry   nage_8_mirror_at_y
    .float  0.033333, 0.0, 0.0, 13.921263, 3.267099, 0.010037
    .float  0.010037, 13.921263, 3.299212, -0.074713, -0.074713, 9.597343
    .float  5.833333, 0.0, 0.0, 9.597343

entry   nage_8_mirror_at_y_n
    .4byte  4

entry   nage_8_mirror_at_z
    .float  0.033333, 0.0, 0.0, -11.188359, 3.266667, -0.006512
    .float  -0.006512, -11.188359, 3.29332, -0.000584, -0.000584, 3.250448
    .float  5.833333, 0.0, 0.0, 3.250448

entry   nage_8_mirror_at_z_n
    .4byte  4

entry   nage_8_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 3.266667, 0.0
    .float  0.0, 45.0

entry   nage_8_mirror_view_ang_n
    .4byte  2

entry   nage_8_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_8_mirror_zang_n
    .4byte  1

entry   tokio_victory_1_x
    .float  0.0, 0.009466, 0.009466, 18.102188, 1.433333, -10.548993
    .float  -10.548993, 8.380532, 1.466667, 3.724158, 3.724158, -21.06657
    .float  8.3, 0.0, 0.0, -4.233953

entry   tokio_victory_1_x_n
    .4byte  4

entry   tokio_victory_1_y
    .float  0.0, -0.443718, -0.443718, 4.869936, 1.433333, 1.93178
    .float  1.93178, 5.597714, 1.466667, 0.686863, 0.686863, 3.626778
    .float  8.3, 0.0, 0.0, 14.023736

entry   tokio_victory_1_y_n
    .4byte  4

entry   tokio_victory_1_z
    .float  0.0, -0.108281, -0.108281, -37.798927, 1.433333, 1.793667
    .float  1.793667, -36.46722, 1.466667, 4.218807, 4.218807, -34.315964
    .float  8.3, 0.0, 0.0, -20.200163

entry   tokio_victory_1_z_n
    .4byte  4

entry   tokio_victory_1_at_x
    .float  0.0, 0.0, 0.0, -0.626393, 1.433333, -0.003861
    .float  -0.003861, -0.626393, 1.466667, -0.444264, -0.444264, -0.522824
    .float  8.3, 0.0, 0.0, -2.142818

entry   tokio_victory_1_at_x_n
    .4byte  4

entry   tokio_victory_1_at_y
    .float  0.0, 0.0, 0.0, 12.665076, 1.433333, -0.026127
    .float  -0.026127, 12.665076, 1.466667, 0.243602, 0.243602, 9.962399
    .float  8.3, 0.0, 0.0, 14.327002

entry   tokio_victory_1_at_y_n
    .4byte  4

entry   tokio_victory_1_at_z
    .float  0.0, 0.0, 0.0, -9.197396, 1.433333, -0.033131
    .float  -0.033131, -9.197396, 1.466667, -1.621815, -1.621815, -8.638238
    .float  8.3, 0.0, 0.0, -11.247515

entry   tokio_victory_1_at_z_n
    .4byte  4

entry   tokio_victory_1_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 1.433333, 0.0
    .float  0.0, 41.53944, 1.466667, 0.0, 0.0, 41.53944
    .float  7.0, 0.0, 0.0, 41.53944

entry   tokio_victory_1_view_ang_n
    .4byte  4

entry   tokio_victory_1_zang
    .float  0.0, 0.0, 0.0, 0.0, 1.433333, 0.0
    .float  0.0, 0.0, 1.466667, 0.0, 0.0, 0.0
    .float  7.0, 0.0, 0.0, 0.0

entry   tokio_victory_1_zang_n
    .4byte  4

entry   jane_victory_1_x
    .float  0.0, 4.570984, 4.570984, -11.625343, 1.766667, 5.213295
    .float  5.213295, -3.341153, 1.8, -1.120653, -1.120653, 22.858814
    .float  4.666667, -0.799132, -0.799132, 17.724882, 4.7, 0.0
    .float  0.0, -6.063469, 8.333333, 0.0, 0.0, 4.587444

entry   jane_victory_1_x_n
    .4byte  6

entry   jane_victory_1_y
    .float  0.0, 0.616071, 0.616071, 20.784992, 1.766667, 0.433859
    .float  0.433859, 21.855362, 1.8, 0.434995, 0.434995, 13.958911
    .float  4.666667, 0.591088, 0.591088, 15.915909, 4.7, 0.0
    .float  0.0, 27.079308, 8.333333, 0.0, 0.0, 17.827797

entry   jane_victory_1_y_n
    .4byte  6

entry   jane_victory_1_z
    .float  0.0, -1.103996, -1.103996, -25.680412, 1.766667, -1.182099
    .float  -1.182099, -28.116314, 1.8, -1.852442, -1.852442, -27.689037
    .float  4.666667, -1.354477, -1.354477, -34.233643, 4.7, 0.0
    .float  0.0, -21.778055, 8.333333, 0.0, 0.0, -25.83449

entry   jane_victory_1_z_n
    .4byte  6

entry   jane_victory_1_at_x
    .float  0.0, -0.102659, -0.102659, -0.76344, 1.766667, -0.081808
    .float  -0.081808, -0.956604, 1.8, -0.001969, -0.001969, -0.644796
    .float  4.666667, -0.004439, -0.004439, -0.644796, 4.7, -0.027508
    .float  -0.027508, -0.410413, 8.333333, 0.0, 0.0, -0.745657

entry   jane_victory_1_at_x_n
    .4byte  6

entry   jane_victory_1_at_y
    .float  0.0, 0.300255, 0.300255, 11.55998, 1.766667, 0.2491
    .float  0.2491, 12.161488, 1.8, 0.004049, 0.004049, 10.132994
    .float  4.666667, 0.017959, 0.017959, 10.132994, 4.7, 0.955257
    .float  0.955257, 13.609729, 8.333333, 0.0, 0.0, 14.812114

entry   jane_victory_1_at_y_n
    .4byte  6

entry   jane_victory_1_at_z
    .float  0.0, 0.247205, 0.247205, -9.911383, 1.766667, 0.194066
    .float  0.194066, -9.577135, 1.8, -0.012849, -0.012849, -15.974174
    .float  4.666667, 0.0, 0.0, -15.974174, 4.7, 0.115521
    .float  0.115521, -15.729265, 8.333333, 0.0, 0.0, -15.550599

entry   jane_victory_1_at_z_n
    .4byte  6

entry   jane_victory_1_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 1.766667, 0.0
    .float  0.0, 41.53944, 1.8, 0.0, 0.0, 41.53944
    .float  4.666667, 0.0, 0.0, 41.53944, 4.7, 0.0
    .float  0.0, 41.53944, 8.333333, 0.0, 0.0, 41.53944

entry   jane_victory_1_view_ang_n
    .4byte  6

entry   jane_victory_1_zang
    .float  0.0, 0.0, 0.0, 0.0, 1.766667, 0.0
    .float  0.0, 0.0, 1.8, 0.0, 0.0, 0.0
    .float  4.666667, 0.0, 0.0, 0.0, 4.7, 0.0
    .float  0.0, 0.0, 8.333333, 0.0, 0.0, 0.0

entry   jane_victory_1_zang_n
    .4byte  6

entry   tokio_victory_2_x
    .float  0.0, 0.0, 0.0, 18.34392, 2.333333, -1.465977
    .float  -1.465977, 17.159874, 2.366667, 1.174227, 1.174227, -9.754105
    .float  8.333333, 0.0, 0.0, -3.949287

entry   tokio_victory_2_x_n
    .4byte  4

entry   tokio_victory_2_y
    .float  0.0, 0.0, 0.0, 10.348145, 2.333333, -3.187307
    .float  -3.187307, 3.177669, 2.366667, -1.734304, -1.734304, 21.067116
    .float  8.333333, 0.0, 0.0, 15.842316

entry   tokio_victory_2_y_n
    .4byte  4

entry   tokio_victory_2_z
    .float  0.0, 0.0, 0.0, -27.181293, 2.333333, 0.805242
    .float  0.805242, -26.408224, 2.366667, 2.509687, 2.509687, -28.782806
    .float  8.333333, 0.0, 0.0, -17.787914

entry   tokio_victory_2_z_n
    .4byte  4

entry   tokio_victory_2_at_x
    .float  0.0, 0.0, 0.0, -5.7283, 2.333333, 2.954753
    .float  2.954753, -1.379042, 2.366667, 1.189757, 1.189757, 1.640972
    .float  8.333333, 0.0, 0.0, 3.678285

entry   tokio_victory_2_at_x_n
    .4byte  4

entry   tokio_victory_2_at_y
    .float  0.0, 0.0, 0.0, 10.160936, 2.333333, 0.380831
    .float  0.380831, 10.939822, 2.366667, 0.575591, 0.575591, 10.060306
    .float  8.333333, 0.0, 0.0, 12.040457

entry   tokio_victory_2_at_y_n
    .4byte  4

entry   tokio_victory_2_at_z
    .float  0.0, 0.0, 0.0, -3.25351, 2.333333, 2.241704
    .float  2.241704, 1.375792, 2.366667, -0.03944, -0.03944, -5.87507
    .float  8.333333, 0.0, 0.0, -5.929446

entry   tokio_victory_2_at_z_n
    .4byte  4

entry   tokio_victory_2_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 2.333333, 0.0
    .float  0.0, 41.53944, 2.366667, 0.0, 0.0, 41.53944
    .float  8.333333, 0.0, 0.0, 41.53944

entry   tokio_victory_2_view_ang_n
    .4byte  4

entry   tokio_victory_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 2.333333, 0.0
    .float  0.0, 0.0, 2.366667, 0.0, 0.0, 0.0
    .float  8.333333, 0.0, 0.0, 0.0

entry   tokio_victory_2_zang_n
    .4byte  4

entry   nage_2_mirror_x
    .float  0.033333, 0.0, 0.0, -38.265083, 5.833333, 0.071996
    .float  0.071996, -57.742928, 7.333333, 0.0, 0.0, -57.703262

entry   nage_2_mirror_x_n
    .4byte  3

entry   nage_2_mirror_y
    .float  0.033333, 0.0, 0.0, 61.035774, 5.833333, -7.65701
    .float  -7.65701, 14.523377, 7.333333, 0.0, 0.0, 10.679446

entry   nage_2_mirror_y_n
    .4byte  3

entry   nage_2_mirror_z
    .float  0.033333, 0.0, 0.0, 19.72095, 7.333333, 0.0
    .float  0.0, -3.756668

entry   nage_2_mirror_z_n
    .4byte  2

entry   nage_2_mirror_at_x
    .float  0.033333, 0.0, 0.0, -0.376838, 7.333333, 0.0
    .float  0.0, -0.376838

entry   nage_2_mirror_at_x_n
    .4byte  2

entry   nage_2_mirror_at_y
    .float  0.033333, 0.0, 0.0, 12.899495, 5.333333, 2.936798
    .float  2.936798, 14.442902, 5.933333, -0.529824, -0.529824, 20.311787
    .float  6.666667, -12.376504, -12.376504, 13.736469, 7.333333, 0.0
    .float  0.0, 12.899495

entry   nage_2_mirror_at_y_n
    .4byte  5

entry   nage_2_mirror_at_z
    .float  0.033333, 0.0, 0.0, -7.870858, 7.333333, 0.0
    .float  0.0, -11.041636

entry   nage_2_mirror_at_z_n
    .4byte  2

entry   nage_2_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_2_mirror_view_ang_n
    .4byte  1

entry   nage_2_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_2_mirror_zang_n
    .4byte  1

entry   nage_2_x
    .float  0.033333, 0.0, 0.0, 39.028976, 5.833333, 0.071996
    .float  0.071996, 59.46299, 7.333333, 0.0, 0.0, 59.502655

entry   nage_2_x_n
    .4byte  3

entry   nage_2_y
    .float  0.033333, 0.0, 0.0, 61.035774, 5.833333, -7.65701
    .float  -7.65701, 14.523377, 7.333333, 0.0, 0.0, 10.679446

entry   nage_2_y_n
    .4byte  3

entry   nage_2_z
    .float  0.033333, 0.0, 0.0, 19.72095, 7.333333, 0.0
    .float  0.0, -3.756668

entry   nage_2_z_n
    .4byte  2

entry   nage_2_at_x
    .float  0.033333, 0.0, 0.0, -0.376838, 7.333333, 0.0
    .float  0.0, -0.376838

entry   nage_2_at_x_n
    .4byte  2

entry   nage_2_at_y
    .float  0.033333, 0.0, 0.0, 12.899495, 5.333333, 2.936798
    .float  2.936798, 14.442902, 5.933333, -0.529824, -0.529824, 20.311787
    .float  6.666667, -12.376504, -12.376504, 13.736469, 7.333333, 0.0
    .float  0.0, 12.899495

entry   nage_2_at_y_n
    .4byte  5

entry   nage_2_at_z
    .float  0.033333, 0.0, 0.0, -7.870858, 7.333333, 0.0
    .float  0.0, -11.041636

entry   nage_2_at_z_n
    .4byte  2

entry   nage_2_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_2_view_ang_n
    .4byte  1

entry   nage_2_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_2_zang_n
    .4byte  1

entry   nage_13_x
    .float  0.033333, 0.0, 0.0, 25.633665, 3.266667, 0.0
    .float  0.0, 25.633665

entry   nage_13_x_n
    .4byte  2

entry   nage_13_y
    .float  0.033333, 0.0, 0.0, 31.362242, 3.266667, 0.0
    .float  0.0, 31.362242

entry   nage_13_y_n
    .4byte  2

entry   nage_13_z
    .float  0.033333, 0.0, 0.0, -38.700108, 3.266667, 0.0
    .float  0.0, -38.700108

entry   nage_13_z_n
    .4byte  2

entry   nage_13_at_x
    .float  0.033333, 0.0, 0.0, 0.11603, 3.266667, 0.0
    .float  0.0, -8.715988

entry   nage_13_at_x_n
    .4byte  2

entry   nage_13_at_y
    .float  0.033333, 0.0, 0.0, 9.939673, 3.266667, 0.0
    .float  0.0, 9.939673

entry   nage_13_at_y_n
    .4byte  2

entry   nage_13_at_z
    .float  0.033333, 0.0, 0.0, -12.998808, 3.266667, 0.0
    .float  0.0, -44.494106

entry   nage_13_at_z_n
    .4byte  2

entry   nage_13_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_13_view_ang_n
    .4byte  1

entry   nage_13_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_13_zang_n
    .4byte  1

entry   nage_13_mirror_x
    .float  0.033333, 0.0, 0.0, -30.0713, 3.266667, 0.0
    .float  0.0, -30.0713

entry   nage_13_mirror_x_n
    .4byte  2

entry   nage_13_mirror_y
    .float  0.033333, 0.0, 0.0, 36.496346, 3.266667, 0.0
    .float  0.0, 36.496346

entry   nage_13_mirror_y_n
    .4byte  2

entry   nage_13_mirror_z
    .float  0.033333, 0.0, 0.0, -23.554516, 3.266667, 0.0
    .float  0.0, -23.554516

entry   nage_13_mirror_z_n
    .4byte  2

entry   nage_13_mirror_at_x
    .float  0.033333, 0.0, 0.0, 0.11603, 3.266667, 0.0
    .float  0.0, -8.715988

entry   nage_13_mirror_at_x_n
    .4byte  2

entry   nage_13_mirror_at_y
    .float  0.033333, 0.0, 0.0, 9.939673, 3.266667, 0.0
    .float  0.0, 9.939673

entry   nage_13_mirror_at_y_n
    .4byte  2

entry   nage_13_mirror_at_z
    .float  0.033333, 0.0, 0.0, -12.998808, 3.266667, 0.0
    .float  0.0, -44.494106

entry   nage_13_mirror_at_z_n
    .4byte  2

entry   nage_13_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_13_mirror_view_ang_n
    .4byte  1

entry   nage_13_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_13_mirror_zang_n
    .4byte  1

entry   bahn_victory_0_x
    .float  0.0, 0.0, 0.0, -15.870572, 5.633333, -2.216895
    .float  -2.216895, -28.89613, 5.666667, -3.039754, -3.039754, -2.311282
    .float  8.333333, 0.0, 0.0, -9.43017

entry   bahn_victory_0_x_n
    .4byte  4

entry   bahn_victory_0_y
    .float  0.0, 0.0, 0.0, 0.641329, 5.633333, -0.072768
    .float  -0.072768, 0.355922, 5.666667, -1.5896, -1.5896, 20.88908
    .float  8.333333, 0.0, 0.0, 16.557592

entry   bahn_victory_0_y_n
    .4byte  4

entry   bahn_victory_0_z
    .float  0.0, 0.0, 0.0, -24.07963, 5.633333, 2.724173
    .float  2.724173, -7.974884, 5.666667, 1.283539, 1.283539, -2.932988
    .float  8.333333, 0.0, 0.0, 0.536762

entry   bahn_victory_0_z_n
    .4byte  4

entry   bahn_victory_0_at_x
    .float  0.0, 0.0, 0.0, 0.005373, 5.633333, -1.18128
    .float  -1.18128, -3.708689, 5.666667, 0.097485, 0.097485, -2.103269
    .float  8.333333, 0.0, 0.0, -1.875993

entry   bahn_victory_0_at_x_n
    .4byte  4

entry   bahn_victory_0_at_y
    .float  0.0, 0.0, 0.0, 9.711718, 5.633333, -0.015349
    .float  -0.015349, 9.426311, 5.666667, -0.158836, -0.158836, 16.052734
    .float  8.333333, 0.0, 0.0, 15.232431

entry   bahn_victory_0_at_y_n
    .4byte  4

entry   bahn_victory_0_at_z
    .float  0.0, 0.0, 0.0, -2.827326, 5.633333, 1.842982
    .float  1.842982, 0.349712, 5.666667, 0.370485, 0.370485, 6.698984
    .float  8.333333, 0.0, 0.0, 7.705198

entry   bahn_victory_0_at_z_n
    .4byte  4

entry   bahn_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 5.633333, 0.0
    .float  0.0, 41.53944, 5.666667, 0.0, 0.0, 41.53944
    .float  8.333333, 0.0, 0.0, 41.53944

entry   bahn_victory_0_view_ang_n
    .4byte  4

entry   bahn_victory_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 5.633333, 0.0
    .float  0.0, 0.0, 5.666667, 0.0, 0.0, 0.0
    .float  8.333333, 0.0, 0.0, 0.0

entry   bahn_victory_0_zang_n
    .4byte  4

entry   bahn_victory_1_x
    .float  0.0, 0.0, 0.0, -0.721928, 1.633333, 0.0
    .float  0.0, -1.6723, 1.666667, 12.871022, 12.871022, -23.761816
    .float  8.333333, 0.0, 0.0, 7.597269

entry   bahn_victory_1_x_n
    .4byte  4

entry   bahn_victory_1_y
    .float  0.0, -5.605392, -5.605392, 9.746902, 1.633333, 0.0
    .float  0.0, 6.700421, 1.666667, 0.0, 0.0, 2.16452
    .float  8.333333, 0.0, 0.0, 15.482615

entry   bahn_victory_1_y_n
    .4byte  4

entry   bahn_victory_1_z
    .float  0.0, 0.0, 0.0, -28.679043, 1.633333, 10.499465
    .float  10.499465, -19.724173, 1.666667, -2.128668, -2.128668, -11.179936
    .float  8.333333, 1.557651, 1.557651, -8.014013

entry   bahn_victory_1_z_n
    .4byte  4

entry   bahn_victory_1_at_x
    .float  0.0, 0.0, 0.0, -0.321515, 1.633333, -0.036551
    .float  -0.036551, -0.370941, 1.666667, 0.0, 0.0, 0.189731
    .float  8.333333, 0.0, 0.0, 0.436566

entry   bahn_victory_1_at_x_n
    .4byte  4

entry   bahn_victory_1_at_y
    .float  0.0, 0.0, 0.0, 13.707092, 1.633333, -1.479275
    .float  -1.479275, 9.778208, 1.666667, -0.01309, -0.01309, 9.808797
    .float  8.333333, 0.0, 0.0, 12.052581

entry   bahn_victory_1_at_y_n
    .4byte  4

entry   bahn_victory_1_at_z
    .float  0.0, 0.0, 0.0, -1.896435, 1.633333, -0.008993
    .float  -0.008993, -1.313532, 1.666667, 0.0, 0.0, -2.158274
    .float  8.333333, 0.0, 0.0, -0.767358

entry   bahn_victory_1_at_z_n
    .4byte  4

entry   bahn_victory_1_view_ang
    .float  0.0, 0.0, 0.0, 34.999996, 1.633333, 0.0
    .float  0.0, 34.999996, 1.666667, 0.0, 0.0, 34.999996
    .float  8.333333, 0.0, 0.0, 34.999996

entry   bahn_victory_1_view_ang_n
    .4byte  4

entry   bahn_victory_1_zang
    .float  0.0, 0.0, 0.0, 0.0, 1.633333, 0.0
    .float  0.0, 0.0, 1.666667, 0.0, 0.0, 0.0
    .float  8.333333, 0.0, 0.0, 0.0

entry   bahn_victory_1_zang_n
    .4byte  4

entry   bahn_victory_2_x
    .float  0.0, 0.0, 0.0, 14.715312, 8.0, -7.111793
    .float  -7.111793, -19.566612

entry   bahn_victory_2_x_n
    .4byte  2

entry   bahn_victory_2_y
    .float  0.0, -0.856261, -0.856261, 21.154963, 8.0, 0.0
    .float  0.0, 17.72401

entry   bahn_victory_2_y_n
    .4byte  2

entry   bahn_victory_2_z
    .float  0.0, 0.0, 0.0, -23.278103, 8.0, 0.0
    .float  0.0, -21.585114

entry   bahn_victory_2_z_n
    .4byte  2

entry   bahn_victory_2_at_x
    .float  0.0, 0.720004, 0.720004, -1.518535, 8.0, 0.0
    .float  0.0, 0.447296

entry   bahn_victory_2_at_x_n
    .4byte  2

entry   bahn_victory_2_at_y
    .float  0.0, 0.0, 0.0, 12.409823, 4.821256, -0.192841
    .float  -0.192841, 12.207737, 8.0, -0.162507, -0.162507, 10.867093

entry   bahn_victory_2_at_y_n
    .4byte  3

entry   bahn_victory_2_at_z
    .float  0.0, -1.630652, -1.630652, 1.586323, 8.0, 0.0
    .float  0.0, -2.209163

entry   bahn_victory_2_at_z_n
    .4byte  2

entry   bahn_victory_2_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 8.0, 0.0
    .float  0.0, 41.53944

entry   bahn_victory_2_view_ang_n
    .4byte  2

entry   bahn_victory_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 8.0, 0.0
    .float  0.0, 0.0

entry   bahn_victory_2_zang_n
    .4byte  2

entry   tetsuzan_x
    .float  0.0, 0.0, 0.0, -26.664526, 4.333333, 0.0
    .float  0.0, 10.092255, 4.366667, 0.0, 0.0, 1.750717
    .float  6.833333, -1.488518, -1.488518, -5.234281, 8.666667, 1.376802
    .float  1.376802, -4.649911, 8.7, 0.0, 0.0, 17.172556
    .float  12.666667, 0.0, 0.0, 6.317984

entry   tetsuzan_x_n
    .4byte  7

entry   tetsuzan_y
    .float  0.0, 0.0, 0.0, 13.218853, 4.333333, 3.817079
    .float  3.817079, 5.670949, 4.366667, 0.0, 0.0, 28.499214
    .float  6.833333, -6.259413, -6.259413, 15.159499, 8.666667, -7.785563
    .float  -7.785563, 1.583738, 8.7, 0.0, 0.0, 0.626451
    .float  12.666667, 0.0, 0.0, 0.895946

entry   tetsuzan_y_n
    .4byte  7

entry   tetsuzan_z
    .float  0.0, 0.0, 0.0, -7.588856, 4.333333, 0.0
    .float  0.0, -15.560883, 4.366667, 0.0, 0.0, -3.233072
    .float  6.833333, -3.37591, -3.37591, -17.713562, 8.666667, 2.202987
    .float  2.202987, -17.749483, 8.7, 0.0, 0.0, -4.247064
    .float  12.666667, 0.0, 0.0, -12.296734

entry   tetsuzan_z_n
    .4byte  7

entry   tetsuzan_at_x
    .float  0.0, 0.0, 0.0, -0.255882, 4.333333, 0.038421
    .float  0.038421, -1.049196, 4.366667, 0.0, 0.0, -0.088111
    .float  6.833333, 0.0, 0.0, 0.176058, 8.666667, 0.0
    .float  0.0, -0.088111, 8.7, 0.428471, 0.428471, 0.5498
    .float  12.666667, 0.0, 0.0, 1.625774

entry   tetsuzan_at_x_n
    .4byte  7

entry   tetsuzan_at_y
    .float  0.0, 0.0, 0.0, 7.874228, 4.333333, -0.193173
    .float  -0.193173, 8.946112, 4.366667, 0.0, 0.0, 7.030704
    .float  6.833333, 0.0, 0.0, 8.068082, 8.666667, 0.0
    .float  0.0, 7.030704, 8.7, 0.0, 0.0, 7.999004
    .float  12.666667, 0.0, 0.0, 4.642812

entry   tetsuzan_at_y_n
    .4byte  7

entry   tetsuzan_at_z
    .float  0.0, 0.0, 0.0, 1.219608, 4.333333, -0.053842
    .float  -0.053842, 3.846529, 4.366667, 0.0, 0.0, 0.984497
    .float  6.833333, 0.0, 0.0, 1.353136, 8.666667, 0.0
    .float  0.0, 0.984497, 8.7, 0.0, 0.0, 6.635375
    .float  12.666667, 0.0, 0.0, 3.361742

entry   tetsuzan_at_z_n
    .4byte  7

entry   tetsuzan_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 4.333333, 0.0
    .float  0.0, 45.0, 4.366667, 0.0, 0.0, 45.0
    .float  6.833333, 0.0, 0.0, 45.0, 8.666667, 0.0
    .float  0.0, 45.0, 8.7, 0.0, 0.0, 45.0
    .float  12.666667, 0.0, 0.0, 45.0

entry   tetsuzan_view_ang_n
    .4byte  7

entry   tetsuzan_zang
    .float  0.0, 0.0, 0.0, 0.0, 4.333333, 0.0
    .float  0.0, 0.0, 4.366667, 0.0, 0.0, 0.0
    .float  6.833333, 0.0, 0.0, 0.0, 8.666667, 0.0
    .float  0.0, 0.0, 8.7, 0.0, 0.0, 0.0
    .float  12.666667, 0.0, 0.0, 0.0

entry   tetsuzan_zang_n
    .4byte  7

entry   nage_27_x
    .float  0.033333, 0.0, 0.0, 54.902718, 5.333333, 0.0
    .float  0.0, 29.341759

entry   nage_27_x_n
    .4byte  2

entry   nage_27_y
    .float  0.033333, 0.0, 0.0, 30.075424, 5.333333, 0.0
    .float  0.0, 6.149957

entry   nage_27_y_n
    .4byte  2

entry   nage_27_z
    .float  0.033333, 0.0, 0.0, 10.816575, 5.333333, 0.0
    .float  0.0, -34.49896

entry   nage_27_z_n
    .4byte  2

entry   nage_27_at_x
    .float  0.033333, 0.0, 0.0, -0.034963, 2.433333, 0.0
    .float  0.0, -0.034963, 5.333333, 0.0, 0.0, -0.034963

entry   nage_27_at_x_n
    .4byte  3

entry   nage_27_at_y
    .float  0.033333, 0.0, 0.0, 10.350537, 2.433333, -0.122836
    .float  -0.122836, 15.542627, 5.333333, 0.0, 0.0, 9.699507

entry   nage_27_at_y_n
    .4byte  3

entry   nage_27_at_z
    .float  0.033333, 0.0, 0.0, -5.80534, 2.433333, 0.0
    .float  0.0, -5.80534, 5.333333, 0.0, 0.0, -8.821419

entry   nage_27_at_z_n
    .4byte  3

entry   nage_27_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_27_view_ang_n
    .4byte  1

entry   nage_27_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_27_zang_n
    .4byte  1

entry   nage_27_mirror_x
    .float  0.033333, 0.0, 0.0, -53.668926, 5.333333, 0.0
    .float  0.0, -28.955322

entry   nage_27_mirror_x_n
    .4byte  2

entry   nage_27_mirror_y
    .float  0.033333, 0.0, 0.0, 30.075424, 5.333333, 0.0
    .float  0.0, 6.149957

entry   nage_27_mirror_y_n
    .4byte  2

entry   nage_27_mirror_z
    .float  0.033333, 0.0, 0.0, 10.816575, 5.333333, 0.0
    .float  0.0, -34.49896

entry   nage_27_mirror_z_n
    .4byte  2

entry   nage_27_mirror_at_x
    .float  0.033333, 0.0, 0.0, -0.034963, 2.433333, 0.0
    .float  0.0, -0.034963, 5.333333, 0.0, 0.0, -0.034963

entry   nage_27_mirror_at_x_n
    .4byte  3

entry   nage_27_mirror_at_y
    .float  0.033333, 0.0, 0.0, 10.350537, 2.433333, -0.122836
    .float  -0.122836, 15.542627, 5.333333, 0.0, 0.0, 9.699507

entry   nage_27_mirror_at_y_n
    .4byte  3

entry   nage_27_mirror_at_z
    .float  0.033333, 0.0, 0.0, -5.80534, 2.433333, 0.0
    .float  0.0, -5.80534, 5.333333, 0.0, 0.0, -8.821419

entry   nage_27_mirror_at_z_n
    .4byte  3

entry   nage_27_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_27_mirror_view_ang_n
    .4byte  1

entry   nage_27_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_27_mirror_zang_n
    .4byte  1

entry   charlie_opening_1_x
    .float  0.002849, 0.0, 0.0, -11.304656, 5.0, 0.001875
    .float  0.001875, -11.366626, 5.033333, 0.026905, 0.026905, 39.35467
    .float  8.0, 0.0, 0.0, 39.275864

entry   charlie_opening_1_x_n
    .4byte  4

entry   charlie_opening_1_y
    .float  0.033333, 0.00244, 0.00244, 33.038223, 5.015802, 0.026312
    .float  0.026312, 33.075943, 5.033333, -0.019535, -0.019535, 1.742176
    .float  8.0, 0.0, 0.0, 1.647992

entry   charlie_opening_1_y_n
    .4byte  4

entry   charlie_opening_1_z
    .float  0.033333, 0.022962, 0.022962, -29.854517, 5.0, -0.01116
    .float  -0.01116, -29.947393, 5.033333, -0.033606, -0.033606, -24.870491
    .float  8.0, 0.0, 0.0, -24.784485

entry   charlie_opening_1_z_n
    .4byte  4

entry   charlie_opening_1_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 5.0, 0.0
    .float  0.0, 0.0, 5.033333, 0.0, 0.0, 0.0
    .float  8.0, 0.0, 0.0, 0.0

entry   charlie_opening_1_at_x_n
    .4byte  4

entry   charlie_opening_1_at_y
    .float  0.033333, 0.0, 0.0, 8.520532, 5.0, -0.000378
    .float  -0.000378, 8.52862, 5.033333, -0.005896, -0.005896, 10.682363
    .float  8.0, 0.0, 0.0, 10.675392

entry   charlie_opening_1_at_y_n
    .4byte  4

entry   charlie_opening_1_at_z
    .float  0.033333, 0.0, 0.0, -1.988886, 5.0, 0.007082
    .float  0.007082, -1.963931, 5.033333, -0.037646, -0.037646, -4.760378
    .float  8.0, 0.0, 0.0, -4.766196

entry   charlie_opening_1_at_z_n
    .4byte  4

entry   charlie_opening_1_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 5.0, -3.115324
    .float  -3.115324, 30.457771, 5.033333, -4.877703, -4.877703, 45.0
    .float  7.100285, -6.401537, -6.401537, 15.491846, 8.0, 0.0
    .float  0.0, 13.580509

entry   charlie_opening_1_view_ang_n
    .4byte  5

entry   charlie_opening_1_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   charlie_opening_1_zang_n
    .4byte  1

entry   charlie_opening_2_x
    .float  0.033333, 0.0, 0.0, 13.506206, 2.599693, 0.000517
    .float  0.000517, 13.504642, 2.633333, 2.716193, 2.716193, 9.29906
    .float  8.0, 0.0, 0.0, 12.744803

entry   charlie_opening_2_x_n
    .4byte  4

entry   charlie_opening_2_y
    .float  0.033333, 0.0, 0.0, 3.708099, 2.598794, -0.000192
    .float  -0.000192, 3.715486, 2.633333, -7.902048, -7.902048, 36.081184
    .float  8.0, 0.0, 0.0, 12.01994

entry   charlie_opening_2_y_n
    .4byte  4

entry   charlie_opening_2_z
    .float  0.033333, 0.0, 0.0, 29.432354, 2.605182, -0.0045
    .float  -0.0045, 29.421041, 2.633333, 4.62983, 4.62983, -32.88584
    .float  8.0, 0.0, 0.0, -11.786785

entry   charlie_opening_2_z_n
    .4byte  4

entry   charlie_opening_2_at_x
    .float  0.033333, 0.0, 0.0, -2.644789, 2.6, -0.034683
    .float  -0.034683, -2.644789, 2.633333, 0.345856, 0.345856, -2.644789
    .float  8.0, 0.0, 0.0, -0.475251

entry   charlie_opening_2_at_x_n
    .4byte  4

entry   charlie_opening_2_at_y
    .float  0.033333, 0.0, 0.0, 8.353909, 2.6, 0.003558
    .float  0.003558, 8.353909, 2.633333, 0.450755, 0.450755, 8.353909
    .float  8.0, 0.0, 0.0, 10.787989

entry   charlie_opening_2_at_y_n
    .4byte  4

entry   charlie_opening_2_at_z
    .float  0.033333, 0.0, 0.0, 0.280419, 2.6, 0.013048
    .float  0.013048, 0.280419, 2.633333, -0.446775, -0.446775, 0.280419
    .float  8.0, 0.0, 0.0, -2.132166

entry   charlie_opening_2_at_z_n
    .4byte  4

entry   charlie_opening_2_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 8.0, 0.0
    .float  0.0, 45.0

entry   charlie_opening_2_view_ang_n
    .4byte  2

entry   kuma_opening_2_x
    .float  0.0, 0.0, 0.0, 28.496857, 5.944107, -3.450828
    .float  -3.450828, 22.0, 8.0, 0.0, 0.0, 19.147024

entry   kuma_opening_2_x_n
    .4byte  3

entry   kuma_opening_2_y
    .float  0.0, -0.409204, -0.409204, 41.411476, 5.883354, -8.005675
    .float  -8.005675, 17.0, 8.0, 0.0, 0.0, 11.571641

entry   kuma_opening_2_y_n
    .4byte  3

entry   kuma_opening_2_z
    .float  0.0, 0.0, 0.0, 15.347431, 5.871203, -6.499819
    .float  -6.499819, -1.0, 8.0, 0.0, 0.0, -6.126424

entry   kuma_opening_2_z_n
    .4byte  3

entry   kuma_opening_2_at_x
    .float  0.0, 0.0, 0.0, 0.024272, 8.0, 0.0
    .float  0.0, 0.024272

entry   kuma_opening_2_at_x_n
    .4byte  2

entry   kuma_opening_2_at_y
    .float  0.0, 0.0, 0.0, 10.816025, 8.0, 0.0
    .float  0.0, 10.816025

entry   kuma_opening_2_at_y_n
    .4byte  2

entry   kuma_opening_2_at_z
    .float  0.0, 0.0, 0.0, 4.971422, 8.0, 0.0
    .float  0.0, -2.028578

entry   kuma_opening_2_at_z_n
    .4byte  2

entry   kuma_opening_2_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 6.0, 0.0
    .float  0.0, 45.0

entry   kuma_opening_2_view_ang_n
    .4byte  2

entry   kuma_opening_2_zang
    .space  16

entry   kuma_opening_2_zang_n
    .4byte  1

entry   nage_6_mirror_x
    .float  0.0, 0.0, 0.0, 19.810204, 3.033333, 0.0
    .float  0.0, 28.02661

entry   nage_6_mirror_x_n
    .4byte  2

entry   nage_6_mirror_y
    .float  0.0, 0.0, 0.0, 31.251959, 3.033333, 0.0
    .float  0.0, 15.795074

entry   nage_6_mirror_y_n
    .4byte  2

entry   nage_6_mirror_z
    .float  0.0, 0.0, 0.0, -53.272205, 3.033333, 0.0
    .float  0.0, -61.743702

entry   nage_6_mirror_z_n
    .4byte  2

entry   nage_6_mirror_at_x
    .float  0.0, 0.0, 0.0, -0.04125, 3.033333, 0.0
    .float  0.0, -0.04125

entry   nage_6_mirror_at_x_n
    .4byte  2

entry   nage_6_mirror_at_y
    .float  0.0, 0.0, 0.0, 11.074183, 3.033333, 0.0
    .float  0.0, 9.347418

entry   nage_6_mirror_at_y_n
    .4byte  2

entry   nage_6_mirror_at_z
    .float  0.0, 0.0, 0.0, -5.856567, 0.705812, -23.0741
    .float  -23.0741, -14.46835, 3.033333, -0.343391, -0.343391, -36.299618

entry   nage_6_mirror_at_z_n
    .4byte  3

entry   nage_6_mirror_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 3.033333, 0.0
    .float  0.0, 45.0

entry   nage_6_mirror_view_ang_n
    .4byte  2

entry   nage_6_mirror_zang
    .float  0.0, 0.0, 0.0, 0.0, 3.033333, 0.0
    .float  0.0, 0.0

entry   nage_6_mirror_zang_n
    .4byte  2

entry   nage_6_x
    .float  0.0, 0.0, 0.0, -20.518337, 3.033333, 0.0
    .float  0.0, -28.11704

entry   nage_6_x_n
    .4byte  2

entry   nage_6_y
    .float  0.0, 0.0, 0.0, 31.251959, 3.033333, 0.0
    .float  0.0, 15.795074

entry   nage_6_y_n
    .4byte  2

entry   nage_6_z
    .float  0.0, 0.0, 0.0, -53.272205, 3.033333, 0.0
    .float  0.0, -61.743702

entry   nage_6_z_n
    .4byte  2

entry   nage_6_at_x
    .float  0.0, 0.0, 0.0, -0.04125, 3.033333, 0.0
    .float  0.0, -0.04125

entry   nage_6_at_x_n
    .4byte  2

entry   nage_6_at_y
    .float  0.0, 0.0, 0.0, 11.074183, 3.033333, 0.0
    .float  0.0, 9.347418

entry   nage_6_at_y_n
    .4byte  2

entry   nage_6_at_z
    .float  0.0, 0.0, 0.0, -5.856567, 0.705812, -23.0741
    .float  -23.0741, -14.46835, 3.033333, -0.343391, -0.343391, -36.299618

entry   nage_6_at_z_n
    .4byte  3

entry   nage_6_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 3.033333, 0.0
    .float  0.0, 45.0

entry   nage_6_view_ang_n
    .4byte  2

entry   nage_6_zang
    .float  0.0, 0.0, 0.0, 0.0, 3.033333, 0.0
    .float  0.0, 0.0

entry   nage_6_zang_n
    .4byte  2

entry   nage_5_mirror_x
    .float  0.6, 0.0, 0.0, 26.841707, 1.5, 0.05528
    .float  0.05528, 21.754515, 1.533333, -0.079246, -0.079246, -40.175583
    .float  4.166667, 0.0, 0.0, -50.164837

entry   nage_5_mirror_x_n
    .4byte  4

entry   nage_5_mirror_y
    .float  0.6, 0.0, 0.0, 43.23979, 1.5, 0.060614
    .float  0.060614, 40.26593, 1.533333, -0.005064, -0.005064, 5.859123
    .float  4.166667, 0.0, 0.0, 5.34461

entry   nage_5_mirror_y_n
    .4byte  4

entry   nage_5_mirror_z
    .float  0.6, 0.0, 0.0, -22.266615, 1.5, -0.086503
    .float  -0.086503, -18.074562, 1.539085, -0.046384, -0.046384, 37.06102
    .float  4.166667, 0.0, 0.0, 35.229736

entry   nage_5_mirror_z_n
    .4byte  4

entry   nage_5_mirror_at_x
    .float  0.6, 0.0, 0.0, -0.045758, 4.166667, 0.0
    .float  0.0, 0.323577

entry   nage_5_mirror_at_x_n
    .4byte  2

entry   nage_5_mirror_at_y
    .float  0.6, 0.0, 0.0, 7.836577, 4.166667, 0.0
    .float  0.0, 7.836577

entry   nage_5_mirror_at_y_n
    .4byte  2

entry   nage_5_mirror_at_z
    .float  0.6, 0.0, 0.0, -0.134281, 4.166667, 0.0
    .float  0.0, 15.747114

entry   nage_5_mirror_at_z_n
    .4byte  2

entry   nage_5_mirror_view_ang
    .float  0.6, 0.0, 0.0, 45.0, 4.166667, 0.0
    .float  0.0, 45.0

entry   nage_5_mirror_view_ang_n
    .4byte  2

entry   nage_5_mirror_zang
    .float  0.6, 0.0, 0.0, 0.0

entry   nage_5_mirror_zang_n
    .4byte  1

entry   nage_5_x
    .float  0.6, 0.0, 0.0, -24.720491, 1.5, 0.05528
    .float  0.05528, -20.917645, 1.533333, -0.079246, -0.079246, 40.427395
    .float  4.166667, 0.0, 0.0, 49.699894

entry   nage_5_x_n
    .4byte  4

entry   nage_5_y
    .float  0.6, 0.0, 0.0, 43.23979, 1.5, 0.060614
    .float  0.060614, 40.26593, 1.533333, -0.005064, -0.005064, 5.859123
    .float  4.166667, 0.0, 0.0, 5.34461

entry   nage_5_y_n
    .4byte  4

entry   nage_5_z
    .float  0.6, 0.0, 0.0, -22.266615, 1.5, -0.086503
    .float  -0.086503, -18.074562, 1.539085, -0.046384, -0.046384, 37.06102
    .float  4.166667, 0.0, 0.0, 35.229736

entry   nage_5_z_n
    .4byte  4

entry   nage_5_at_x
    .float  0.6, 0.0, 0.0, -0.045758, 4.166667, 0.0
    .float  0.0, 0.323577

entry   nage_5_at_x_n
    .4byte  2

entry   nage_5_at_y
    .float  0.6, 0.0, 0.0, 7.836577, 4.166667, 0.0
    .float  0.0, 7.836577

entry   nage_5_at_y_n
    .4byte  2

entry   nage_5_at_z
    .float  0.6, 0.0, 0.0, -0.134281, 4.166667, 0.0
    .float  0.0, 15.747114

entry   nage_5_at_z_n
    .4byte  2

entry   nage_5_view_ang
    .float  0.6, 0.0, 0.0, 45.0, 4.166667, 0.0
    .float  0.0, 45.0

entry   nage_5_view_ang_n
    .4byte  2

entry   nage_5_zang
    .float  0.6, 0.0, 0.0, 0.0

entry   nage_5_zang_n
    .4byte  1

entry   grace_opening_1_x
    .float  0.0, 0.0, 0.0, -0.025168, 2.3, -0.011039
    .float  -0.011039, -0.025168, 2.333333, 0.285244, 0.285244, -10.470762
    .float  3.633333, -0.191567, -0.191567, -10.470762, 3.666667, 4.793186
    .float  4.793186, 14.29025, 8.0, 0.0, 0.0, 10.459483

entry   grace_opening_1_x_n
    .4byte  6

entry   grace_opening_1_y
    .float  0.0, 0.0, 0.0, 10.906467, 2.3, -0.010974
    .float  -0.010974, 10.906467, 2.333333, -0.277645, -0.277645, 3.064667
    .float  3.633333, 0.128434, 0.128434, 3.064667, 3.666667, 2.351363
    .float  2.351363, 15.711939, 8.0, 0.0, 0.0, 13.332288

entry   grace_opening_1_y_n
    .4byte  6

entry   grace_opening_1_z
    .float  0.0, 0.0, 0.0, -12.894612, 2.3, -0.002677
    .float  -0.002677, -12.894612, 2.333333, -0.214454, -0.214454, -14.929883
    .float  3.633333, -0.020332, -0.020332, -14.929883, 3.666667, 0.932175
    .float  0.932175, -15.595852, 8.0, 0.0, 0.0, -10.859386

entry   grace_opening_1_z_n
    .4byte  6

entry   grace_opening_1_at_x
    .float  0.0, 0.0, 0.0, 2.618402, 2.3, 0.0
    .float  0.0, 2.618402, 2.333333, 0.0, 0.0, 0.047
    .float  3.633333, 0.0, 0.0, 0.047, 3.666667, -0.009077
    .float  -0.009077, 0.047, 8.0, 0.0, 0.0, 0.007363

entry   grace_opening_1_at_x_n
    .4byte  6

entry   grace_opening_1_at_y
    .float  0.0, 0.0, 0.0, 7.369727, 2.3, 0.0
    .float  0.0, 7.369727, 2.333333, 0.0, 0.0, 4.541185
    .float  3.633333, 0.018346, 0.018346, 4.541185, 3.666667, 3.718672
    .float  3.718672, 7.253192, 8.0, 0.0, 0.0, 12.421711

entry   grace_opening_1_at_y_n
    .4byte  6

entry   grace_opening_1_at_z
    .float  0.0, 0.0, 0.0, -3.091378, 2.3, -0.001262
    .float  -0.001262, -3.091378, 2.333333, -0.027581, -0.027581, 2.266919
    .float  3.633333, 0.010558, 0.010558, 2.266919, 3.666667, -2.263373
    .float  -2.263373, 2.266919, 8.0, 0.0, 0.0, -1.086725

entry   grace_opening_1_at_z_n
    .4byte  6

entry   grace_opening_1_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 0.966667, 0.0
    .float  0.0, 45.0, 8.0, 0.0, 0.0, 45.0

entry   grace_opening_1_view_ang_n
    .4byte  3

entry   grace_opening_1_zang
    .space  16

entry   grace_opening_1_zang_n
    .4byte  1

entry   grace_opening_2_x
    .float  0.0, 0.0, 0.0, 21.141474, 3.477319, 0.0
    .float  0.0, 20.891352, 7.333333, 0.0, 0.0, 13.57661

entry   grace_opening_2_x_n
    .4byte  3

entry   grace_opening_2_y
    .float  0.0, 0.0, 0.0, 22.171482, 3.29871, 0.045796
    .float  0.045796, 22.202595, 7.333333, 0.0, 0.0, 14.555367

entry   grace_opening_2_y_n
    .4byte  3

entry   grace_opening_2_z
    .float  0.0, 0.0, 0.0, -4.291228, 7.333333, 0.0
    .float  0.0, -4.291228

entry   grace_opening_2_z_n
    .4byte  2

entry   grace_opening_2_at_x
    .float  0.0, 0.0, 0.0, -0.089, 7.333333, 0.0
    .float  0.0, -0.089

entry   grace_opening_2_at_x_n
    .4byte  2

entry   grace_opening_2_at_y
    .float  0.0, 0.0, 0.0, 9.887396, 4.233333, 0.008603
    .float  0.008603, 9.887255, 7.333333, 0.0, 0.0, 12.973

entry   grace_opening_2_at_y_n
    .4byte  3

entry   grace_opening_2_at_z
    .float  0.0, -0.000487, -0.000487, 7.420271, 4.668368, -0.002618
    .float  -0.002618, 7.420248, 7.333333, 0.0, 0.0, -1.505493

entry   grace_opening_2_at_z_n
    .4byte  3

entry   grace_opening_2_view_ang
    .float  0.0, 0.0, 0.0, 41.539, 7.333333, 0.0
    .float  0.0, 41.539

entry   grace_opening_2_view_ang_n
    .4byte  2

entry   grace_opening_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 7.333333, 0.0
    .float  0.0, 0.0

entry   grace_opening_2_zang_n
    .4byte  2

entry   nage_11_mirror_x
    .float  0.033333, 0.0, 0.0, 33.886177, 2.705255, -4.532298
    .float  -4.532298, 46.313824, 5.0, 0.0, 0.0, 33.928078

entry   nage_11_mirror_x_n
    .4byte  3

entry   nage_11_mirror_y
    .float  0.033333, 0.0, 0.0, 35.632587, 5.0, 0.0
    .float  0.0, 20.338484

entry   nage_11_mirror_y_n
    .4byte  2

entry   nage_11_mirror_z
    .float  0.033333, 0.0, 0.0, -0.332751, 5.0, 0.0
    .float  0.0, -23.98478

entry   nage_11_mirror_z_n
    .4byte  2

entry   nage_11_mirror_at_x
    .float  0.033333, 0.0, 0.0, 0.241388, 5.0, 0.0
    .float  0.0, 0.241388

entry   nage_11_mirror_at_x_n
    .4byte  2

entry   nage_11_mirror_at_y
    .float  0.033333, 0.094872, 0.094872, 15.790713, 5.0, 0.0
    .float  0.0, 7.75811

entry   nage_11_mirror_at_y_n
    .4byte  2

entry   nage_11_mirror_at_z
    .float  0.033333, 0.0, 0.0, -8.272774, 5.0, 0.0
    .float  0.0, -8.272774

entry   nage_11_mirror_at_z_n
    .4byte  2

entry   nage_11_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_11_mirror_view_ang_n
    .4byte  1

entry   nage_11_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_11_mirror_zang_n
    .4byte  1

entry   nage_11_x
    .float  0.033333, 0.0, 0.0, -36.21921, 5.0, 0.0
    .float  0.0, -40.39437

entry   nage_11_x_n
    .4byte  2

entry   nage_11_y
    .float  0.033333, 0.0, 0.0, 35.632587, 5.0, 0.0
    .float  0.0, 20.338484

entry   nage_11_y_n
    .4byte  2

entry   nage_11_z
    .float  0.033333, 0.0, 0.0, 22.334003, 5.0, 0.0
    .float  0.0, -2.108721

entry   nage_11_z_n
    .4byte  2

entry   nage_11_at_x
    .float  0.033333, 0.0, 0.0, 0.241388, 5.0, 0.0
    .float  0.0, 0.241388

entry   nage_11_at_x_n
    .4byte  2

entry   nage_11_at_y
    .float  0.033333, 0.094872, 0.094872, 15.790713, 5.0, 0.0
    .float  0.0, 7.834453

entry   nage_11_at_y_n
    .4byte  2

entry   nage_11_at_z
    .float  0.033333, 0.0, 0.0, -8.272774, 5.0, 0.0
    .float  0.0, -8.272774

entry   nage_11_at_z_n
    .4byte  2

entry   nage_11_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_11_view_ang_n
    .4byte  1

entry   nage_11_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_11_zang_n
    .4byte  1

entry   nage_7_mirror_x
    .float  0.033333, 0.0, 0.0, -24.810173, 2.666667, 0.0
    .float  0.0, -24.810173

entry   nage_7_mirror_x_n
    .4byte  2

entry   nage_7_mirror_y
    .float  0.033333, 0.0, 0.0, 11.086111, 2.666667, 0.0
    .float  0.0, 11.086111

entry   nage_7_mirror_y_n
    .4byte  2

entry   nage_7_mirror_z
    .float  0.033333, 0.0, 0.0, -27.346142, 2.666667, 0.0
    .float  0.0, -27.346142

entry   nage_7_mirror_z_n
    .4byte  2

entry   nage_7_mirror_at_x
    .float  2.666667, 0.0, 0.0, -0.000892

entry   nage_7_mirror_at_x_n
    .4byte  1

entry   nage_7_mirror_at_y
    .float  0.033333, 0.0, 0.0, 9.953296, 2.666667, 0.0
    .float  0.0, 9.953296

entry   nage_7_mirror_at_y_n
    .4byte  2

entry   nage_7_mirror_at_z
    .float  0.033333, 0.0, 0.0, -6.924083, 1.769957, -0.096522
    .float  -0.096522, 6.239713, 2.666667, 0.0, 0.0, 4.09679

entry   nage_7_mirror_at_z_n
    .4byte  3

entry   nage_7_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 0.666667, 0.0
    .float  0.0, 45.0

entry   nage_7_mirror_view_ang_n
    .4byte  2

entry   nage_7_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_7_mirror_zang_n
    .4byte  1

entry   nage_7_x
    .float  0.033333, 0.0, 0.0, 24.293549, 2.666667, 0.0
    .float  0.0, 24.293549

entry   nage_7_x_n
    .4byte  2

entry   nage_7_y
    .float  0.033333, 0.0, 0.0, 11.086111, 2.666667, 0.0
    .float  0.0, 11.086111

entry   nage_7_y_n
    .4byte  2

entry   nage_7_z
    .float  0.033333, 0.0, 0.0, -27.346142, 2.666667, 0.0
    .float  0.0, -27.346142

entry   nage_7_z_n
    .4byte  2

entry   nage_7_at_x
    .float  2.666667, 0.0, 0.0, -0.000892

entry   nage_7_at_x_n
    .4byte  1

entry   nage_7_at_y
    .float  0.033333, 0.0, 0.0, 9.953296, 2.666667, 0.0
    .float  0.0, 9.953296

entry   nage_7_at_y_n
    .4byte  2

entry   nage_7_at_z
    .float  0.033333, 0.0, 0.0, -6.924083, 1.769957, -0.096522
    .float  -0.096522, 6.239713, 2.666667, 0.0, 0.0, 4.09679

entry   nage_7_at_z_n
    .4byte  3

entry   nage_7_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 0.666667, 0.0
    .float  0.0, 45.0

entry   nage_7_view_ang_n
    .4byte  2

entry   nage_7_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_7_zang_n
    .4byte  1

entry   jane_opening_0_x
    .float  0.0, 0.0, 0.0, 2.95568, 3.0, 0.0
    .float  0.0, 2.946313, 6.0, 0.673537, 0.673537, 12.812675
    .float  7.333333, 0.0, 0.0, 11.158733

entry   jane_opening_0_x_n
    .4byte  4

entry   jane_opening_0_y
    .float  0.033333, 12.522623, 12.522623, 1.686644, 2.2, 2.495856
    .float  2.495856, 13.61402, 7.333333, 0.0, 0.0, 16.813482

entry   jane_opening_0_y_n
    .4byte  3

entry   jane_opening_0_z
    .float  0.0, -6.492897, -6.492897, -19.725292, 4.966667, 8.888993
    .float  8.888993, -16.213041, 7.333333, 0.0, 0.0, -8.666749

entry   jane_opening_0_z_n
    .4byte  3

entry   jane_opening_0_at_x
    .float  0.0, 0.0, 0.0, 0.0, 7.333333, 0.0
    .float  0.0, 0.0

entry   jane_opening_0_at_x_n
    .4byte  2

entry   jane_opening_0_at_y
    .float  0.033333, 0.0, 0.0, 12.698722, 7.333333, 0.0
    .float  0.0, 13.483253

entry   jane_opening_0_at_y_n
    .4byte  2

entry   jane_opening_0_at_z
    .float  0.0, 0.0, 0.0, -4.051717, 7.333333, 0.0
    .float  0.0, -0.655425

entry   jane_opening_0_at_z_n
    .4byte  2

entry   jane_victory_0_x
    .float  0.0, 0.0, 0.0, -10.117738, 2.8, 2.130256
    .float  2.130256, 6.277879, 2.833333, 3.57179, 3.57179, -4.082013
    .float  8.366667, 1.099948, 1.099948, 11.968812

entry   jane_victory_0_x_n
    .4byte  4

entry   jane_victory_0_y
    .float  0.0, 0.0, 0.0, 12.819368, 2.8, 0.842681
    .float  0.842681, 10.382696, 2.833333, -0.397872, -0.397872, 15.206964
    .float  8.366667, -0.077986, -0.077986, 13.663063

entry   jane_victory_0_y_n
    .4byte  4

entry   jane_victory_0_z
    .float  0.0, -4.744866, -4.744866, -14.03562, 2.8, 4.297095
    .float  4.297095, -13.903398, 2.833333, -0.197683, -0.197683, -30.324284
    .float  4.6, -0.026398, -0.026398, -30.551016, 8.366667, 0.0
    .float  0.0, -30.489067

entry   jane_victory_0_z_n
    .4byte  5

entry   jane_victory_0_at_x
    .float  0.0, 0.0, 0.0, -0.320429, 2.8, 0.0
    .float  0.0, 0.561822, 2.833333, 0.015618, 0.015618, -0.075697
    .float  8.366667, 0.0, 0.0, -0.015663

entry   jane_victory_0_at_x_n
    .4byte  4

entry   jane_victory_0_at_y
    .float  0.0, 0.0, 0.0, 13.728737, 2.8, 0.0
    .float  0.0, 14.790342, 2.833333, -0.004851, -0.004851, 9.481412
    .float  8.366667, 0.0, 0.0, 9.458507

entry   jane_victory_0_at_y_n
    .4byte  4

entry   jane_victory_0_at_z
    .float  0.0, 0.0, 0.0, -1.278751, 2.8, 0.0
    .float  0.0, -0.932412, 2.833333, 0.006283, 0.006283, -0.33962
    .float  8.366667, 0.0, 0.0, -0.316559

entry   jane_victory_0_at_z_n
    .4byte  4

entry   jane_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 41.0, 2.8, 0.0
    .float  0.0, 41.0, 2.833333, 0.0, 0.0, 41.0
    .float  8.366667, 0.0, 0.0, 41.0

entry   jane_victory_0_view_ang_n
    .4byte  4

entry   jane_victory_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 2.8, 0.0
    .float  0.0, 0.0, 2.833333, 0.0, 0.0, 0.0
    .float  8.366667, 0.0, 0.0, 0.0

entry   jane_victory_0_zang_n
    .4byte  4

entry   jane_victory_2_x
    .float  0.0, -7.871692, -7.871692, 34.12588, 5.9, -4.719507
    .float  -4.719507, -0.935705, 8.333333, 0.0, 0.0, -5.203337

entry   jane_victory_2_x_n
    .4byte  3

entry   jane_victory_2_y
    .float  0.0, -0.348991, -0.348991, 2.9837, 5.9, 3.040533
    .float  3.040533, 33.1018, 8.333333, 0.0, 0.0, 34.99635

entry   jane_victory_2_y_n
    .4byte  3

entry   jane_victory_2_z
    .float  0.0, -7.656214, -7.656214, -8.41297, 3.333333, -1.682891
    .float  -1.682891, -26.319508, 5.9, 5.519497, 5.519497, -18.344917
    .float  8.333333, 1.814428, 1.814428, -10.425335

entry   jane_victory_2_z_n
    .4byte  4

entry   jane_victory_2_at_x
    .float  0.0, 0.077245, 0.077245, 0.619177, 5.9, 0.066805
    .float  0.066805, 1.100062, 8.333333, 0.0, 0.0, 1.175883

entry   jane_victory_2_at_x_n
    .4byte  3

entry   jane_victory_2_at_y
    .float  0.0, -0.487441, -0.487441, 8.078576, 5.9, -0.252479
    .float  -0.252479, 6.162792, 8.333333, 0.0, 0.0, 5.974586

entry   jane_victory_2_at_y_n
    .4byte  3

entry   jane_victory_2_at_z
    .float  0.0, 0.022815, 0.022815, -5.170987, 5.9, 0.021006
    .float  0.021006, -5.020521, 8.333333, 0.0, 0.0, -4.995938

entry   jane_victory_2_at_z_n
    .4byte  3

entry   jane_victory_2_view_ang
    .float  0.0, 0.0, 0.0, 41.0, 8.333333, 0.0
    .float  0.0, 41.0

entry   jane_victory_2_view_ang_n
    .4byte  2

entry   jane_victory_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 8.333333, 0.0
    .float  0.0, 0.0

entry   jane_victory_2_zang_n
    .4byte  2

entry   nage_15_x
    .float  0.033333, 0.0, 0.0, 48.15002, 8.333333, 0.0
    .float  0.0, 60.089794

entry   nage_15_x_n
    .4byte  2

entry   nage_15_y
    .float  0.033333, 0.0, 0.0, 44.022457, 8.333333, 0.0
    .float  0.0, 5.239775

entry   nage_15_y_n
    .4byte  2

entry   nage_15_z
    .float  0.033333, 0.0, 0.0, -21.78579, 8.333333, 0.0
    .float  0.0, -49.754253

entry   nage_15_z_n
    .4byte  2

entry   nage_15_at_x
    .float  0.033333, 0.0, 0.0, -0.024009, 8.333333, 0.0
    .float  0.0, 25.16397

entry   nage_15_at_x_n
    .4byte  2

entry   nage_15_at_y
    .float  0.033333, 0.0, 0.0, 8.051431, 8.333333, 0.0
    .float  0.0, 8.051431

entry   nage_15_at_y_n
    .4byte  2

entry   nage_15_at_z
    .float  0.033333, 0.0, 0.0, -12.36075, 8.333333, 0.0
    .float  0.0, -12.36075

entry   nage_15_at_z_n
    .4byte  2

entry   nage_15_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_15_view_ang_n
    .4byte  1

entry   nage_15_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_15_zang_n
    .4byte  1

entry   nage_15_mirror_x
    .float  0.033333, 0.0, 0.0, -36.18454, 8.333333, 0.0
    .float  0.0, -30.045794

entry   nage_15_mirror_x_n
    .4byte  2

entry   nage_15_mirror_y
    .float  0.033333, 0.0, 0.0, 44.022457, 8.333333, 0.0
    .float  0.0, 5.239775

entry   nage_15_mirror_y_n
    .4byte  2

entry   nage_15_mirror_z
    .float  0.033333, 0.0, 0.0, -41.649715, 8.333333, 0.0
    .float  0.0, -54.269573

entry   nage_15_mirror_z_n
    .4byte  2

entry   nage_15_mirror_at_x
    .float  0.033333, 0.0, 0.0, -0.024009, 8.333333, 0.0
    .float  0.0, 4.975052

entry   nage_15_mirror_at_x_n
    .4byte  2

entry   nage_15_mirror_at_y
    .float  0.033333, 0.0, 0.0, 8.051431, 8.333333, 0.0
    .float  0.0, 8.051431

entry   nage_15_mirror_at_y_n
    .4byte  2

entry   nage_15_mirror_at_z
    .float  0.033333, 0.0, 0.0, -12.36075, 8.333333, 0.0
    .float  0.0, -12.36075

entry   nage_15_mirror_at_z_n
    .4byte  2

entry   nage_15_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   nage_15_mirror_view_ang_n
    .4byte  1

entry   nage_15_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_15_mirror_zang_n
    .4byte  1

entry   kuhn_opening_1_x
    .float  0.0, 0.0, 0.0, -32.044636, 2.333333, -0.003859
    .float  -0.003859, -32.044636, 2.366667, -0.037104, -0.037104, 24.993347
    .float  6.33332, 0.011721, 0.011721, 24.944813, 6.366667, -0.024705
    .float  -0.024705, 13.457983, 8.0, 0.0, 0.0, 13.457983

entry   kuhn_opening_1_x_n
    .4byte  6

entry   kuhn_opening_1_y
    .float  0.0, 0.0, 0.0, 14.107636, 2.333333, -0.003195
    .float  -0.003195, 14.107636, 2.366667, -0.000841, -0.000841, 3.003005
    .float  6.332929, 0.012761, 0.012761, 3.050254, 6.366667, -0.01397
    .float  -0.01397, 14.323801, 8.0, 0.0, 0.0, 14.323801

entry   kuhn_opening_1_y_n
    .4byte  6

entry   kuhn_opening_1_z
    .float  0.0, 0.0, 0.0, -16.956324, 2.333333, 0.02901
    .float  0.02901, -16.956324, 2.366667, 0.024101, 0.024101, 12.790045
    .float  6.33332, -0.004429, -0.004429, 12.856679, 6.366362, -0.013292
    .float  -0.013292, 0.26854, 8.0, 0.0, 0.0, 0.263456

entry   kuhn_opening_1_z_n
    .4byte  6

entry   kuhn_opening_1_at_x
    .float  0.0, 0.0, 0.0, -5.219366, 1.566667, 1.053769
    .float  1.053769, -0.020772, 4.933333, -0.013468, -0.013468, -0.020772
    .float  8.0, 0.0, 0.0, -0.107415

entry   kuhn_opening_1_at_x_n
    .4byte  4

entry   kuhn_opening_1_at_y
    .float  0.0, 0.0, 0.0, 9.331779, 1.566667, 0.115091
    .float  0.115091, 6.395662, 4.933333, 0.840339, 0.840339, 9.899564
    .float  8.0, 0.0, 0.0, 11.801841

entry   kuhn_opening_1_at_y_n
    .4byte  4

entry   kuhn_opening_1_at_z
    .float  0.0, 0.0, 0.0, 10.037067, 1.566667, -3.379351
    .float  -3.379351, -4.304152, 4.933333, 0.355893, 0.355893, -6.634401
    .float  8.0, 0.0, 0.0, -2.014573

entry   kuhn_opening_1_at_z_n
    .4byte  4

entry   kuhn_opening_1_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   kuhn_opening_1_view_ang_n
    .4byte  1

entry   kuhn_opening_1_zang
    .space  16

entry   kuhn_opening_1_zang_n
    .4byte  1

entry   kuhn_victory_1_x
    .float  0.033333, 0.0, 0.0, 0.0, 1.633333, 0.0
    .float  0.0, 0.0, 1.666667, 0.0, 0.0, 0.0
    .float  8.0, 0.0, 0.0, 0.0

entry   kuhn_victory_1_x_n
    .4byte  4

entry   kuhn_victory_1_y
    .float  0.033333, 0.0, 0.0, 13.856909, 1.633333, 0.005657
    .float  0.005657, 24.947332, 1.666667, 0.007325, 0.007325, 14.888019
    .float  8.0, 0.0, 0.0, 11.151704

entry   kuhn_victory_1_y_n
    .4byte  4

entry   kuhn_victory_1_z
    .float  0.033333, 0.0, 0.0, -49.47354, 1.633333, 0.031014
    .float  0.031014, -49.47354, 1.666667, -0.073884, -0.073884, -6.577712
    .float  8.0, 0.0, 0.0, -6.577712

entry   kuhn_victory_1_z_n
    .4byte  4

entry   kuhn_victory_1_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 1.633333, 0.0
    .float  0.0, 0.0, 1.666667, 0.0, 0.0, 0.0
    .float  8.0, 0.0, 0.0, 0.0

entry   kuhn_victory_1_at_x_n
    .4byte  4

entry   kuhn_victory_1_at_y
    .float  0.033333, 0.0, 0.0, 9.985125, 1.633333, 2.578897
    .float  2.578897, 9.985125, 1.666667, 0.661602, 0.661602, 14.197323
    .float  8.0, 0.0, 0.0, 14.197323

entry   kuhn_victory_1_at_y_n
    .4byte  4

entry   kuhn_victory_1_at_z
    .float  0.033333, 0.0, 0.0, 0.0, 1.633333, 2.903417
    .float  2.903417, 0.0, 1.666667, 0.744856, 0.744856, 4.742248
    .float  8.0, 0.0, 0.0, 4.742248

entry   kuhn_victory_1_at_z_n
    .4byte  4

entry   kuhn_victory_1_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   kuhn_victory_1_view_ang_n
    .4byte  1

entry   kuhn_victory_1_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   kuhn_victory_1_zang_n
    .4byte  1

entry   nage_26_mirror_x
    .float  0.033333, 0.0, 0.0, -23.235153, 3.833333, 0.0
    .float  0.0, -23.235153

entry   nage_26_mirror_x_n
    .4byte  2

entry   nage_26_mirror_y
    .float  0.033333, 0.0, 0.0, 17.973074, 3.833333, 0.0
    .float  0.0, 17.973074

entry   nage_26_mirror_y_n
    .4byte  2

entry   nage_26_mirror_z
    .float  0.033333, 0.0, 0.0, 39.45135, 3.833333, 0.0
    .float  0.0, 39.45135

entry   nage_26_mirror_z_n
    .4byte  2

entry   nage_26_mirror_at_x
    .float  0.033333, 0.0, 0.0, -3.573421, 3.833333, 0.0
    .float  0.0, 1.261611

entry   nage_26_mirror_at_x_n
    .4byte  2

entry   nage_26_mirror_at_y
    .float  0.033333, 0.0, 0.0, 9.321929, 3.833333, 0.0
    .float  0.0, 9.321929

entry   nage_26_mirror_at_y_n
    .4byte  2

entry   nage_26_mirror_at_z
    .float  0.033333, 0.0, 0.0, -2.512727, 3.833333, 0.0
    .float  0.0, -2.512727

entry   nage_26_mirror_at_z_n
    .4byte  2

entry   nage_26_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 41.528896, 1.581992, -13.696385
    .float  -13.696385, 41.437374, 1.8, -41.264645, -41.264645, 29.187725
    .float  1.966667, 3.531465, 3.531465, 30.630127, 3.833333, 0.0
    .float  0.0, 34.648865

entry   nage_26_mirror_view_ang_n
    .4byte  5

entry   nage_26_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_26_mirror_zang_n
    .4byte  1

entry   nage_26_x
    .float  0.033333, 0.0, 0.0, 22.919683, 3.833333, 0.0
    .float  0.0, 22.919683

entry   nage_26_x_n
    .4byte  2

entry   nage_26_y
    .float  0.033333, 0.0, 0.0, 17.973074, 3.833333, 0.0
    .float  0.0, 17.973074

entry   nage_26_y_n
    .4byte  2

entry   nage_26_z
    .float  0.033333, 0.0, 0.0, -39.49131, 3.833333, 0.0
    .float  0.0, -39.49131

entry   nage_26_z_n
    .4byte  2

entry   nage_26_at_x
    .float  0.033333, 0.0, 0.0, 1.261611, 3.833333, 0.0
    .float  0.0, 1.261611

entry   nage_26_at_x_n
    .4byte  2

entry   nage_26_at_y
    .float  0.033333, 0.0, 0.0, 9.321929, 3.833333, 0.0
    .float  0.0, 9.321929

entry   nage_26_at_y_n
    .4byte  2

entry   nage_26_at_z
    .float  0.033333, 0.0, 0.0, -2.512727, 3.833333, 0.0
    .float  0.0, -2.512727

entry   nage_26_at_z_n
    .4byte  2

entry   nage_26_view_ang
    .float  0.033333, 0.0, 0.0, 41.528896, 1.581992, -13.696385
    .float  -13.696385, 41.437374, 1.8, -41.264645, -41.264645, 29.187725
    .float  1.966667, 3.531465, 3.531465, 30.630127, 3.833333, 0.0
    .float  0.0, 34.648865

entry   nage_26_view_ang_n
    .4byte  5

entry   nage_26_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_26_zang_n
    .4byte  1

entry   mahler_victory_1_x
    .float  0.0, 0.0, 0.0, 7.552744, 8.333333, 0.0
    .float  0.0, 10.362899

entry   mahler_victory_1_x_n
    .4byte  2

entry   mahler_victory_1_y
    .float  0.0, -0.888467, -0.888467, 23.231117, 8.333333, -1.185219
    .float  -1.185219, 0.254825

entry   mahler_victory_1_y_n
    .4byte  2

entry   mahler_victory_1_z
    .float  0.0, 0.0, 0.0, -13.421494, 8.333333, 0.0
    .float  0.0, -23.93927

entry   mahler_victory_1_z_n
    .4byte  2

entry   mahler_victory_1_at_x
    .float  0.0, 0.0, 0.0, 0.539674, 8.333333, 0.0
    .float  0.0, -0.916704

entry   mahler_victory_1_at_x_n
    .4byte  2

entry   mahler_victory_1_at_y
    .float  0.0, -0.204714, -0.204714, 15.173198, 8.333333, -0.572489
    .float  -0.572489, 9.767224

entry   mahler_victory_1_at_y_n
    .4byte  2

entry   mahler_victory_1_at_z
    .float  0.0, 0.0, 0.0, -2.911155, 8.333333, 0.0
    .float  0.0, -2.188785

entry   mahler_victory_1_at_z_n
    .4byte  2

entry   mahler_victory_1_view_ang
    .float  0.0, 0.0, 0.0, 50.0, 8.333333, 0.0
    .float  0.0, 50.0

entry   mahler_victory_1_view_ang_n
    .4byte  2

entry   mahler_victory_1_zang
    .float  0.0, 0.0, 0.0, 0.0, 8.333333, 0.0
    .float  0.0, 0.0

entry   mahler_victory_1_zang_n
    .4byte  2

entry   nage_14_x
    .float  0.0, 0.0, 0.0, 45.169136

entry   nage_14_x_n
    .4byte  1

entry   nage_14_y
    .float  0.0, 0.0, 0.0, 35.7024, 6.0, 0.0
    .float  0.0, 14.441967

entry   nage_14_y_n
    .4byte  2

entry   nage_14_z
    .float  0.0, 0.0, 0.0, -28.49733

entry   nage_14_z_n
    .4byte  1

entry   nage_14_at_x
    .float  0.0, 0.0, 0.0, -0.1351, 6.0, 0.0
    .float  0.0, -0.1351

entry   nage_14_at_x_n
    .4byte  2

entry   nage_14_at_y
    .float  0.0, 0.0, 0.0, 7.673509, 4.033333, 0.0
    .float  0.0, 7.673509, 6.0, 0.0, 0.0, 7.673509

entry   nage_14_at_y_n
    .4byte  3

entry   nage_14_at_z
    .float  0.0, 0.0, 0.0, -8.882754, 6.0, 0.0
    .float  0.0, 3.717785

entry   nage_14_at_z_n
    .4byte  2

entry   nage_14_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 3.4, 0.020076
    .float  0.020076, 45.0, 4.033333, -16.413986, -16.413986, 29.007404
    .float  4.378655, 0.0, 0.0, 28.936373, 6.0, 0.0
    .float  0.0, 29.007404

entry   nage_14_view_ang_n
    .4byte  5

entry   nage_14_zang
    .space  16

entry   nage_14_zang_n
    .4byte  1

entry   nage_14_mirror_x
    .float  0.0, 0.0, 0.0, -45.595753

entry   nage_14_mirror_x_n
    .4byte  1

entry   nage_14_mirror_y
    .float  0.0, 0.0, 0.0, 35.7024, 6.0, 0.0
    .float  0.0, 14.441967

entry   nage_14_mirror_y_n
    .4byte  2

entry   nage_14_mirror_z
    .float  0.0, 0.0, 0.0, -28.49733

entry   nage_14_mirror_z_n
    .4byte  1

entry   nage_14_mirror_at_x
    .float  0.0, 0.0, 0.0, -0.1351, 6.0, 0.0
    .float  0.0, -0.1351

entry   nage_14_mirror_at_x_n
    .4byte  2

entry   nage_14_mirror_at_y
    .float  0.0, 0.0, 0.0, 7.673509, 4.033333, 0.0
    .float  0.0, 7.673509, 6.0, 0.0, 0.0, 7.673509

entry   nage_14_mirror_at_y_n
    .4byte  3

entry   nage_14_mirror_at_z
    .float  0.0, 0.0, 0.0, -8.882754, 6.0, 0.0
    .float  0.0, 3.717785

entry   nage_14_mirror_at_z_n
    .4byte  2

entry   nage_14_mirror_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 3.4, 0.020076
    .float  0.020076, 45.0, 4.033333, -16.413986, -16.413986, 29.007404
    .float  4.378655, 0.0, 0.0, 28.936373, 6.0, 0.0
    .float  0.0, 29.007404

entry   nage_14_mirror_view_ang_n
    .4byte  5

entry   nage_14_mirror_zang
    .space  16

entry   nage_14_mirror_zang_n
    .4byte  1

entry   sanman_victory_2_x
    .float  0.0, -3.936907, -3.936907, -7.589031, 2.966667, -1.872638
    .float  -1.872638, -22.761988, 3.0, -2.049852, -2.049852, 25.531614
    .float  8.333333, 0.0, 0.0, -6.867577

entry   sanman_victory_2_x_n
    .4byte  4

entry   sanman_victory_2_y
    .float  0.0, 2.011827, 2.011827, 16.038567, 2.966667, 1.201262
    .float  1.201262, 20.51775, 3.0, -0.278346, -0.278346, 1.18161
    .float  8.333333, 0.0, 0.0, 32.24701

entry   sanman_victory_2_y_n
    .4byte  4

entry   sanman_victory_2_z
    .float  0.0, 0.911742, 0.911742, -18.521904, 2.966667, 0.159602
    .float  0.159602, -14.760345, 3.0, -5.538707, -5.538707, -15.020152
    .float  8.333333, 7.636099, 7.636099, -7.739703

entry   sanman_victory_2_z_n
    .4byte  4

entry   sanman_victory_2_at_x
    .float  0.0, 0.0, 0.0, 0.11652, 2.966667, -0.107904
    .float  -0.107904, -0.650326, 3.0, -0.337608, -0.337608, 2.5301
    .float  8.333333, 1.256111, 1.256111, 2.718572

entry   sanman_victory_2_at_x_n
    .4byte  4

entry   sanman_victory_2_at_y
    .float  0.0, 0.0, 0.0, 9.189175, 2.966667, -0.345414
    .float  -0.345414, 7.835438, 3.0, 1.019635, 1.019635, 9.208101
    .float  8.333333, 0.0, 0.0, 11.113507

entry   sanman_victory_2_at_y_n
    .4byte  4

entry   sanman_victory_2_at_z
    .float  0.0, 0.0, 0.0, 0.68145, 2.966667, 0.007898
    .float  0.007898, 0.667721, 3.0, 0.043575, 0.043575, -0.199272
    .float  8.333333, 0.0, 0.0, 0.721678

entry   sanman_victory_2_at_z_n
    .4byte  4

entry   sanman_victory_2_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 2.966667, 0.0
    .float  0.0, 41.53944, 3.0, 0.0, 0.0, 41.53944
    .float  8.333333, 0.0, 0.0, 41.53944

entry   sanman_victory_2_view_ang_n
    .4byte  4

entry   sanman_victory_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 2.966667, 0.0
    .float  0.0, 0.0, 3.0, 0.0, 0.0, 0.0
    .float  8.333333, 0.0, 0.0, 0.0

entry   sanman_victory_2_zang_n
    .4byte  4

entry   nage_1_mirror_x
    .float  0.033333, 0.0, 0.0, -25.134087, 5.414621, -0.023607
    .float  -0.023607, -36.230198, 5.434915, 0.025902, 0.025902, 19.170412
    .float  8.566667, 0.0, 0.0, 19.170464

entry   nage_1_mirror_x_n
    .4byte  4

entry   nage_1_mirror_y
    .float  0.033333, 0.0, 0.0, 50.359737, 5.401416, -0.008027
    .float  -0.008027, 30.681198, 5.432236, -0.002682, -0.002682, 1.87336
    .float  8.566667, 0.0, 0.0, 1.867106

entry   nage_1_mirror_y_n
    .4byte  4

entry   nage_1_mirror_z
    .float  0.033333, 0.0, 0.0, -25.826626, 5.40112, -0.011855
    .float  -0.011855, -25.749596, 5.43754, 0.02379, 0.02379, -30.674118
    .float  8.566667, 0.0, 0.0, -30.675436

entry   nage_1_mirror_z_n
    .4byte  4

entry   nage_1_mirror_at_x
    .float  0.033333, -3.607962, -3.607962, 0.216723, 5.4, -0.01639
    .float  -0.01639, -8.148739, 5.433333, -0.292788, -0.292788, -8.194082
    .float  7.3, -0.219016, -0.219016, -8.705036, 8.566667, 0.0
    .float  0.0, -8.880332

entry   nage_1_mirror_at_x_n
    .4byte  5

entry   nage_1_mirror_at_y
    .float  0.033333, 0.849963, 0.849963, 12.028239, 5.4, -0.034677
    .float  -0.034677, 13.70494, 5.433333, -0.010912, -0.010912, 13.923833
    .float  5.734811, 0.0, 0.0, 13.925685, 6.866221, -46.79639
    .float  -46.79639, 29.52245, 8.551114, 2.339806, 2.339806, 6.778273

entry   nage_1_mirror_at_y_n
    .4byte  6

entry   nage_1_mirror_at_z
    .float  0.033333, 0.499688, 0.499688, -6.80855, 7.3, 0.148209
    .float  0.148209, -5.628749, 8.566667, 0.0, 0.0, -5.543831

entry   nage_1_mirror_at_z_n
    .4byte  3

entry   nage_1_mirror_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 4.566667, 0.0
    .float  0.0, 45.0

entry   nage_1_mirror_view_ang_n
    .4byte  2

entry   nage_1_mirror_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_1_mirror_zang_n
    .4byte  1

entry   nage_1_x
    .float  0.033333, 0.0, 0.0, 22.839329, 5.414621, -0.023607
    .float  -0.023607, 22.84505, 5.434915, 0.025902, 0.025902, 19.865314
    .float  8.566667, 0.0, 0.0, 19.865368

entry   nage_1_x_n
    .4byte  4

entry   nage_1_y
    .float  0.033333, 0.0, 0.0, 60.43117, 5.401416, -0.008027
    .float  -0.008027, 35.443855, 5.432236, -0.002682, -0.002682, 1.87336
    .float  8.566667, 0.0, 0.0, 1.867106

entry   nage_1_y_n
    .4byte  4

entry   nage_1_z
    .float  0.033333, 0.0, 0.0, -25.826626, 5.40112, -0.011855
    .float  -0.011855, -25.749596, 5.43754, 0.02379, 0.02379, -35.709736
    .float  8.566667, 0.0, 0.0, -35.711052

entry   nage_1_z_n
    .4byte  4

entry   nage_1_at_x
    .float  0.033333, -3.607962, -3.607962, 0.216723, 5.4, -0.01639
    .float  -0.01639, -8.148739, 5.433333, -0.292788, -0.292788, -8.194082
    .float  7.3, -0.219016, -0.219016, -8.705036, 8.566667, 0.0
    .float  0.0, -8.880332

entry   nage_1_at_x_n
    .4byte  5

entry   nage_1_at_y
    .float  0.033333, 0.849963, 0.849963, 13.490273, 5.4, -0.034677
    .float  -0.034677, 15.166975, 5.433333, -0.010912, -0.010912, 15.385868
    .float  5.734811, 0.0, 0.0, 15.38772, 6.866221, -46.79639
    .float  -46.79639, 29.52245, 8.551114, 2.339806, 2.339806, 6.778273

entry   nage_1_at_y_n
    .4byte  6

entry   nage_1_at_z
    .float  0.033333, 0.499688, 0.499688, -6.80855, 7.3, 0.148209
    .float  0.148209, -5.628749, 8.566667, 0.0, 0.0, -5.543831

entry   nage_1_at_z_n
    .4byte  3

entry   nage_1_view_ang
    .float  0.033333, 0.0, 0.0, 45.0, 4.566667, 0.0
    .float  0.0, 45.0

entry   nage_1_view_ang_n
    .4byte  2

entry   nage_1_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   nage_1_zang_n
    .2byte  0, 1; .float  0.0, 0.0, 0.0, -29.828444, 5.666667, 0.0, 0.0, -29.828444; .4byte  2
        .float  0.0; .4byte  0, 0; .float  1.898117, 5.666667, 0.0, 0.0, 1.898117; .2byte  0, 2
        .float  0.0, 0.0, 0.0, -57.366222, 5.666667, 0.0, 0.0, -57.366222; .2byte  0, 2; .float  0.0
        .4byte  0, 0; .float  -0.172381; .2byte  16565, 21846; .4byte  0, 0; .float  -0.172381
        .2byte  0, 2; .float  0.0, 0.0, 0.0, 41.88258, 1.129202, 0.123657, 0.123657, 41.85388, 2.466667
        .float  -1.414527, -1.414527, 85.84515; .2byte  16474, 15657; .float  -163.6298, -163.6298
        .float  21.568573, 3.513265
    .2byte  -15944, -9433; .float  -23.107008, 9.636039, 3.814499, 1.315184, 1.315184, 9.238288
        .float  5.656339, 0.0; .4byte  0; .float  9.636039; .4byte  7, 0; .float  0.0, 0.0, 7.172338
        .float  1.233333, -6.604868; .2byte  -16173, 23316; .float  7.172338, 2.466667, -16.543007
        .float  -16.543007, -9.119672, 3.5, -9.501977, -9.501977; .2byte  -15886, -26137
        .float  5.666667; .4byte  0, 0; .float  -37.934998; .2byte  0, 5; .4byte  0, 0; .float  0.0
        .2byte  16923, 11886; .float  1.338341, -0.010687, -0.010687, 38.793972, 3.092147, -0.066127
        .float  -0.066127, 45.03342, 5.666667, 0.0, 0.0, 45.0; .2byte  0, 4; .float  0.0, 0.0, 0.0, 0.0
    .2byte  0, 1; .float  0.0, 0.0, 0.0, 30.13285, 5.666667, 0.0, 0.0, 30.13285; .4byte  2
        .float  0.0; .4byte  0, 0; .float  1.898117, 5.666667, 0.0, 0.0, 1.898117; .2byte  0, 2
        .float  0.0, 0.0, 0.0, -57.366222, 5.666667, 0.0, 0.0, -57.366222; .2byte  0, 2; .float  0.0
        .4byte  0, 0; .float  -0.172381; .2byte  16565, 21846; .4byte  0, 0; .float  -0.172381
        .2byte  0, 2; .float  0.0, 0.0, 0.0, 41.88258, 1.129202, 0.123657, 0.123657, 41.85388, 2.466667
        .float  -1.414527, -1.414527, 85.84515; .2byte  16474, 15657; .float  -163.6298, -163.6298
        .float  21.568573, 3.513265
    .2byte  -15944, -9433; .float  -23.107008, 9.636039, 3.814499, 1.315184, 1.315184, 9.238288
        .float  5.656339, 0.0; .4byte  0; .float  9.636039; .4byte  7, 0; .float  0.0, 0.0, 7.172338
        .float  1.233333, -6.604868; .2byte  -16173, 23316; .float  7.172338, 2.466667, -16.543007
        .float  -16.543007, -9.119672, 3.5, -9.501977, -9.501977; .2byte  -15886, -26137
        .float  5.666667; .4byte  0, 0; .float  -37.934998; .2byte  0, 5; .4byte  0, 0; .float  0.0
        .2byte  16923, 21569; .float  1.338341, -0.000643, -0.000643, 38.83372, 3.092147, -0.066127
        .float  -0.066127, 45.03342, 5.666667, 0.0, 0.0, 45.0; .2byte  0, 4; .float  0.0, 0.0, 0.0, 0.0
    .4byte  1

entry   nage_19_mirror_x
    .float  0.0, 0.0, 0.0, -29.828444, 5.666667, 0.0
    .float  0.0, -29.828444

entry   nage_19_mirror_x_n
    .4byte  2

entry   nage_19_mirror_y
    .float  0.0, 0.0, 0.0, 1.898117, 5.666667, 0.0
    .float  0.0, 1.898117

entry   nage_19_mirror_y_n
    .4byte  2

entry   nage_19_mirror_z
    .float  0.0, 0.0, 0.0, -57.366222, 5.666667, 0.0
    .float  0.0, -57.366222

entry   nage_19_mirror_z_n
    .4byte  2

entry   nage_19_mirror_at_x
    .float  0.0, 0.0, 0.0, -0.172381, 5.666667, 0.0
    .float  0.0, -0.172381

entry   nage_19_mirror_at_x_n
    .4byte  2

entry   nage_19_mirror_at_y
    .float  0.0, 0.0, 0.0, 41.88258, 1.129202, 0.123657
    .float  0.123657, 41.85388, 2.466667, -1.414527, -1.414527, 85.84515
    .float  3.409983, -163.6298, -163.6298, 21.568573, 3.513265, -23.107008
    .float  -23.107008, 9.636039, 3.814499, 1.315184, 1.315184, 9.238288
    .float  5.656339, 0.0, 0.0, 9.636039

entry   nage_19_mirror_at_y_n
    .4byte  7

entry   nage_19_mirror_at_z
    .float  0.0, 0.0, 0.0, 7.172338, 1.233333, -6.604868
    .float  -6.604868, 7.172338, 2.466667, -16.543007, -16.543007, -9.119672
    .float  3.5, -9.501977, -9.501977, -30.325148, 5.666667, 0.0
    .float  0.0, -37.934998

entry   nage_19_mirror_at_z_n
    .4byte  5

entry   nage_19_mirror_view_ang
    .float  0.0, 0.0, 0.0, 32.50167, 1.338341, -0.005046
    .float  -0.005046, 32.55195, 3.092147, -0.066127, -0.066127, 45.03342
    .float  5.666667, 0.0, 0.0, 45.0

entry   nage_19_mirror_view_ang_n
    .4byte  4

entry   nage_19_mirror_zang
    .space  16

entry   nage_19_mirror_zang_n
    .4byte  1

entry   nage_19_x
    .float  0.0, 0.0, 0.0, 30.13285, 5.666667, 0.0
    .float  0.0, 30.13285

entry   nage_19_x_n
    .4byte  2

entry   nage_19_y
    .float  0.0, 0.0, 0.0, 1.898117, 5.666667, 0.0
    .float  0.0, 1.898117

entry   nage_19_y_n
    .4byte  2

entry   nage_19_z
    .float  0.0, 0.0, 0.0, -57.366222, 5.666667, 0.0
    .float  0.0, -57.366222

entry   nage_19_z_n
    .4byte  2

entry   nage_19_at_x
    .float  0.0, 0.0, 0.0, -0.172381, 5.666667, 0.0
    .float  0.0, -0.172381

entry   nage_19_at_x_n
    .4byte  2

entry   nage_19_at_y
    .float  0.0, 0.0, 0.0, 41.88258, 1.129202, 0.123657
    .float  0.123657, 41.85388, 2.466667, -1.414527, -1.414527, 85.84515
    .float  3.409983, -163.6298, -163.6298, 21.568573, 3.513265, -23.107008
    .float  -23.107008, 9.636039, 3.814499, 1.315184, 1.315184, 9.238288
    .float  5.656339, 0.0, 0.0, 9.636039

entry   nage_19_at_y_n
    .4byte  7

entry   nage_19_at_z
    .float  0.0, 0.0, 0.0, 7.172338, 1.233333, -6.604868
    .float  -6.604868, 7.172338, 2.466667, -16.543007, -16.543007, -9.119672
    .float  3.5, -9.501977, -9.501977, -30.325148, 5.666667, 0.0
    .float  0.0, -37.934998

entry   nage_19_at_z_n
    .4byte  5

entry   nage_19_view_ang
    .float  0.0, 0.0, 0.0, 32.50167, 1.338341, -0.005046
    .float  -0.005046, 32.55195, 3.092147, -0.066127, -0.066127, 45.03342
    .float  5.666667, 0.0, 0.0, 45.0

entry   nage_19_view_ang_n
    .4byte  4

entry   nage_19_zang
    .space  16

entry   nage_19_zang_n
    .4byte  1

entry   tokio_victory_0_x
    .float  0.0, 0.0, 0.0, -15.923901, 4.833333, -0.024531
    .float  -0.024531, -5.541632, 4.866667, -2.493479, -2.493479, 1.068969
    .float  8.333333, 0.0, 0.0, -14.268808

entry   tokio_victory_0_x_n
    .4byte  4

entry   tokio_victory_0_y
    .float  0.0, 0.0, 0.0, 7.062166, 4.833333, -1.065461
    .float  -1.065461, 3.332715, 4.866667, 2.99335, 2.99335, 1.023404
    .float  8.333333, 0.0, 0.0, 13.809437

entry   tokio_victory_0_y_n
    .4byte  4

entry   tokio_victory_0_z
    .float  0.0, 0.0, 0.0, -22.455029, 4.833333, -1.023584
    .float  -1.023584, -24.009872, 4.866667, 4.363594, 4.363594, -27.436472
    .float  8.333333, 0.0, 0.0, -8.737295

entry   tokio_victory_0_z_n
    .4byte  4

entry   tokio_victory_0_at_x
    .float  0.0, 0.0, 0.0, 0.64745, 4.833333, -0.010761
    .float  -0.010761, 0.638228, 4.866667, 0.0, 0.0, -1.381302
    .float  8.333333, 0.0, 0.0, -1.940781

entry   tokio_victory_0_at_x_n
    .4byte  4

entry   tokio_victory_0_at_y
    .float  0.0, 0.0, 0.0, 7.192231, 4.833333, 0.050472
    .float  0.050472, 6.54276, 4.866667, 2.095429, 2.095429, 11.254446
    .float  8.333333, 0.0, 0.0, 13.876762

entry   tokio_victory_0_at_y_n
    .4byte  4

entry   tokio_victory_0_at_z
    .float  0.0, 0.0, 0.0, -3.775332, 4.833333, -0.054028
    .float  -0.054028, -3.720561, 4.866667, -0.323924, -0.323924, -4.038267
    .float  8.333333, 0.0, 0.0, -4.854296

entry   tokio_victory_0_at_z_n
    .4byte  4

entry   tokio_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 41.0, 4.833333, 0.0
    .float  0.0, 41.0, 4.866667, 0.0, 0.0, 41.0
    .float  8.333333, 0.0, 0.0, 41.0

entry   tokio_victory_0_view_ang_n
    .4byte  4

entry   tokio_victory_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 4.833333, 0.0
    .float  0.0, 0.0, 4.866667, 0.0, 0.0, 0.0
    .float  8.333333, 0.0, 0.0, 0.0

entry   tokio_victory_0_zang_n
    .4byte  4

entry   dam_stage_x
    .float  0.016667, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   dam_stage_x_n
    .4byte  2

entry   dam_stage_y
    .float  0.016667, 0.0, 0.0, 10.0, 6.0, 0.0
    .float  0.0, 10.0

entry   dam_stage_y_n
    .4byte  2

entry   dam_stage_z
    .float  0.016667, 0.0, 0.0, 2900.0, 0.487677, 0.0
    .float  0.0, 2900.0, 6.0, -760.56934, -760.56934, 100.0

entry   dam_stage_z_n
    .4byte  3

entry   dam_stage_at_x
    .float  0.016667, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   dam_stage_at_x_n
    .4byte  2

entry   dam_stage_at_y
    .float  0.016667, 0.0, 0.0, 10.0, 6.0, 0.0
    .float  0.0, 10.0

entry   dam_stage_at_y_n
    .4byte  2

entry   dam_stage_at_z
    .float  0.016667, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   dam_stage_at_z_n
    .4byte  2

entry   dam_stage_view_ang
    .float  0.016667, 0.0, 0.0, 80.0

entry   dam_stage_view_ang_n
    .4byte  1

entry   museum_stage_x
    .float  0.016667, 60.234753, 60.234753, -122.87423, 1.5, 0.0
    .float  0.0, -62.773132, 1.516667, -66.08957, -66.08957, 5.933588
    .float  3.0, 0.0, 0.0, -60.0, 3.016667, -54.032192
    .float  -54.032192, 122.95691, 4.5, 0.0, 0.0, 69.02276
    .float  4.516666, 49.56075, 49.56075, 1.014216, 6.0, 0.0
    .float  0.0, 50.0

entry   museum_stage_x_n
    .4byte  8

entry   museum_stage_y
    .float  0.016667, -0.016964, -0.016964, 22.937218, 1.5, 0.0
    .float  0.0, 22.92029, 1.516667, -27.983784, -27.983784, 50.119087
    .float  3.0, 0.0, 0.0, 22.2282, 3.016667, -1.376207
    .float  -1.376207, 11.105787, 4.5, 0.0, 0.0, 9.731852
    .float  4.516666, 0.93271, 0.93271, 11.999997, 6.0, 0.0
    .float  0.0, 12.9266

entry   museum_stage_y_n
    .4byte  8

entry   museum_stage_z
    .float  0.016667, 16.341091, 16.341091, -7.84065, 1.5, 0.0
    .float  0.0, 8.456682, 1.516667, -51.12159, -51.12159, 105.99701
    .float  3.0, 0.0, 0.0, 55.0, 3.016667, -48.224392
    .float  -48.224392, 4.106068, 4.5, 0.0, 0.0, -43.997963
    .float  4.516666, 41.37906, 41.37906, -96.25818, 6.0, 0.0
    .float  0.0, -55.0

entry   museum_stage_z_n
    .4byte  8

entry   museum_stage_at_x
    .float  0.016667, 3.060608, 3.060608, -173.40614, 1.5, 0.0
    .float  0.0, -170.35423, 1.516667, -8.999078, -8.999078, 22.022324
    .float  3.0, 0.0, 0.0, 13.051, 3.016667, -24.787783
    .float  -24.787783, 201.21565, 4.5, 0.0, 0.0, 176.48227
    .float  4.516666, -9.558291, -9.558291, -9.555, 6.0, 0.0
    .float  0.0, -19.025

entry   museum_stage_at_x_n
    .4byte  8

entry   museum_stage_at_y
    .float  0.016667, -8.964629, -8.964629, 15.033846, 1.5, 0.0
    .float  0.0, 6.094225, 1.516667, -6.027334, -6.027334, 34.57187
    .float  3.0, 0.0, 0.0, 28.576, 3.016667, 0.959623
    .float  0.959623, 17.354366, 4.5, 0.0, 0.0, 18.311968
    .float  4.516666, 25.247139, 25.247139, 12.0, 6.0, 0.0
    .float  0.0, 35.0

entry   museum_stage_at_y_n
    .4byte  8

entry   museum_stage_at_z
    .float  0.016667, 20.893919, 20.893919, -3.829774, 1.5, 0.0
    .float  0.0, 16.995722, 1.516667, -11.439176, -11.439176, 185.36392
    .float  3.0, 0.0, 0.0, 173.952, 3.016667, -38.10941
    .float  -38.10941, 31.120403, 4.5, 0.0, 0.0, -6.90374
    .float  4.516666, -5.815505, -5.815505, -159.024, 6.0, 0.0
    .float  0.0, -164.824

entry   museum_stage_at_z_n
    .4byte  8

entry   museum_stage_view_ang
    .float  0.016667, 0.0, 0.0, 80.0

entry   museum_stage_view_ang_n
    .4byte  1

entry   museum_stage_zang
    .float  0.016667, 30.387693, 30.387693, 0.0, 1.5, 0.0
    .float  0.0, 30.0, 1.516667, 30.610775, 30.610775, 0.0
    .float  3.0, 0.0, 0.0, 30.0, 3.016667, 30.616018
    .float  30.616018, 0.0, 4.5, 0.0, 0.0, 30.0
    .float  4.516666, 30.579998, 30.579998, 0.0, 6.0, 0.0
    .float  0.0, 30.0

entry   museum_stage_zang_n
    .4byte  8, 0; .float  -40.0, 40.0, 0.0, 3.0, 23.333334, 23.333334, 105.0, 6.0, 0.0, 0.0, 140.0
        .float  9.0, -23.333334, -23.333334, 105.0, 12.0, -35.0, -35.0, 0.0, 15.0, -23.333334
        .float  -23.333334, -105.0, 18.0, 0.0, 0.0, -140.0, 21.0, 23.333334, 23.333334, -105.0, 24.0
        .float  40.0, 40.0, 0.0
    .4byte  9, 0; .float  -3.92, -3.92, 50.0, 3.0, 0.833333, 0.833333, 40.0, 6.0, 3.333333, 3.333333
        .float  55.0, 9.0, -0.833333, -0.833333, 60.0, 12.0, -3.333333, -3.333333, 50.0, 15.0, 0.833333
        .float  0.833333, 40.0, 18.0, 3.333333, 3.333333, 55.0, 21.0, -0.833333, -0.833333, 60.0, 24.0
        .float  -3.92, -3.92, 50.0
    .4byte  9, 0; .float  -10.0, -10.0, -200.0, 3.0, 0.0, 0.0, -220.0, 6.0, 11.4, 11.4, -200.0, 9.0
        .float  0.0, 0.0, -180.0, 12.0, -6.78, -6.78, -200.0, 15.0, 0.0, 0.0, -220.0, 18.0, 12.86, 12.86
        .float  -200.0, 21.0, 0.0, 0.0, -180.0, 24.0, -10.0, -10.0, -200.0
    .4byte  9, 0; .float  35.88611, 35.88611, 26.6648, 3.0, 12.718399, 12.718399, 104.8027, 6.0
        .float  -4.41125, -4.41125, 112.6204, 9.0, -23.214201, -23.214201, 78.3352, 12.0, -30.522982
        .float  -30.522982, -26.6648, 15.0, -14.325916, -14.325916, -104.8027, 18.0, 4.41125, 4.41125
        .float  -112.6203, 21.0, 23.214182, 23.214182, -78.3352, 24.0, 46.38853, 46.38853, 26.6648
    .4byte  9, 0; .float  -4.88129, -4.8813, 42.9995, 3.0, 1.4632, 1.4632, 37.7448, 6.0, 2.54245
        .float  2.54245, 51.7787, 9.0, -1.4632, -1.4632, 52.9995, 12.0, -2.54245, -2.54245, 42.9995
        .float  15.0, 1.496533, 1.496533, 37.7448, 18.0, 2.54245, 2.54245, 51.9787, 21.0, -1.496533
        .float  -1.496533, 52.9995, 24.0, -5.465714, -5.465714, 42.9995
    .4byte  9, 0; .float  -7.6124, -7.6124, -124.5121, 3.0, 0.0, 0.0, -139.6674, 6.0, 5.859217
        .float  5.859217, -124.5121, 9.0, 0.0, 0.0, -104.5121, 12.0, -5.800316, -5.800316, -124.5121
        .float  15.0, 0.0, 0.0, -139.314, 18.0, 5.800316, 5.800316, -124.5121, 21.0, 0.0, 0.0, -104.5121
        .float  24.0, -7.00884, -7.00884, -124.5121
    .4byte  9, 0; .float  -1.0, -1.0, 10.0, 3.0, -2.0, -2.0, 5.0, 6.0, -2.5, -2.5, -2.0, 9.0
        .float  -1.333333, -1.333333, -10.0, 12.0, 0.833333, 0.833333, -10.0, 15.0, 2.0, 2.0, -5.0, 18.0
        .float  2.5, 2.5, 2.0, 21.0, 1.333333, 1.333333, 10.0, 24.0, -1.0, -1.0, 10.0
    .4byte  9

entry   ac_carrier_stage_x
    .float  0.033333, 0.0, 0.0, -600.0, 4.333333, 0.0
    .float  0.0, -333.0, 4.5, 0.0, 0.0, -333.0
    .float  4.533333, 0.0, 0.0, -100.0, 4.666667, 0.0
    .float  0.0, -100.0, 5.666667, 0.0, 0.0, -47.9
    .float  6.0, 0.0, 0.0, -47.9

entry   ac_carrier_stage_x_n
    .4byte  7

entry   ac_carrier_stage_y
    .float  0.033333, 0.0, 0.0, 128.0, 4.333333, 0.0
    .float  0.0, 78.0, 4.5, 0.0, 0.0, 78.0
    .float  4.533333, 0.0, 0.0, 60.0, 4.666667, 0.0
    .float  0.0, 60.0, 5.667175, -17.558329, -17.558329, 14.690231
    .float  6.0, 0.0, 0.0, 12.696

entry   ac_carrier_stage_y_n
    .4byte  7

entry   ac_carrier_stage_z
    .float  0.033333, 0.0, 0.0, -100.0, 4.333333, 0.0
    .float  0.0, 106.0, 4.5, 0.0, 0.0, 106.0
    .float  4.533333, 0.0, 0.0, 0.0, 4.666667, 0.0
    .float  0.0, 0.0, 5.666667, 0.0, 0.0, 0.0
    .float  6.0, 0.0, 0.0, 0.0

entry   ac_carrier_stage_z_n
    .4byte  7

entry   ac_carrier_stage_at_x
    .float  0.033333, 0.0, 0.0, -128.0, 4.333333, 0.0
    .float  0.0, -23.0, 4.5, 0.0, 0.0, -23.0
    .float  4.533333, 0.0, 0.0, 0.0, 4.666667, 0.0
    .float  0.0, 0.0, 5.666667, 0.0, 0.0, 0.0
    .float  6.0, 0.0, 0.0, 0.0

entry   ac_carrier_stage_at_x_n
    .4byte  7

entry   ac_carrier_stage_at_y
    .float  0.033333, 0.0, 0.0, -8.0, 4.333333, 0.0
    .float  0.0, 11.1, 4.5, 0.0, 0.0, 11.1
    .float  4.533333, 0.0, 0.0, 13.0, 4.666667, 0.0
    .float  0.0, 13.0, 5.666667, 0.0, 0.0, 12.696
    .float  6.0, 0.0, 0.0, 12.696

entry   ac_carrier_stage_at_y_n
    .4byte  7

entry   ac_carrier_stage_at_z
    .float  0.033333, 0.0, 0.0, 52.0, 4.333333, 0.0
    .float  0.0, 9.4, 4.5, 0.0, 0.0, 9.4
    .float  4.533333, 0.0, 0.0, 0.0, 4.666667, 0.0
    .float  0.0, 0.0, 5.666667, 0.0, 0.0, 0.0
    .float  6.0, 0.0, 0.0, 0.0

entry   ac_carrier_stage_at_z_n
    .4byte  7

entry   capsule_stage_x
    .float  0.033333, 0.0, 0.0, 0.0, 4.333333, 0.0
    .float  0.0, 0.0, 5.333333, 0.0, 0.0, 0.0
    .float  5.666667, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   capsule_stage_x_n
    .4byte  5

entry   capsule_stage_y
    .float  0.033333, 0.0, 0.0, 10.0, 3.0, 0.0
    .float  0.0, 10.0, 4.333333, 1.011, 1.011, 10.0
    .float  5.666667, 0.0, 0.0, 12.696, 6.0, 0.0
    .float  0.0, 12.696

entry   capsule_stage_y_n
    .4byte  5

entry   capsule_stage_z
    .float  0.033333, 0.0, 0.0, 220.0, 4.333333, -30.550297
    .float  -30.550297, 72.85341, 5.666667, 0.0, 0.0, 47.9
    .float  6.0, 0.0, 0.0, 47.9

entry   capsule_stage_z_n
    .4byte  4

entry   capsule_stage_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 2.333333, 0.0
    .float  0.0, 0.0, 5.333333, 0.0, 0.0, 0.0
    .float  5.666667, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   capsule_stage_at_x_n
    .4byte  5

entry   capsule_stage_at_y
    .float  0.033333, 0.0, 0.0, 0.0, 2.333333, 0.0
    .float  0.0, 0.0, 4.013528, 5.470354, 5.470354, 6.710513
    .float  5.666667, 0.0, 0.0, 12.696, 6.0, 0.0
    .float  0.0, 12.696

entry   capsule_stage_at_y_n
    .4byte  5

entry   capsule_stage_at_z
    .float  0.033333, 0.0, 0.0, 0.0, 2.333333, 0.0
    .float  0.0, 0.0, 5.333333, 0.0, 0.0, 0.0
    .float  5.666667, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   capsule_stage_at_z_n
    .4byte  5

entry   hangar_stage_x
    .float  0.033333, 0.0, 0.0, 130.0, 3.333333, 0.0
    .float  0.0, 170.0, 3.566667, 0.0, 0.0, 170.0
    .float  5.733333, 0.0, 0.0, 47.9, 6.0, 0.0
    .float  0.0, 47.9

entry   hangar_stage_x_n
    .4byte  5

entry   hangar_stage_y
    .float  0.033333, 0.0, 0.0, 41.5, 3.333333, 0.0
    .float  0.0, 25.0, 3.566667, 0.0, 0.0, 25.0
    .float  5.733333, 0.0, 0.0, 12.696, 6.0, 0.0
    .float  0.0, 12.696

entry   hangar_stage_y_n
    .4byte  5

entry   hangar_stage_z
    .float  0.033333, 0.0, 0.0, -60.0, 3.333333, 0.0
    .float  0.0, 0.0, 3.566667, 0.0, 0.0, 0.0
    .float  5.733333, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   hangar_stage_z_n
    .4byte  5

entry   hangar_stage_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 2.666667, 0.0
    .float  0.0, 0.0, 2.8, 0.0, 0.0, 0.0
    .float  2.833333, 0.0, 0.0, 0.0, 3.0, 0.0
    .float  0.0, 0.0, 3.966667, 0.0, 0.0, 0.0
    .float  5.733333, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   hangar_stage_at_x_n
    .4byte  8

entry   hangar_stage_at_y
    .float  0.033333, 0.0, 0.0, 20.0, 2.666667, 0.0
    .float  0.0, 20.0, 2.8, 0.0, 0.0, 20.0
    .float  2.833333, 0.0, 0.0, 20.0, 3.0, 0.0
    .float  0.0, 20.0, 3.966667, 0.0, 0.0, 20.0
    .float  4.233333, 0.0, 0.0, 20.0, 5.733333, 0.0
    .float  0.0, 11.109, 6.0, 0.0, 0.0, 11.109

entry   hangar_stage_at_y_n
    .4byte  9

entry   hangar_stage_at_z
    .float  0.033333, 0.0, 0.0, 0.0, 2.666667, 0.0
    .float  0.0, 0.0, 2.8, 0.0, 0.0, 0.0
    .float  3.966667, 0.0, 0.0, 0.0, 5.733333, 0.0
    .float  0.0, 0.0, 6.0, 0.0, 0.0, 0.0

entry   hangar_stage_at_z_n
    .4byte  6

entry   store_stage_x
    .float  0.033333, 0.0, 0.0, -60.0, 3.666667, 0.0
    .float  0.0, 0.0, 3.866667, 0.0, 0.0, 0.0
    .float  4.5, 0.0, 0.0, 0.0, 5.666667, 0.0
    .float  0.0, 0.0

entry   store_stage_x_n
    .4byte  5

entry   store_stage_y
    .float  0.033333, 0.0, 0.0, 100.0, 3.666667, 0.0
    .float  0.0, 40.0, 3.866667, 0.0, 0.0, 40.0
    .float  4.5, -15.16889, -15.16889, 35.0, 5.666667, 0.0
    .float  0.0, 12.696

entry   store_stage_y_n
    .4byte  5

entry   store_stage_z
    .float  0.033333, 0.0, 0.0, 200.0, 3.666667, 0.0
    .float  0.0, 200.0, 3.866667, 0.0, 0.0, 200.0
    .float  4.5, -84.50001, -84.50001, 170.0, 5.666667, 0.0
    .float  0.0, 47.9

entry   store_stage_z_n
    .4byte  5

entry   store_stage_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 3.666667, 0.0
    .float  0.0, 0.0, 3.866667, 0.0, 0.0, 0.0
    .float  5.0, 0.0, 0.0, 0.0

entry   store_stage_at_x_n
    .4byte  4

entry   store_stage_at_y
    .float  0.033333, 0.0, 0.0, 100.0, 3.666667, 0.0
    .float  0.0, 10.0, 3.866667, 0.0, 0.0, 10.0
    .float  5.0, 0.0, 0.0, 10.0

entry   store_stage_at_y_n
    .4byte  4

entry   store_stage_at_z
    .float  0.033333, 0.0, 0.0, 0.0, 3.666667, 0.0
    .float  0.0, 0.0, 3.866667, 0.0, 0.0, 0.0
    .float  5.0, 0.0, 0.0, 0.0

entry   store_stage_at_z_n
    .4byte  4

entry   western_stage_x
    .float  0.033333, 0.0, 0.0, 0.0, 3.633333, 0.0
    .float  0.0, 0.0, 3.666667, 0.0, 0.0, 0.0
    .float  4.0, 0.0, 0.0, 0.0, 4.033333, 0.0
    .float  0.0, 0.0, 4.333333, 0.0, 0.0, 0.0
    .float  5.333333, 0.0, 0.0, 0.0, 5.666667, 0.0
    .float  0.0, 0.0, 6.0, 0.0, 0.0, 0.0

entry   western_stage_x_n
    .4byte  9

entry   western_stage_y
    .float  0.033333, 0.0, 0.0, 40.0, 3.633333, 0.0
    .float  0.0, 40.0, 3.666667, 0.0, 0.0, 12.696
    .float  4.0, 0.0, 0.0, 12.696, 5.833333, 0.0
    .float  0.0, 12.696, 6.0, 0.0, 0.0, 12.696

entry   western_stage_y_n
    .4byte  6

entry   western_stage_z
    .float  0.033333, 0.0, 0.0, 50.0, 3.633333, 0.0
    .float  0.0, 50.0, 3.666667, 0.0, 0.0, -60.0
    .float  4.0, 0.0, 0.0, -60.0, 5.833333, 0.0
    .float  0.0, 47.9, 6.0, 0.0, 0.0, 47.9

entry   western_stage_z_n
    .4byte  6

entry   western_stage_at_x
    .float  0.033333, 0.0, 0.0, -55.0, 0.333333, 0.0
    .float  0.0, -55.0, 3.333333, 0.0, 0.0, -100.0
    .float  3.633333, 0.0, 0.0, -100.0, 3.666667, 0.0
    .float  0.0, 0.0, 4.0, 0.0, 0.0, 0.0
    .float  4.033333, 0.0, 0.0, 0.0, 4.333333, 0.0
    .float  0.0, 0.0, 5.333333, 0.0, 0.0, 0.0
    .float  5.666667, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   western_stage_at_x_n
    .4byte  11

entry   western_stage_at_y
    .float  0.033333, 0.0, 0.0, 70.0, 0.333333, 0.0
    .float  0.0, 70.0, 1.377864, -13.320388, -13.320388, 41.213108
    .float  3.333333, 0.0, 0.0, 30.0, 3.633333, 0.0
    .float  0.0, 30.0, 3.666667, 0.0, 0.0, 12.696
    .float  4.0, 0.0, 0.0, 12.696, 5.666667, 0.0
    .float  0.0, 12.696, 6.0, 0.0, 0.0, 12.696

entry   western_stage_at_y_n
    .4byte  9

entry   western_stage_at_z
    .float  0.033333, 0.0, 0.0, 120.0, 0.333333, 0.0
    .float  0.0, 120.0, 3.333333, 0.0, 0.0, -40.0
    .float  3.633333, 0.0, 0.0, -40.0, 3.666667, 0.0
    .float  0.0, -80.0, 4.0, 0.0, 0.0, -80.0
    .float  5.666667, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   western_stage_at_z_n
    .4byte  8

entry   building_stage_x
    .float  0.066667, 0.0, 18.276796, 24851.578, 0.266667, 183.22104
    .float  183.26108, 24871.701, 0.833333, -400.0092, -400.0054, 24901.145
    .float  1.133333, -1339.448, -1339.4359, 24646.82, 1.466667, -2536.62
    .float  -2536.61, 24001.771, 2.0, -4326.8315, -4326.8213, 22158.473
    .float  2.433333, -5576.18, -5576.1714, 20008.38, 4.8, -4823.889
    .float  -4823.892, 1998.3766, 4.966667, -3686.105, -3686.0889, 1288.191
    .float  5.133333, -2527.8438, -2527.8342, 770.921, 5.6, -269.39978
    .float  -269.39716, 197.10416, 5.666667, -207.73598, -207.73811, 183.08951
    .float  5.933333, -93.201294, -93.19981, 132.02066, 6.0, -25.605564
    .float  0.0, 128.74332

entry   building_stage_x_n
    .4byte  14

entry   building_stage_y
    .float  0.066667, 0.0, -7.173915, 5231.2734, 0.766667, -527.992
    .float  -527.9885, 5081.867, 1.133333, -1001.0599, -1001.0594, 4802.9053
    .float  1.466667, -1413.4178, -1413.4209, 4398.7456, 1.766667, -1712.0516
    .float  -1712.0527, 3927.746, 2.533333, -1934.9883, -1934.9888, 2464.215
    .float  2.8, -1791.6664, -1791.667, 1971.6077, 3.233333, -1586.3901
    .float  -1586.3909, 1236.5701, 3.866667, -1171.0808, -1171.083, 355.71893
    .float  4.0, -956.634, -956.63043, 210.1131, 4.333333, -409.89716
    .float  -409.89725, -4.8909, 4.833333, -99.54653, -99.54615, -116.5506
    .float  5.466667, -19.14409, -19.143744, -146.61636, 6.0, -1.14362
    .float  0.0, -151.09222

entry   building_stage_y_n
    .4byte  14

entry   building_stage_z
    .float  0.066667, 0.0, -118.58777, 17432.54, 0.133333, -470.66965
    .float  -470.63705, 17416.785, 0.633333, -3681.8103, -3681.79, 16352.497
    .float  1.033333, -5664.4893, -5664.4907, 14461.089, 3.266667, -4915.883
    .float  -4915.8755, -1477.7949, 3.666667, -3056.9827, -3056.9878, -3075.8433
    .float  3.866667, -1997.2744, -1997.2667, -3584.727, 3.966667, -1290.7567
    .float  -1290.7562, -3752.5698, 4.233333, 620.799, 620.7957, -3818.8242
    .float  4.6, 2140.9348, 2140.9314, -3284.7212, 4.733333, 2489.5837
    .float  2489.5698, -2974.707, 5.066667, 2781.7534, 2781.7505, -2067.921
    .float  5.4, 1810.5187, 1810.5211, -1262.5156, 5.6, 659.3686
    .float  659.37164, -1010.36914, 5.666667, 535.3891, 535.38916, -975.1218
    .float  5.933333, 294.48923, 294.49173, -829.92993, 6.0, 82.507385
    .float  0.0, -819.448

entry   building_stage_z_n
    .4byte  17

entry   building_stage_at_x
    .float  0.066667, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   building_stage_at_x_n
    .4byte  2

entry   building_stage_at_y
    .float  0.066667, 0.0, 0.0, 50.0, 6.0, 0.0
    .float  0.0, 100.0

entry   building_stage_at_y_n
    .4byte  2

entry   building_stage_at_z
    .float  0.066667, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   building_stage_at_z_n
    .4byte  2

entry   tower_stage_x
    .float  0.033333, 0.0, 0.098658, 3436.804, 0.7, -42.367302
    .float  -42.36317, 3431.9407, 1.266667, -348.49887, -348.4941, 3335.6216
    .float  1.3, -394.00076, -394.01184, 3323.704, 1.433333, -744.76715
    .float  -744.7658, 3249.138, 1.766667, -1653.6769, -1653.6774, 2845.442
    .float  1.933333, -2022.8472, -2022.8431, 2538.2637, 2.233333, -2471.2515
    .float  -2471.2493, 1853.4514, 2.833333, -1647.7732, -1647.7744, 514.5274
    .float  2.966667, -1195.2823, -1195.2827, 323.81668, 3.133333, -874.9609
    .float  -874.96027, 162.231, 6.0, -0.044892, 0.0, -689.2314

entry   tower_stage_x_n
    .4byte  12

entry   tower_stage_y
    .float  0.033333, 0.0, -2.42296, 2971.245, 0.633333, -212.65337
    .float  -212.65137, 2920.2788, 1.2, -587.29065, -587.2904, 2698.1282
    .float  1.333333, -780.82434, -780.8288, 2611.771, 1.533333, -1339.7203
    .float  -1339.7153, 2394.349, 2.0, -1653.3373, -1653.3375, 1644.8594
    .float  2.466667, -1029.9008, -1029.8994, 1021.956, 3.0, -338.4475
    .float  -338.44852, 652.7655, 3.1, -273.81985, -273.8204, 623.414
    .float  4.5, -40.142605, -40.142754, 437.78696, 6.0, -0.004449
    .float  0.0, 420.4846

entry   tower_stage_y_n
    .4byte  11

entry   tower_stage_z
    .float  0.033333, 0.0, 0.023801, 216.41466, 1.2, -16.17997
    .float  -16.180202, 212.81944, 1.7, -89.10964, -89.109314, 189.13805
    .float  2.233333, -156.22815, -156.22823, 121.47534, 3.0, -68.87963
    .float  -68.87951, 21.201864, 3.133333, -56.558468, -56.55846, 13.204639
    .float  6.0, -0.002875, 0.0, -42.22705

entry   tower_stage_z_n
    .4byte  7

entry   tower_stage_at_x
    .float  0.033333, 0.0, 1.15545, 4255.295, 0.6, 61.117462
    .float  61.117016, 4271.9517, 1.2, -67.24732, -67.26298, 4291.607
    .float  1.366667, -332.1577, -332.15057, 4263.015, 1.6, -1029.592
    .float  -1029.5891, 4106.189, 2.066667, -2245.889, -2245.8926, 3322.4958
    .float  2.566667, -2381.869, -2381.8728, 2082.2524, 2.966667, -1268.1672
    .float  -1268.1676, 1319.8077, 3.133333, -928.59546, -928.59607, 1148.2665
    .float  6.0, -0.043647, 0.0, 245.78464

entry   tower_stage_at_x_n
    .4byte  10

entry   tower_stage_at_y
    .float  0.033333, 0.0, -2.452833, 3542.1665, 1.066667, -595.9175
    .float  -595.9188, 3314.7256, 1.233333, -766.80383, -766.80566, 3201.1597
    .float  1.333333, -985.8736, -985.8754, 3117.5156, 1.6, -1866.0679
    .float  -1866.0677, 2722.8574, 2.1, -2089.2983, -2089.2986, 1661.5435
    .float  2.366667, -1639.2064, -1639.2058, 1165.214, 3.0, -532.24884
    .float  -532.2501, 455.95016, 3.133333, -427.08057, -427.08038, 394.8289
    .float  4.9, -53.7309, -53.730934, 41.44893, 6.0, -0.038767
    .float  0.0, 19.68315

entry   tower_stage_at_y_n
    .4byte  11

entry   tower_stage_at_z
    .float  0.033333, 0.0, 0.091094, 276.80817, 1.266667, -4.83601
    .float  -4.837074, 280.7474, 1.8, -95.753944, -95.75384, 255.85208
    .float  2.3, -162.06052, -162.06038, 188.81102, 3.0, -73.36974
    .float  -73.3698, 94.39163, 3.166667, -58.95259, -58.952377, 83.88823
    .float  6.0, -0.003027, 0.0, 26.764387

entry   tower_stage_at_z_n
    .4byte  7

entry   room_00_stage_x
    .float  0.0, 0.0, 1.807169, 0.0, 0.833333, 75.85038
    .float  75.85038, 33.943123, 1.5, 84.04539, 84.04542, 90.76249
    .float  1.866667, 44.574543, 44.574543, 115.325195, 3.0, -34.510765
    .float  -34.510906, 130.94333, 3.366667, -61.28311, -61.283115, 113.04057
    .float  3.6, -87.06235, -87.062294, 96.224884, 4.166667, -114.92854
    .float  -114.928406, 34.16198, 4.466667, -42.60325, -42.602726, 7.510117
    .float  4.733333, -8.367145, -8.367087, 2.364238, 5.966667, 0.0
    .float  0.0, 0.0

entry   room_00_stage_x_n
    .4byte  11

entry   room_00_stage_y
    .float  0.0, 0.0, -0.146513, 12.0, 1.166667, 25.623129
    .float  25.623148, 15.055949, 1.7, 77.44115, 77.44105, 39.255066
    .float  2.366667, 102.43036, 102.43081, 113.2771, 2.733333, -56.585194
    .float  -56.58485, 118.62034, 3.0, -61.82537, -61.825436, 101.37071
    .float  3.633333, -61.519535, -61.51967, 55.908962, 4.133333, -36.421684
    .float  -36.42131, 32.30382, 5.7, 0.0, 0.0, 18.0
    .float  5.966667, 0.0, 0.0, 18.0

entry   room_00_stage_y_n
    .4byte  10

entry   room_00_stage_z
    .float  0.0, 0.0, 0.095913, -180.0, 1.2, 49.53246
    .float  49.53234, -163.98293, 1.933333, 81.95675, 81.95661, -109.80085
    .float  2.533333, 150.72322, 150.72348, -47.65775, 3.433333, 111.30274
    .float  111.30293, 73.789276, 4.2, -6.008081, -6.009045, 121.109375
    .float  4.533333, -92.470314, -92.46952, 100.06231, 5.633333, -0.903714
    .float  -0.903748, 43.036293, 5.966667, 0.0, 0.0, 43.036293

entry   room_00_stage_z_n
    .4byte  9

entry   room_00_stage_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 5.966667, 0.0
    .float  0.0, 0.0

entry   room_00_stage_at_x_n
    .4byte  2

entry   room_00_stage_at_y
    .float  0.0, 0.0, 0.0, 65.0, 0.0, 0.0
    .float  0.0, 65.0, 5.3, 0.0, 0.0, 15.0
    .float  5.966667, 0.0, 0.0, 15.0

entry   room_00_stage_at_y_n
    .4byte  4

entry   room_00_stage_at_z
    .float  0.033333, 0.0, 0.0, 0.0, 5.966667, 0.0
    .float  0.0, 0.0

entry   room_00_stage_at_z_n
    .4byte  2

entry   great_bm_stage_x
    .float  0.0, 0.0, -8.302703, -50.0, 1.5, 17.733032
    .float  17.733015, -42.727776, 2.733333, 17.489721, 17.489712, -11.45466
    .float  5.466667, 0.011702, 0.011702, 0.005793, 5.966667, -0.002947
    .float  0.0, 0.0

entry   great_bm_stage_x_n
    .4byte  5

entry   great_bm_stage_y
    .float  0.0, 0.0, 203.27458, -400.0, 1.633333, 217.91115
    .float  217.91115, -30.168556, 1.966667, 186.455, 186.455, 37.876884
    .float  2.666667, 102.4117, 102.411804, 136.38133, 5.333333, 0.977882
    .float  0.978673, 170.19632, 5.966667, -0.056625, 0.0, 170.15997

entry   great_bm_stage_y_n
    .4byte  6

entry   great_bm_stage_z
    .float  0.0, 0.0, 156.53413, 450.0, 1.633333, -30.157171
    .float  -30.15427, 562.0563, 2.166667, -118.98315, -118.98306, 521.1573
    .float  2.4, -138.66914, -138.66905, 490.76776, 3.8, -112.63711
    .float  -112.63709, 297.30743, 5.333333, 2.237745, 2.237847, 213.23965
    .float  5.966667, -0.130461, 0.0, 213.15654

entry   great_bm_stage_z_n
    .4byte  7

entry   great_bm_stage_at_x
    .float  0.033333, 0.0, -6.671791, 45.858578, 5.333333, 0.0
    .float  0.0, 1.877673, 5.966667, 0.0, 0.0, 1.877673

entry   great_bm_stage_at_x_n
    .4byte  3

entry   great_bm_stage_at_y
    .float  0.033333, 0.0, -29.693295, 199.62505, 5.266667, -1.032484
    .float  -1.032479, 3.901367, 5.966667, 0.0, 0.0, 3.884109

entry   great_bm_stage_at_y_n
    .4byte  3

entry   great_bm_stage_at_z
    .float  0.033333, 0.0, 14.539499, -75.89752, 5.333333, 0.0
    .float  0.0, 19.947296, 5.966667, 0.0, 0.0, 19.947296

entry   great_bm_stage_at_z_n
    .4byte  3

entry   furnace_stage_x
    .float  0.033333, 0.0, 0.0, 0.0, 4.3, 0.0
    .float  0.0, 0.0, 5.633334, 0.0, 0.0, 0.0
    .float  5.966667, 0.0, 0.0, 0.0

entry   furnace_stage_x_n
    .4byte  4

entry   furnace_stage_y
    .float  0.033333, 0.0, 0.0, 380.0, 4.3, 0.0
    .float  0.0, 120.0, 5.633334, 0.0, 0.0, 15.0
    .float  5.966667, 0.0, 0.0, 15.0

entry   furnace_stage_y_n
    .4byte  4

entry   furnace_stage_z
    .float  0.033333, 0.0, 0.0, 300.0, 4.3, 0.0
    .float  0.0, 300.0, 5.633334, 0.0, 0.0, 50.0
    .float  5.966667, 0.0, 0.0, 50.0

entry   furnace_stage_z_n
    .4byte  4

entry   furnace_stage_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 4.3, 0.0
    .float  0.0, 0.0, 5.633334, 0.0, 0.0, 0.0
    .float  5.966667, 0.0, 0.0, 0.0

entry   furnace_stage_at_x_n
    .4byte  4

entry   furnace_stage_at_y
    .float  0.033333, 0.0, 0.0, 360.0, 4.3, 0.0
    .float  0.0, 20.0, 5.633334, 0.0, 0.0, 15.0
    .float  5.966667, 0.0, 0.0, 15.0

entry   furnace_stage_at_y_n
    .4byte  4

entry   furnace_stage_at_z
    .float  0.033333, 0.0, 0.0, 0.0, 4.3, 0.0
    .float  0.0, 0.0, 5.633334, 0.0, 0.0, 0.0
    .float  5.966667, 0.0, 0.0, 0.0

entry   furnace_stage_at_z_n
    .4byte  4

entry   scene_9_x
    .float  0.0, 0.0, 0.0, -5.614334, 4.666667, 0.0
    .float  0.0, -5.81989, 6.8, 0.0, 0.0, -4.657864
    .float  6.833333, 0.0, 0.0, 3.576535, 13.633333, 0.0
    .float  0.0, 2.859663

entry   scene_9_x_n
    .4byte  5

entry   scene_9_y
    .float  0.0, 0.0, 0.0, 0.932802, 4.666667, 0.0
    .float  0.0, 0.42256, 6.8, 0.0, 0.0, 15.219139
    .float  6.833333, 0.0, 0.0, 12.466114, 13.633333, 0.0
    .float  0.0, 13.894015

entry   scene_9_y_n
    .4byte  5

entry   scene_9_z
    .float  0.0, 0.0, 0.0, 7.228378, 4.666667, 0.0
    .float  0.0, 6.873984, 6.8, 0.0, 0.0, 7.125625
    .float  6.833333, -79.35219, -79.35219, 79.302895, 7.333333, -39.03757
    .float  -39.03757, 51.955917, 7.666667, -24.041796, -24.041796, 41.73275
    .float  8.666667, -10.29988, -10.29988, 25.84446, 9.666667, -6.340219
    .float  -6.340219, 18.272102, 13.633333, -2.00019, -2.00019, 5.670148

entry   scene_9_z_n
    .4byte  9

entry   scene_9_at_x
    .float  0.0, 0.0, 0.0, -2.230563, 4.666667, 0.0
    .float  0.0, -4.301314, 6.8, 0.0, 0.0, -3.644
    .float  6.833333, -0.070003, -0.070003, 3.004, 13.633333, 0.0
    .float  0.0, 2.809

entry   scene_9_at_x_n
    .4byte  5

entry   scene_9_at_y
    .float  0.0, 0.0, 0.0, 1.582595, 4.666667, 0.0
    .float  0.0, 1.578057, 6.8, 0.0, 0.0, 16.318
    .float  6.833333, -0.062767, -0.062767, 14.172, 13.633333, 0.0
    .float  0.0, 14.046

entry   scene_9_at_y_n
    .4byte  5

entry   scene_9_at_z
    .float  0.0, 0.0, 0.0, 5.846672, 4.666667, 0.0
    .float  0.0, 1.236525, 6.8, 0.0, 0.0, 3.039
    .float  6.833333, 0.274175, 0.274175, -3.051, 13.633333, 0.0
    .float  0.0, -1.804

entry   scene_9_at_z_n
    .4byte  5

entry   scene_9_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 4.666667, 0.0
    .float  0.0, 45.0, 6.8, 0.0, 0.0, 45.0
    .float  6.833333, 10.089186, 10.089186, 10.0, 13.633333, 10.156219
    .float  10.156219, 80.0

entry   scene_9_view_ang_n
    .4byte  5

entry   scene_9_zang
    .float  0.0, 0.0, 0.0, 0.0, 4.666667, 0.0
    .float  0.0, 0.0, 6.8, 0.0, 0.0, 0.0
    .float  6.833333, 0.0, 0.0, 0.0, 13.633333, 0.0
    .float  0.0, 0.0

entry   scene_9_zang_n
    .4byte  5

entry   scene_13_x
    .float  0.0, -0.035274, -0.035274, 2.039311, 3.4, -0.03939
    .float  -0.03939, 1.903727, 3.433333, -8.559947, -8.559947, 36.331512
    .float  9.566667, 0.0, 0.0, 17.260979, 10.2, 0.0
    .float  0.0, 17.260979, 10.233334, 0.0, 0.0, 2.952324
    .float  13.633333, 0.0, 0.0, 2.952324

entry   scene_13_x_n
    .4byte  7

entry   scene_13_y
    .float  0.0, 21.258276, 21.258276, 4949.025, 3.4, 21.268707
    .float  21.268707, 5022.7534, 3.433333, 0.13549, 0.13549, 5034.6553
    .float  9.566667, 0.0, 0.0, 5036.142, 10.2, -52.420017
    .float  -52.420017, 5021.494, 10.233334, 0.0, 0.0, 5017.455
    .float  13.633333, 0.0, 0.0, 5017.455

entry   scene_13_y_n
    .4byte  7

entry   scene_13_z
    .float  0.0, 78.92263, 78.92263, -313.29645, 3.4, 81.023994
    .float  81.023994, -33.185753, 3.433333, 12.887207, 12.887207, -3.087758
    .float  9.566667, 0.0, 0.0, 25.58609, 10.2, 0.0
    .float  0.0, 25.58609, 10.233334, 0.0, 0.0, 10142.362
    .float  13.633333, 0.0, 0.0, 10142.362

entry   scene_13_z_n
    .4byte  7

entry   scene_13_at_x
    .float  0.0, 0.020422, 0.020422, 1.812824, 3.4, 0.019308
    .float  0.019308, 1.881554, 3.433333, 0.0, 0.0, 3.545731
    .float  9.566667, 0.0, 0.0, 3.545731, 10.2, -14.190659
    .float  -14.190659, 0.126099, 10.233334, 0.0, 0.0, 2.919505
    .float  13.633333, 0.0, 0.0, 2.919505

entry   scene_13_at_x_n
    .4byte  7

entry   scene_13_at_y
    .float  0.0, 0.162183, 0.162183, 5030.087, 3.4, 0.170468
    .float  0.170468, 5030.6895, 3.433333, 0.0, 0.0, 5029.867
    .float  9.566667, 0.0, 0.0, 5029.867, 10.2, 47.151257
    .float  47.151257, 5039.3906, 10.233334, 0.0, 0.0, 5021.074
    .float  13.633333, 0.0, 0.0, 5021.074

entry   scene_13_at_y_n
    .4byte  7

entry   scene_13_at_z
    .float  0.0, -0.042656, -0.042656, -2.613487, 3.4, -0.042222
    .float  -0.042222, -2.770281, 3.433333, 0.0, 0.0, -5.055053
    .float  9.566667, 0.0, 0.0, -5.055053, 10.2, 0.0
    .float  0.0, -5.055053, 10.233334, 0.0, 0.0, 10187.383
    .float  13.633333, 0.0, 0.0, 10187.383

entry   scene_13_at_z_n
    .4byte  7

entry   scene_13_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 3.4, 0.0
    .float  0.0, 45.0, 3.433333, 0.0, 0.0, 45.0
    .float  9.566667, 0.0, 0.0, 45.0, 10.2, 0.0
    .float  0.0, 45.0, 10.233334, 0.0, 0.0, 45.0
    .float  13.633333, 0.0, 0.0, 45.0

entry   scene_13_view_ang_n
    .4byte  7

entry   scene_13_zang
    .float  0.0, 0.0, 0.0, 0.0, 3.4, 0.0
    .float  0.0, 0.0, 3.433333, 0.0, 0.0, 0.0
    .float  9.566667, 0.0, 0.0, 0.0, 10.2, 0.0
    .float  0.0, 0.0, 10.233334, 0.0, 0.0, 0.0
    .float  13.633333, 0.0, 0.0, 0.0

entry   scene_13_zang_n
    .4byte  7

entry   scene_10_x
    .float  0.0, 0.0, 0.0, -4.303327, 2.666667, 0.0
    .float  0.0, 50.116173, 2.7, -1.051775, -1.051775, 36.583355
    .float  3.6, -0.951184, -0.951184, 35.69587, 5.233333, 0.0
    .float  0.0, 36.700764, 5.266667, 0.0, 0.0, 56.78394
    .float  6.8, 0.0, 0.0, 47.13409

entry   scene_10_x_n
    .4byte  7

entry   scene_10_y
    .float  0.0, -26.225004, -26.225004, 146.14507, 2.666667, 0.0
    .float  0.0, 103.70926, 2.7, 8.309806, 8.309806, 165.80386
    .float  3.6, 6.471218, 6.471218, 173.2392, 5.233333, 0.0
    .float  0.0, 154.14493, 5.266667, 0.0, 0.0, -56.496902
    .float  6.8, 0.0, 0.0, -59.337677

entry   scene_10_y_n
    .4byte  7

entry   scene_10_z
    .float  0.0, 0.0, 0.0, -386.6702, 2.666667, 0.0
    .float  0.0, -413.2992, 2.7, 26.162188, 26.162188, -421.99472
    .float  3.6, 27.872906, 27.872906, -395.62686, 5.233333, 0.0
    .float  0.0, -371.4165, 5.266667, 0.0, 0.0, -233.2682
    .float  6.8, 0.0, 0.0, -247.35149

entry   scene_10_z_n
    .4byte  7

entry   scene_10_at_x
    .float  0.0, 0.0, 0.0, 30.425, 2.666667, 0.0
    .float  0.0, 29.423033, 2.7, -1.20311, -1.20311, 33.49729
    .float  3.6, -1.042071, -1.042071, 32.370705, 5.233333, 0.0
    .float  0.0, 30.700912, 5.266667, 0.0, 0.0, 15.022213
    .float  6.8, 0.0, 0.0, 43.27825

entry   scene_10_at_x_n
    .4byte  7

entry   scene_10_at_y
    .float  0.0, 0.0, 0.0, 115.677, 2.666667, 0.0
    .float  0.0, 116.36871, 2.7, 4.929104, 4.929104, 121.578094
    .float  3.6, 3.414504, 3.414504, 125.58696, 5.233333, 0.0
    .float  0.0, 79.39747, 5.266667, 0.0, 0.0, 68.192825
    .float  6.8, 0.0, 0.0, -45.730873

entry   scene_10_at_y_n
    .4byte  7

entry   scene_10_at_z
    .float  0.0, 0.0, 0.0, -429.336, 2.666667, 0.0
    .float  0.0, -427.27438, 2.7, 29.976099, 29.976099, -402.21796
    .float  3.6, 28.169794, 28.169794, -374.31787, 5.233333, 0.0
    .float  0.0, -332.96704, 5.266667, 0.0, 0.0, -374.86896
    .float  6.8, 0.0, 0.0, -262.03525

entry   scene_10_at_z_n
    .4byte  7

entry   scene_10_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 2.666667, 0.0
    .float  0.0, 45.0, 2.7, 0.0, 0.0, 45.0
    .float  3.6, 0.0, 0.0, 45.0, 5.233333, 0.0
    .float  0.0, 45.0, 5.266667, 0.0, 0.0, 45.0
    .float  6.8, 0.0, 0.0, 45.0

entry   scene_10_view_ang_n
    .4byte  7

entry   scene_10_zang
    .float  0.0, 0.0, 0.0, 0.0, 2.666667, 0.0
    .float  0.0, 0.0, 2.7, 0.0, 0.0, 0.0
    .float  3.6, 0.0, 0.0, 0.0, 5.233333, 0.0
    .float  0.0, 0.0, 5.266667, 0.0, 0.0, 0.0
    .float  6.8, 0.0, 0.0, 0.0

entry   scene_10_zang_n
    .4byte  7

entry   delsol_victory_2_x
    .float  0.033333, 0.0, 0.0, 7.973478, 8.0, 0.0
    .float  0.0, 7.973478

entry   delsol_victory_2_x_n
    .4byte  2

entry   delsol_victory_2_y
    .float  0.033333, 0.0, 0.0, 13.90931, 8.0, 0.0
    .float  0.0, 13.90931

entry   delsol_victory_2_y_n
    .4byte  2

entry   delsol_victory_2_z
    .float  0.033333, 0.0, 0.0, -15.74947, 8.0, 0.0
    .float  0.0, -15.74947

entry   delsol_victory_2_z_n
    .4byte  2

entry   delsol_victory_2_at_x
    .float  0.033333, 0.0, 0.0, -1.289914, 1.8, 0.049296
    .float  0.049296, -0.897188, 8.0, 0.0, 0.0, -0.897188

entry   delsol_victory_2_at_x_n
    .4byte  3

entry   delsol_victory_2_at_y
    .float  0.033333, 0.0, 0.0, 13.08427, 1.8, 0.0
    .float  0.0, 13.08427, 8.0, 0.0, 0.0, 13.08427

entry   delsol_victory_2_at_y_n
    .4byte  3

entry   delsol_victory_2_at_z
    .float  0.033333, 0.0, 0.0, -1.809775, 1.8, 0.936626
    .float  0.936626, 5.652009, 8.0, 0.0, 0.0, 5.652009

entry   delsol_victory_2_at_z_n
    .4byte  3

entry   delsol_victory_2_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   delsol_victory_2_view_ang_n
    .4byte  1

entry   delsol_victory_2_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   delsol_victory_2_zang_n
    .4byte  1

entry   delsol_victory_1_x
    .float  0.033333, 0.0, 0.0, 7.973478, 8.0, 0.0
    .float  0.0, 7.973478

entry   delsol_victory_1_x_n
    .4byte  2

entry   delsol_victory_1_y
    .float  0.033333, 0.0, 0.0, 13.90931, 8.0, 0.0
    .float  0.0, 13.90931

entry   delsol_victory_1_y_n
    .4byte  2

entry   delsol_victory_1_z
    .float  0.033333, 0.0, 0.0, -15.74947, 8.0, 0.0
    .float  0.0, -15.74947

entry   delsol_victory_1_z_n
    .4byte  2

entry   delsol_victory_1_at_x
    .float  0.033333, 0.0, 0.0, -1.289914, 1.8, 0.049296
    .float  0.049296, -0.897188, 8.0, 0.0, 0.0, -0.897188

entry   delsol_victory_1_at_x_n
    .4byte  3

entry   delsol_victory_1_at_y
    .float  0.033333, 0.0, 0.0, 13.08427, 1.8, 0.0
    .float  0.0, 13.08427, 8.0, 0.0, 0.0, 13.08427

entry   delsol_victory_1_at_y_n
    .4byte  3

entry   delsol_victory_1_at_z
    .float  0.033333, 0.0, 0.0, -1.809775, 1.8, 0.936626
    .float  0.936626, 5.652009, 8.0, 0.0, 0.0, 5.652009

entry   delsol_victory_1_at_z_n
    .4byte  3

entry   delsol_victory_1_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   delsol_victory_1_view_ang_n
    .4byte  1

entry   delsol_victory_1_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   delsol_victory_1_zang_n
    .4byte  1

entry   delsol_victory_0_x
    .float  0.033333, 0.0, 0.0, 7.973478, 8.0, 0.0
    .float  0.0, 7.973478

entry   delsol_victory_0_x_n
    .4byte  2

entry   delsol_victory_0_y
    .float  0.033333, 0.0, 0.0, 13.90931, 8.0, 0.0
    .float  0.0, 13.90931

entry   delsol_victory_0_y_n
    .4byte  2

entry   delsol_victory_0_z
    .float  0.033333, 0.0, 0.0, -15.74947, 8.0, 0.0
    .float  0.0, -15.74947

entry   delsol_victory_0_z_n
    .4byte  2

entry   delsol_victory_0_at_x
    .float  0.033333, 0.0, 0.0, -1.289914, 1.8, 0.049296
    .float  0.049296, -0.897188, 8.0, 0.0, 0.0, -0.897188

entry   delsol_victory_0_at_x_n
    .4byte  3

entry   delsol_victory_0_at_y
    .float  0.033333, 0.0, 0.0, 13.08427, 1.8, 0.0
    .float  0.0, 13.08427, 8.0, 0.0, 0.0, 13.08427

entry   delsol_victory_0_at_y_n
    .4byte  3

entry   delsol_victory_0_at_z
    .float  0.033333, 0.0, 0.0, -1.809775, 1.8, 0.936626
    .float  0.936626, 5.652009, 8.0, 0.0, 0.0, 5.652009

entry   delsol_victory_0_at_z_n
    .4byte  3

entry   delsol_victory_0_view_ang
    .float  0.033333, 0.0, 0.0, 45.0

entry   delsol_victory_0_view_ang_n
    .4byte  1

entry   delsol_victory_0_zang
    .float  0.033333, 0.0, 0.0, 0.0

entry   delsol_victory_0_zang_n
    .4byte  1

entry   tower_flight_x
    .float  0.033333, 0.0, 0.04295, -5031.371, 25.066668, 64.77443
    .float  64.7745, -4195.2646, 32.733334, 79.25295, 79.25286, -3640.126
    .float  41.233334, 86.145065, 86.144966, -2926.908, 47.633335, 71.309395
    .float  71.30896, -2405.9644, 55.266666, -10.184723, -10.184433, -2166.3125
    .float  63.9, -34.583336, -34.583763, -2430.7188, 69.23333, 40.844433
    .float  40.847454, -2475.1272, 81.2, 148.14648, 148.1441, -1191.4907
    .float  83.066666, 167.6699, 167.671, -898.7893, 88.4, 207.01993
    .float  207.02097, 114.49133, 90.833336, 215.55627, 215.5543, 631.81116
    .float  92.73333, 191.4371, 191.43849, 1022.6986, 94.3, 161.77498
    .float  161.77582, 1299.4974, 99.0, -14.362791, -14.363496, 1665.6597
    .float  100.76667, -86.75587, -86.75588, 1560.4082, 104.23333, -76.92784
    .float  -76.92728, 1237.7097, 106.6, 16.312866, 16.312984, 1175.7224
    .float  109.066666, -64.44297, -64.44174, 1159.3563, 110.066666, -89.86451
    .float  -89.8661, 1076.7583, 114.86667, -180.44167, -180.4447, 463.8656
    .float  117.2, -211.43747, -211.43697, -4.233398, 120.7, -221.37949
    .float  -221.38014, -766.4987, 123.3, -193.09232, -193.09317, -1321.5496
    .float  128.2, -104.910225, -104.90937, -2029.377, 136.5, 52.292187
    .float  52.296177, -2326.759, 139.2, 81.171616, 81.17217, -2143.8616
    .float  142.7, 117.82568, 117.824295, -1799.2177, 146.0, 173.5314
    .float  173.53468, -1325.4468, 149.16667, 193.44412, 193.4424, -736.54956
    .float  153.46666, 195.17516, 195.17604, 106.2959, 157.4, 158.22292
    .float  158.22209, 823.02216, 162.66667, 110.43633, 110.43676, 1511.7946
    .float  169.2, 74.8771, 74.87598, 2118.5996, 179.2, -38.35821
    .float  -38.358727, 2312.7673, 181.46666, -82.44183, -82.441444, 2183.0364
    .float  184.8, -110.488594, -110.489204, 1845.1393, 191.63333, -87.311386
    .float  -87.307724, 1130.8077, 202.56667, -62.688816, -62.688995, 339.12805
    .float  204.86667, -31.939968, -31.940683, 239.86646, 224.9, 0.082392
    .float  0.0824, -61.697754, 240.13333, 1.385183, 1.385234, -27.44757
    .float  253.73334, -4.326894, -4.327092, -5.855896, 262.9, -19.802324
    .float  -19.802574, -74.25491, 266.9, -37.65972, -37.659817, -186.37106
    .float  271.03333, -44.67981, -44.680923, -361.83945, 281.3, -28.025597
    .float  -28.024973, -774.6218, 290.66666, 8.061998, 8.062039, -826.31433
    .float  300.16666, 23.886549, 23.88566, -677.8229, 304.76666, 41.93803
    .float  41.936893, -533.9752, 309.76666, 50.963093, 50.963013, -292.04578
    .float  320.6, 46.145233, 46.145405, 240.15263, 336.56668, 20.121387
    .float  20.12231, 761.0032, 350.8, -7.85423, -7.854716, 847.935
    .float  360.2, -21.957188, -21.956656, 694.9233, 371.2, -30.406384
    .float  -30.40574, 404.01395, 387.8, -27.599062, -27.600296, -89.653336
    .float  430.93332, 0.134281, 0.134521, -632.63525, 456.4, 5.807058
    .float  5.807137, -509.64673, 500.0, 0.0, 0.0, -365.03336

entry   tower_flight_x_n
    .4byte  60

entry   tower_flight_y
    .float  0.033333, 0.0, 0.000925, 465.48438, 53.833332, 1.594872
    .float  1.594854, 513.04065, 79.666664, 1.840231, 1.840223, 553.17816
    .float  93.6, -2.252248, -2.252419, 584.84406, 99.1, 1.511948
    .float  1.512911, 568.14984, 104.2, 20.528746, 20.528547, 583.5456
    .float  105.7, 62.72569, 62.725254, 642.62415, 109.066666, 50.056953
    .float  50.05677, 896.5611, 111.166664, 9.121452, 9.121352, 946.8202
    .float  115.4, 23.67634, 23.676584, 986.56226, 119.96667, 29.291506
    .float  29.291883, 1099.4283, 123.26667, 51.934902, 51.934963, 1229.5396
    .float  126.26667, 55.31778, 55.317757, 1393.9037, 131.93333, 44.530087
    .float  44.530373, 1683.2036, 137.03334, 32.915787, 32.91556, 1884.9445
    .float  141.63333, 23.894041, 23.893703, 2010.6023, 146.73334, 15.995722
    .float  15.99609, 2119.1985, 156.53334, 8.204392, 8.202996, 2208.0352
    .float  170.1, 9.85174, 9.850998, 2278.3093, 180.5, 17.878468
    .float  17.878603, 2425.0679, 187.23334, 15.718209, 15.71809, 2539.1487
    .float  196.13333, 16.856762, 16.856771, 2683.4104, 199.86667, 24.001747
    .float  24.002462, 2756.2012, 202.03334, 7.560239, 7.56212, 2783.4795
    .float  203.0, 60.0, 59.994198, 2812.9456, 204.6, 81.30253
    .float  81.301, 2934.3867, 210.53334, 82.53409, 82.534355, 3424.0479
    .float  236.46666, 75.13327, 75.13232, 5492.9907, 257.0, 60.108994
    .float  60.108284, 6909.001, 266.16666, 32.307327, 32.30739, 7354.66
    .float  270.83334, 19.419973, 19.419727, 7469.749, 283.46667, 14.607674
    .float  14.610113, 7662.6562, 303.96667, 6.495336, 6.494548, 7826.679
    .float  321.6, 3.340885, 3.340492, 7864.6016, 354.56668, 0.981289
    .float  0.9813, 7966.623, 399.0, -3.128051, -3.128281, 7896.4478
    .float  500.0, 0.0, 0.0, 7825.8574

entry   tower_flight_y_n
    .4byte  37

entry   tower_flight_z
    .float  0.033333, 0.0, 0.057222, -6060.848, 22.0, 54.222164
    .float  54.22212, -5434.4062, 35.366665, 85.50684, 85.50672, -4507.532
    .float  40.566666, 101.11225, 101.112335, -4024.003, 48.8, 139.07434
    .float  139.07439, -3051.7173, 52.766666, 160.76517, 160.7656, -2451.874
    .float  56.333332, 167.77681, 167.77641, -1864.0524, 65.63333, 184.1119
    .float  184.11308, -241.28375, 69.1, 187.34233, 187.34283, 409.7187
    .float  74.96667, 165.83961, 165.83885, 1454.8678, 81.23333, 145.10397
    .float  145.1054, 2417.1802, 82.066666, 138.37343, 138.37468, 2536.3052
    .float  89.03333, 46.33934, 46.336617, 3189.2034, 91.166664, -37.751423
    .float  -37.74996, 3214.2766, 94.53333, -152.57147, -152.57343, 2864.7844
    .float  99.5, -217.00287, -217.00246, 1858.5234, 104.8, -214.50113
    .float  -214.50172, 769.58496, 106.1, -212.14168, -212.14246, 489.79916
    .float  107.833336, -209.25415, -209.25159, 128.51682, 112.53333, -187.13803
    .float  -187.13863, -826.3575, 115.23333, -117.9195, -117.918175, -1257.9027
    .float  117.4, -69.06866, -69.06857, -1452.6638, 121.833336, 25.88343
    .float  25.884998, -1581.9924, 123.36667, 101.50311, 101.50727, -1484.3243
    .float  126.03333, 165.43616, 165.43648, -1112.3741, 130.46666, 201.51443
    .float  201.51686, -287.71033, 135.5, 210.72684, 210.72939, 768.15344
    .float  140.26666, 189.22055, 189.21884, 1722.1095, 144.3, 150.0751
    .float  150.07758, 2421.234, 145.8, 113.915794, 113.914696, 2622.0842
    .float  149.63333, 48.834633, 48.834988, 2920.9387, 155.4, -50.921776
    .float  -50.920868, 2945.6516, 159.2, -126.96727, -126.96761, 2578.5613
    .float  164.26666, -145.98413, -145.9853, 1873.2595, 167.83333, -149.60136
    .float  -149.60234, 1345.6248, 170.46666, -153.32866, -153.32811, 948.5628
    .float  179.06667, -141.26895, -141.26817, -366.0578, 181.23334, -117.1857
    .float  -117.1823, -652.3215, 186.0, -65.02083, -65.02079, -1058.9261
    .float  190.96666, -68.622795, -68.619865, -1367.1653, 192.96666, -71.577995
    .float  -71.57715, -1510.185, 199.8, -57.374466, -57.373566, -1965.7247
    .float  202.0, -62.320404, -62.317142, -2097.9937, 203.3, -24.742247
    .float  -24.74229, -2160.5564, 206.83333, 3.906942, 3.907715, -2177.4897
    .float  219.7, 10.129568, 10.129484, -2061.7075, 244.6, 17.757702
    .float  17.757792, -1753.0717, 253.63333, 29.916103, 29.916084, -1542.4402
    .float  260.43332, 40.74322, 40.742756, -1308.3303, 268.53333, 43.07339
    .float  43.072983, -944.403, 282.76666, 55.099617, 55.101166, -298.92877
    .float  286.96667, 57.925446, 57.926083, -58.0737, 299.36667, 49.678707
    .float  49.6783, 619.7352, 306.13333, 23.01498, 23.016672, 892.9039
    .float  315.7, -6.054379, -6.053851, 940.32544, 324.33334, -24.527725
    .float  -24.526941, 824.02936, 335.6, -37.21955, -37.220158, 455.97162
    .float  355.93332, -32.770428, -32.771145, -323.99332, 367.7, -18.560404
    .float  -18.559837, -633.9348, 386.63333, 2.80853, 2.808678, -750.88544
    .float  405.7, 18.176407, 18.177013, -500.97537, 442.26666, 12.389614
    .float  12.389775, 117.847855, 500.0, 0.0, 0.0, 421.58612

entry   tower_flight_z_n
    .4byte  63

entry   building_flight_x
    .float  0.033333, 0.0, 0.021783, -14045.001, 45.4, 68.85958
    .float  68.85911, -12420.606, 53.6, 78.95136, 78.95189, -11813.826
    .float  65.53333, 89.95747, 89.95766, -10799.667, 75.63333, 87.86249
    .float  87.86195, -9883.865, 85.933334, 31.128117, 31.12707, -9189.162
    .float  96.7, -34.07367, -34.072968, -9270.034, 108.6, -43.916138
    .float  -43.917538, -9784.775, 118.76667, 21.400845, 21.397549, -9999.74
    .float  128.93333, 98.17544, 98.175415, -9318.656, 138.23334, 107.50618
    .float  107.5063, -8328.232, 161.7, -18.743418, -18.742819, -7019.0874
    .float  173.46666, -54.895836, -54.89584, -7555.6, 182.66667, -17.48917
    .float  -17.490866, -7924.0693, 200.33333, 67.05416, 67.054886, -7451.937
    .float  220.16667, 161.82297, 161.82373, -5222.1523, 225.13333, 186.75623
    .float  186.75606, -4355.1895, 234.33333, 213.75983, 213.76088, -2486.1182
    .float  243.8, 217.14899, 217.1475, -435.04248, 268.3, 186.42119
    .float  186.42154, 4607.6377, 274.56668, 168.93494, 168.93463, 5724.119
    .float  281.76666, 143.2165, 143.2164, 6849.252, 297.1, 98.62325
    .float  98.62252, 8674.894, 315.4, 18.125296, 18.122267, 9829.183
    .float  328.83334, -32.864716, -32.864307, 9669.589, 342.36667, -45.59641
    .float  -45.596863, 9111.615, 359.66666, -36.730236, -36.73014, 8368.859
    .float  394.1, 0.087805, 0.087561, 7780.1753, 420.7, 8.084174
    .float  8.084323, 7920.758, 468.23334, 4.967344, 4.96683, 8270.117
    .float  500.0, 0.0, 0.0, 8351.214

entry   building_flight_x_n
    .4byte  31

entry   building_flight_y
    .float  0.033333, 0.0, 0.0, 2261.0, 47.333332, -8.776451
    .float  -8.776359, 2039.1943, 71.2, -8.554718, -8.55479, 1813.5692
    .float  87.73333, 10.796763, 10.79653, 1790.3882, 112.0, 6.250913
    .float  6.251503, 2138.8442, 119.3, -19.987778, -19.98813, 2101.4365
    .float  130.73334, -49.47025, -49.470123, 1665.1245, 143.83333, -48.288708
    .float  -48.288383, 992.7766, 165.06667, -11.168839, -11.168918, 304.41443
    .float  178.7, 45.437683, 45.438824, 503.8147, 191.46666, 84.49706
    .float  84.49736, 1402.3954, 204.46666, 71.042625, 71.04276, 2459.8428
    .float  229.1, -8.042296, -8.04216, 3321.268, 244.9, -48.531338
    .float  -48.531475, 2838.132, 256.2, -68.97192, -68.97188, 2171.6975
    .float  269.13333, -66.8245, -66.82579, 1243.053, 277.5, -35.859802
    .float  -35.859802, 800.0781, 296.53333, 0.016484, 0.016434, 588.69055
    .float  318.7, 9.316092, 9.316175, 668.16174, 338.86667, 11.943184
    .float  11.943245, 903.76904, 384.93332, 2.786259, 2.786257, 1237.3124
    .float  420.13333, 0.404725, 0.404764, 1281.8148, 500.0, 0.0
    .float  0.0, 1287.3438

entry   building_flight_y_n
    .4byte  23

entry   building_flight_z
    .float  0.033333, 0.0, 0.0, -17605.0, 38.666668, 19.776213
    .float  19.775684, -17225.164, 55.066666, 31.699467, 31.699474, -16811.852
    .float  69.46667, 53.584312, 53.584793, -16221.414, 81.46667, 100.44574
    .float  100.44573, -15337.9795, 89.36667, 129.8894, 129.88942, -14401.512
    .float  92.63333, 132.26193, 132.26263, -13972.924, 100.7, 135.39748
    .float  135.39758, -12895.808, 113.46667, 153.66444, 153.66388, -11072.877
    .float  116.7, 158.85008, 158.84976, -10566.887, 121.3, 153.45988
    .float  153.45917, -9841.748, 128.03334, 132.7013, 132.70267, -8880.97
    .float  142.03334, 143.95901, 143.96014, -7051.7026, 153.4, 181.25517
    .float  181.25485, -5190.4434, 162.1, 192.74284, 192.74446, -3547.6873
    .float  176.0, 194.03601, 194.03636, -873.7471, 185.66667, 193.58824
    .float  193.58717, 1009.91364, 203.0, 185.03636, 185.03555, 4288.7964
    .float  216.1, 162.38106, 162.38126, 6606.954, 226.06667, 109.70442
    .float  109.70399, 7995.2285, 247.5, -8.081581, -8.082381, 8913.429
    .float  262.1, -65.29006, -65.289154, 8400.741, 271.5, -115.32518
    .float  -115.326126, 7559.112, 288.66666, -180.60019, -180.59921, 4905.299
    .float  299.16666, -192.51654, -192.51506, 2939.8318, 308.8, -203.20605
    .float  -203.20775, 1032.2144, 318.7, -205.46318, -205.4635, -1001.5815
    .float  325.73334, -200.04153, -200.03976, -2428.5264, 357.7, -176.82649
    .float  -176.82802, -8414.043, 394.36667, -148.07423, -148.07124, -14428.644
    .float  424.4, -113.84654, -113.83534, -18380.086, 450.5, -78.82831
    .float  -78.82716, -20906.965, 479.0, -35.54701, -35.54438, -22554.18
    .float  494.83334, -9.282443, -9.142858, -22910.293, 500.0, 0.0
    .float  0.0, -22933.752

entry   building_flight_z_n
    .4byte  35

entry   adv_replay_0_x
    .float  0.033333, 0.0, 0.0, -80.0, 15.0, 4.671857
    .float  4.671857, -80.0, 30.0, 4.666667, 4.666667, 80.0
    .float  45.0, -4.666667, -4.666667, 80.0, 60.0, -4.333333
    .float  -4.333333, -80.0, 75.0, 4.333333, 4.333333, -80.0
    .float  90.0, 4.0, 4.0, 80.0, 105.0, -4.0
    .float  -4.0, 80.0, 120.0, -4.0, -4.0, -80.0
    .float  135.0, 4.0, 4.0, -80.0, 150.0, 4.0
    .float  4.0, 80.0, 165.0, -4.0, -4.0, 80.0
    .float  180.0, -4.0, -4.0, -80.0, 195.0, 4.0
    .float  4.0, -80.0, 210.0, 4.0, 4.0, 80.0
    .float  225.0, -4.333333, -4.333333, 80.0, 240.0, 0.0
    .float  0.0, -80.0

entry   adv_replay_0_x_n
    .4byte  17

entry   adv_replay_0_y
    .float  0.033333, 0.0, 0.0, 5.5, 240.0, 0.0
    .float  0.0, 5.5

entry   adv_replay_0_y_n
    .4byte  2

entry   adv_replay_0_z
    .float  0.033333, 0.0, 0.0, -80.0, 15.0, 4.004449
    .float  4.004449, 80.0, 30.0, -4.0, -4.0, 80.0
    .float  45.0, -4.0, -4.0, -80.0, 60.0, 4.0
    .float  4.0, -80.0, 75.0, 4.0, 4.0, 80.0
    .float  90.0, -4.0, -4.0, 80.0, 105.0, -4.0
    .float  -4.0, -80.0, 120.0, 4.0, 4.0, -80.0
    .float  135.0, 4.0, 4.0, 80.0, 150.0, -4.0
    .float  -4.0, 80.0, 165.0, -4.0, -4.0, -80.0
    .float  180.0, 4.0, 4.0, -80.0, 195.0, 4.0
    .float  4.0, 80.0, 210.0, -4.0, -4.0, 80.0
    .float  225.0, -4.0, -4.0, -80.0, 240.0, 0.0
    .float  0.0, -80.0

entry   adv_replay_0_z_n
    .4byte  17

entry   adv_replay_0_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 240.0, 0.0
    .float  0.0, 0.0

entry   adv_replay_0_at_x_n
    .4byte  2

entry   adv_replay_0_at_y
    .float  0.033333, 0.0, 0.0, 0.0, 240.0, 0.0
    .float  0.0, 0.0

entry   adv_replay_0_at_y_n
    .4byte  2

entry   adv_replay_0_at_z
    .float  0.033333, 0.0, 0.0, 0.0, 240.0, 0.0
    .float  0.0, 0.0

entry   adv_replay_0_at_z_n
    .4byte  2

entry   adv_replay_0_view_ang
    .float  0.033333, 0.0, 0.0, 41.539, 240.0, 0.0
    .float  0.0, 41.539

entry   adv_replay_0_view_ang_n
    .4byte  2

entry   adv_replay_0_zang
    .float  0.033333, 0.0, 0.0, 0.0, 240.0, 0.0
    .float  0.0, 0.0

entry   adv_replay_0_zang_n
    .4byte  2

entry   adv_replay_1_x
    .float  0.033333, 0.0, 0.0, -121.02522, 2.666667, 0.0
    .float  0.0, -39.917366

entry   adv_replay_1_x_n
    .4byte  2

entry   adv_replay_1_y
    .float  0.033333, 0.0, 0.0, 2.825731, 2.666667, 0.0
    .float  0.0, 8.619168

entry   adv_replay_1_y_n
    .4byte  2

entry   adv_replay_1_z
    .float  0.033333, 0.0, 0.0, -562.07654, 2.666667, 0.0
    .float  0.0, -184.4929

entry   adv_replay_1_z_n
    .4byte  2

entry   adv_replay_1_at_x
    .float  0.129966, 0.048743, 0.048743, 20.0, 1.05915, -18.198753
    .float  -18.198753, 11.0, 2.666667, 0.0, 0.0, -0.48291

entry   adv_replay_1_at_x_n
    .4byte  3

entry   adv_replay_1_at_y
    .float  0.033333, 0.0, 0.0, 11.435924, 2.666667, 0.0
    .float  0.0, 11.435924

entry   adv_replay_1_at_y_n
    .4byte  2

entry   adv_replay_1_at_z
    .float  0.033333, 0.0, 0.0, -0.912842, 2.666667, 0.0
    .float  0.0, -0.912842

entry   adv_replay_1_at_z_n
    .4byte  2

entry   raxel_victory_1_x
    .float  0.0, -1.139528, -1.139528, 5.923717, 2.1, 0.0
    .float  0.0, 5.161578, 2.133333, 3.109269, 3.109269, -4.778946
    .float  8.333333, 0.0, 0.0, 3.424373

entry   raxel_victory_1_x_n
    .4byte  4

entry   raxel_victory_1_y
    .float  0.0, 0.269866, 0.269866, 3.344931, 2.1, 0.0
    .float  0.0, 3.997953, 2.133333, -0.041534, -0.041534, 10.72053
    .float  8.333333, 0.0, 0.0, 10.887434

entry   raxel_victory_1_y_n
    .4byte  4

entry   raxel_victory_1_z
    .float  0.0, 2.634264, 2.634264, -43.59233, 2.1, 0.0
    .float  0.0, -38.24572, 2.133333, 5.916262, 5.916262, -35.198257
    .float  8.333333, 0.0, 0.0, -24.472414

entry   raxel_victory_1_z_n
    .4byte  4

entry   raxel_victory_1_at_x
    .float  0.0, 0.0, 0.0, 2.368346, 2.1, 0.0
    .float  0.0, 2.368346, 2.133333, 0.032034, 0.032034, 1.671318
    .float  8.333333, 0.0, 0.0, 1.740417

entry   raxel_victory_1_at_x_n
    .4byte  4

entry   raxel_victory_1_at_y
    .float  0.0, 0.0, 0.0, 6.391287, 2.1, 0.0
    .float  0.0, 6.391287, 2.133333, 1.818622, 1.818622, 6.518413
    .float  8.333333, 0.0, 0.0, 9.970946

entry   raxel_victory_1_at_y_n
    .4byte  4

entry   raxel_victory_1_at_z
    .float  0.0, 0.0, 0.0, -18.650352, 2.1, 0.0
    .float  0.0, -18.650352, 2.133333, 0.035444, 0.035444, -17.979883
    .float  8.333333, 0.0, 0.0, -17.921032

entry   raxel_victory_1_at_z_n
    .4byte  4

entry   raxel_victory_1_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 2.1, 1.622137
    .float  1.622137, 41.53944, 2.133333, 0.0, 0.0, 45.0
    .float  8.333333, 0.0, 0.0, 41.53944

entry   raxel_victory_1_view_ang_n
    .4byte  4

entry   raxel_victory_1_zang
    .float  0.0, 0.0, 0.0, 0.0, 2.1, 0.0
    .float  0.0, 0.0, 2.133333, 0.0, 0.0, 0.0
    .float  8.333333, 0.0, 0.0, 0.0

entry   raxel_victory_1_zang_n
    .4byte  4

entry   scene_4_x
    .float  0.0, 0.0, 0.0, -1535.5421, 6.8, 0.0
    .float  0.0, -1535.5421, 6.833333, -61.83958, -61.83958, -1705.7955
    .float  10.166667, -61.193016, -61.193016, -1922.9937, 13.633333, -48.40694
    .float  -48.40694, -2105.4417, 13.666667, 0.0, 0.0, -7001.9033
    .float  20.433332, 0.0, 0.0, -7086.584

entry   scene_4_x_n
    .4byte  7

entry   scene_4_y
    .float  0.0, 0.0, 0.0, -32.16597, 6.8, 0.0
    .float  0.0, -32.16597, 6.833333, 26.163723, 26.163723, 96.30237
    .float  10.166667, 32.43371, 32.43371, 180.99045, 13.633333, 245.47623
    .float  245.47623, 933.31696, 13.666667, 0.0, 0.0, 16.33746
    .float  20.433332, 0.0, 0.0, 24.735466

entry   scene_4_y_n
    .4byte  7

entry   scene_4_z
    .float  0.0, -221.65459, -221.65459, 13663.861, 6.8, -223.95453
    .float  -223.95453, 12163.861, 6.833333, -592.4588, -592.4588, 13311.142
    .float  10.166667, -526.2188, -526.2188, 11481.359, 13.633333, -486.38724
    .float  -486.38724, 9873.7295, 13.666667, 0.0, 0.0, -6682.353
    .float  20.433332, 0.0, 0.0, -6617.9

entry   scene_4_z_n
    .4byte  7

entry   scene_4_at_x
    .float  0.0, 0.0, 0.0, -1606.172, 6.8, 0.0
    .float  0.0, -1606.172, 6.833333, -9.706659, -9.706659, -1523.2026
    .float  10.166667, -1.950851, -1.950851, -1551.2223, 13.633333, 0.0
    .float  0.0, -1552.7507, 13.666667, 0.0, 0.0, -6963.3545
    .float  20.433332, 0.0, 0.0, -6963.3545

entry   scene_4_at_x_n
    .4byte  7

entry   scene_4_at_y
    .float  0.0, 0.0, 0.0, 158.32278, 6.8, 0.0
    .float  0.0, 158.32278, 6.833333, -3.144336, -3.144336, 201.65335
    .float  10.166667, -0.97229, -0.97229, 196.39725, 13.633333, 164.83047
    .float  164.83047, 695.8371, 13.666667, 0.0, 0.0, 60.82316
    .float  20.433332, 0.0, 0.0, 60.82316

entry   scene_4_at_y_n
    .4byte  7

entry   scene_4_at_z
    .float  0.0, -220.12413, -220.12413, 12488.088, 6.8, -213.91833
    .float  -213.91833, 10988.088, 6.833333, -581.1509, -581.1509, 13522.892
    .float  10.166667, -616.6368, -616.6368, 11568.095, 13.633333, -642.5708
    .float  -642.5708, 9378.323, 13.666667, 0.0, 0.0, -6549.101
    .float  20.433332, 0.0, 0.0, -6549.101

entry   scene_4_at_z_n
    .4byte  7

entry   scene_4_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 6.8, 0.0
    .float  0.0, 45.0, 6.833333, 0.0, 0.0, 45.0
    .float  10.166667, 0.0, 0.0, 45.0, 13.633333, 0.0
    .float  0.0, 45.0, 13.666667, 0.0, 0.0, 45.0
    .float  20.433332, 0.0, 0.0, 45.0

entry   scene_4_view_ang_n
    .4byte  7

entry   scene_4_zang
    .float  0.0, 0.0, 0.0, 0.0, 6.8, 0.0
    .float  0.0, 0.0, 6.833333, 0.0, 0.0, 0.0
    .float  10.166667, 0.0, 0.0, 0.0, 13.633333, 0.0
    .float  0.0, 0.0, 13.666667, 0.0, 0.0, 0.0
    .float  20.433332, 0.0, 0.0, 0.0

entry   scene_4_zang_n
    .4byte  7

entry   scene_14_x
    .float  0.0, 0.0, 0.0, 22.97189, 2.0, 0.0
    .float  0.0, 39.499508, 2.033333, 0.0, 0.0, 34.571808
    .float  3.4, -69.81057, -69.81057, -16.14159

entry   scene_14_x_n
    .4byte  4

entry   scene_14_y
    .float  0.0, 0.0, 0.0, 0.581534, 2.0, 0.0
    .float  0.0, -10.647734, 2.033333, 0.0, 0.0, -5.32051
    .float  3.4, 161.59512, 161.59512, 97.9361

entry   scene_14_y_n
    .4byte  4

entry   scene_14_z
    .float  0.0, 0.0, 0.0, -9.15169, 2.0, 0.0
    .float  0.0, -8.108771, 2.033333, 0.0, 0.0, 18.482925
    .float  3.4, -323.34747, -323.34747, -236.5858

entry   scene_14_z_n
    .4byte  4

entry   scene_14_at_x
    .float  0.0, 0.0, 0.0, 28.88156, 2.0, 0.0
    .float  0.0, 29.961332, 2.033333, 0.0, 0.0, -16.869213
    .float  3.4, 0.0, 0.0, -16.869213

entry   scene_14_at_x_n
    .4byte  4

entry   scene_14_at_y
    .float  0.0, 0.0, 0.0, -4.273731, 2.0, 0.0
    .float  0.0, -2.087484, 2.033333, 0.0, 0.0, 100.319115
    .float  3.4, 0.0, 0.0, 100.319115

entry   scene_14_at_y_n
    .4byte  4

entry   scene_14_at_z
    .float  0.0, 0.0, 0.0, 2.521453, 2.0, 0.0
    .float  0.0, 2.101985, 2.033333, 0.0, 0.0, -248.65044
    .float  3.4, 0.0, 0.0, -248.65044

entry   scene_14_at_z_n
    .4byte  4

entry   scene_14_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 2.0, 0.0
    .float  0.0, 45.0, 2.033333, 0.0, 0.0, 45.0
    .float  3.4, 0.0, 0.0, 45.0

entry   scene_14_view_ang_n
    .4byte  4

entry   scene_14_zang
    .float  0.0, 0.0, 0.0, 0.0, 2.0, 0.0
    .float  0.0, 0.0, 2.033333, 0.0, 0.0, 0.0
    .float  3.4, 0.0, 0.0, 0.0

entry   scene_14_zang_n
    .2byte  0, 4; .float  0.033333, 0.0, 0.0, -70.0, 15.0, 4.671857, 4.671857, -70.0
        .4byte  0x41F00000; .float  4.666667, 4.666667, 70.0, 45.0, -4.666667, -4.666667, 70.0, 60.0
        .float  -4.333333, -4.333333, -70.0, 75.0, 4.333333, 4.333333, -70.0, 90.0, 4.0, 4.0, 70.0
        .float  105.0, -4.0, -4.0, 70.0, 120.0, -4.0, -4.0, -70.0, 135.0, 4.0, 4.0, -70.0, 150.0, 4.0
        .float  4.0, 70.0, 165.0, -4.0, -4.0, 70.0, 180.0, -4.0, -4.0, -70.0, 195.0, 4.0, 4.0, -70.0
        .float  210.0, 4.0, 4.0, 70.0, 225.0, -4.333333, -4.333333, 70.0, 240.0, 0.0, 0.0, -70.0
    .2byte  0, 17; .float  0.033333, 0.0, 0.0, 5.5, 240.0, 0.0, 0.0, 5.5; .4byte  2
        .float  0.033333, 0.0, 0.0, -70.0, 15.0, 4.004449, 4.004449, 70.0, 30.0, -4.0, -4.0, 70.0, 45.0
        .float  -4.0, -4.0, -70.0, 60.0, 4.0, 4.0, -70.0, 75.0, 4.0, 4.0, 70.0, 90.0, -4.0, -4.0, 70.0
        .float  105.0, -4.0, -4.0, -70.0, 120.0, 4.0, 4.0, -70.0, 135.0, 4.0, 4.0, 70.0, 150.0, -4.0
        .float  -4.0, 70.0, 165.0, -4.0, -4.0, -70.0, 180.0, 4.0, 4.0, -70.0, 195.0, 4.0, 4.0, 70.0
        .float  210.0, -4.0, -4.0
    .2byte  17036, 0; .float  225.0, -4.0, -4.0, -70.0, 240.0, 0.0, 0.0, -70.0; .4byte  17
        .float  0.033333, 0.0, 0.0, 0.0, 15.0, 0.0, 0.0, 0.0, 30.0, 0.0, 0.0, 0.0, 45.0, 0.0, 0.0, 0.0
        .float  60.0, 0.0, 0.0, 0.0, 75.0, 0.0, 0.0, 0.0, 90.0, 0.0, 0.0, 0.0, 105.0, 0.0, 0.0, 0.0
        .float  120.0, 0.0, 0.0, 0.0, 135.0, 0.0, 0.0, 0.0, 150.0, 0.0, 0.0, 0.0, 165.0, 0.0, 0.0, 0.0
        .float  180.0, 0.0, 0.0, 0.0, 195.0, 0.0, 0.0, 0.0, 210.0, 0.0, 0.0
    .2byte  0, 0; .float  225.0, 0.0, 0.0, 0.0, 240.0, 0.0, 0.0, 0.0; .4byte  17; .float  0.033333
        .float  0.0, 0.0, 0.0, 15.0, 0.0, 0.0, 0.0, 30.0, 0.0, 0.0, 0.0, 45.0, 0.0, 0.0, 0.0, 60.0, 0.0
        .float  0.0, 0.0, 75.0, 0.0, 0.0, 0.0, 90.0, 0.0, 0.0, 0.0, 105.0, 0.0, 0.0, 0.0, 120.0, 0.0
        .float  0.0, 0.0, 135.0, 0.0, 0.0, 0.0, 150.0, 0.0, 0.0, 0.0, 165.0, 0.0, 0.0, 0.0, 180.0, 0.0
        .float  0.0, 0.0, 195.0, 0.0, 0.0, 0.0, 210.0, 0.0, 0.0
    .2byte  0, 0; .float  225.0, 0.0, 0.0, 0.0, 240.0, 0.0, 0.0, 0.0; .4byte  17; .float  0.033333
        .float  0.0, 0.0, 0.0, 15.0, 0.0, 0.0, 0.0, 30.0, 0.0, 0.0, 0.0, 45.0, 0.0, 0.0, 0.0, 60.0, 0.0
        .float  0.0, 0.0, 75.0, 0.0, 0.0, 0.0, 90.0, 0.0, 0.0, 0.0, 105.0, 0.0, 0.0, 0.0, 120.0, 0.0
        .float  0.0, 0.0, 135.0, 0.0, 0.0, 0.0, 150.0, 0.0, 0.0, 0.0, 165.0, 0.0, 0.0, 0.0, 180.0, 0.0
        .float  0.0, 0.0, 195.0, 0.0, 0.0, 0.0, 210.0, 0.0, 0.0
    .2byte  0, 0; .float  225.0, 0.0, 0.0, 0.0, 240.0, 0.0, 0.0, 0.0; .4byte  17; .float  0.033333
        .float  0.0, 0.0, 41.539, 15.0, 0.0, 0.0, 41.539, 30.0, 0.0, 0.0, 41.539, 45.0, 0.0, 0.0, 41.539
        .float  60.0, 0.0, 0.0, 41.539, 75.0, 0.0, 0.0, 41.539, 90.0, 0.0, 0.0, 41.539, 105.0, 0.0, 0.0
        .float  41.539, 120.0, 0.0, 0.0, 41.539, 135.0, 0.0, 0.0, 41.539, 150.0, 0.0, 0.0, 41.539, 165.0
        .float  0.0, 0.0, 41.539, 180.0, 0.0, 0.0, 41.539, 195.0, 0.0, 0.0, 41.539, 210.0, 0.0, 0.0
    .2byte  16934, 10224; .float  225.0, 0.0, 0.0, 41.539, 240.0, 0.0, 0.0, 41.539; .4byte  17
        .float  0.033333, 0.0, 0.0, 0.0, 15.0, 0.0, 0.0, 0.0, 30.0, 0.0, 0.0, 0.0, 45.0, 0.0, 0.0, 0.0
        .float  60.0, 0.0, 0.0, 0.0, 75.0, 0.0, 0.0, 0.0, 90.0, 0.0, 0.0, 0.0, 105.0, 0.0, 0.0, 0.0
        .float  120.0, 0.0, 0.0, 0.0, 135.0, 0.0, 0.0, 0.0, 150.0, 0.0, 0.0, 0.0, 165.0, 0.0, 0.0, 0.0
        .float  180.0, 0.0, 0.0, 0.0, 195.0, 0.0, 0.0, 0.0, 210.0, 0.0, 0.0
    .float  0.0, 225.0, 0.0, 0.0, 0.0, 240.0
    .4byte  0, 0, 0, 17

entry   scene_1_x
    .float  0.0, 0.0, 0.0, -72.78061, 1.266667, 0.0
    .float  0.0, -72.78061, 1.3, 57.432438, 57.432438, -145.39325
    .float  2.566667, 60.627308, 60.627308, -68.29123, 2.6, 2.915469
    .float  2.915469, 11.296242, 6.8, 0.0, 0.0, 18.298443

entry   scene_1_x_n
    .4byte  6

entry   scene_1_y
    .float  0.0, -2.197594, -2.197594, 216.70856, 1.266667, 0.0
    .float  0.0, 214.95161, 1.3, -20.553873, -20.553873, 272.52045
    .float  2.566667, -24.602907, -24.602907, 239.34819, 2.6, 3.638811
    .float  3.638811, 206.0875, 6.8, 0.0, 0.0, 215.86647

entry   scene_1_y_n
    .4byte  6

entry   scene_1_z
    .float  0.0, 0.0, 0.0, 341.6457, 1.266667, 0.0
    .float  0.0, 341.6457, 1.3, 13.355305, 13.355305, 306.36807
    .float  2.566667, 13.507263, 13.507263, 324.36783, 2.6, 0.714123
    .float  0.714123, 318.64868, 6.8, 0.0, 0.0, 320.46942

entry   scene_1_z_n
    .4byte  6

entry   scene_1_at_x
    .float  0.0, 0.0, 0.0, -92.524155, 1.266667, 0.0
    .float  0.0, -92.524155, 1.3, 38.936954, 38.936954, -89.4649
    .float  2.566667, 36.758183, 36.758183, -39.338055, 2.6, 2.173438
    .float  2.173438, -13.682034, 6.8, 0.0, 0.0, -8.12072

entry   scene_1_at_x_n
    .4byte  6

entry   scene_1_at_y
    .float  0.0, 0.0, 0.0, 220.94972, 1.266667, 0.0
    .float  0.0, 220.94972, 1.3, -1.526047, -1.526047, 225.05542
    .float  2.566667, -1.45548, -1.45548, 222.93378, 2.6, 2.130295
    .float  2.130295, 222.98587, 6.8, 0.0, 0.0, 230.5847

entry   scene_1_at_y_n
    .4byte  6

entry   scene_1_at_z
    .float  0.0, 0.0, 0.0, 341.1494, 1.266667, 0.0
    .float  0.0, 341.1494, 1.3, -2.802635, -2.802635, 339.6447
    .float  2.566667, -2.873685, -2.873685, 335.82233, 2.6, 0.524284
    .float  0.524284, 336.28796, 6.8, 0.0, 0.0, 337.9627

entry   scene_1_at_z_n
    .4byte  6

entry   scene_1_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 1.266667, 0.0
    .float  0.0, 45.0, 1.3, 0.0, 0.0, 45.0
    .float  2.566667, 0.0, 0.0, 45.0, 2.6, 0.0
    .float  0.0, 45.0, 6.8, 0.0, 0.0, 45.0

entry   scene_1_view_ang_n
    .4byte  6

entry   scene_1_zang
    .float  0.0, 0.0, 0.0, 0.0, 1.266667, 0.0
    .float  0.0, 0.0, 1.3, 0.0, 0.0, 0.0
    .float  2.566667, 0.0, 0.0, 0.0, 2.6, 0.0
    .float  0.0, 0.0, 6.8, 0.0, 0.0, 0.0

entry   scene_1_zang_n
    .4byte  6

entry   scene_5_x
    .float  0.0, -23.738895, -23.738895, 7952.5156, 1.7, -27.097536
    .float  -27.097536, 7910.1943, 3.4, -29.98689, -29.98689, 7855.947
    .float  3.433333, 0.0, 0.0, 7900.952, 5.766667, 0.0
    .float  0.0, 7862.081, 5.8, -4.777956, -4.777956, 7845.809
    .float  6.8, -4.211947, -4.211947, 7840.532

entry   scene_5_x_n
    .4byte  7

entry   scene_5_y
    .float  0.0, 0.0, 0.0, 2.421521, 1.7, 3.384846
    .float  3.384846, 7.76007, 3.4, 0.0, 0.0, 11.385603
    .float  3.433333, 0.0, 0.0, 32.476696, 5.766667, 0.0
    .float  0.0, 0.647517, 5.8, -2.165977, -2.165977, 15.931327
    .float  6.8, 0.0, 0.0, 13.849796

entry   scene_5_y_n
    .4byte  7

entry   scene_5_z
    .float  0.0, 36.903713, 36.903713, -5785.1636, 1.7, 35.376343
    .float  35.376343, -5720.215, 3.4, 33.81323, 33.81323, -5663.835
    .float  3.433333, 0.0, 0.0, -5712.432, 5.766667, 0.0
    .float  0.0, -5715.7617, 5.8, -4.362666, -4.362666, -5681.851
    .float  6.8, -4.822423, -4.822423, -5686.6367

entry   scene_5_z_n
    .4byte  7

entry   scene_5_at_x
    .float  0.0, -17.221209, -17.221209, 7922.5425, 1.7, -18.414753
    .float  -18.414753, 7891.5996, 3.4, -18.950174, -18.950174, 7857.8774
    .float  3.433333, 0.0, 0.0, 7859.827, 5.766667, 0.0
    .float  0.0, 7848.047, 5.8, -0.234504, -0.234504, 7851.0903
    .float  6.8, -0.261004, -0.261004, 7850.807

entry   scene_5_at_x_n
    .4byte  7

entry   scene_5_at_y
    .float  0.0, 0.0, 0.0, 9.94222, 1.7, 0.02109
    .float  0.02109, 12.447243, 3.4, 0.0, 0.0, 10.013927
    .float  3.433333, 0.0, 0.0, 20.833847, 5.766667, 0.0
    .float  0.0, 8.818839, 5.8, -0.207624, -0.207624, 14.163193
    .float  6.8, -0.200877, -0.200877, 13.923346

entry   scene_5_at_y_n
    .4byte  7

entry   scene_5_at_z
    .float  0.0, 29.811186, 29.811186, -5775.9185, 1.296147, 18.382439
    .float  18.382439, -5744.4155, 1.7, 24.718979, 24.718979, -5735.9023
    .float  3.4, 25.141582, 25.141582, -5691.3623, 3.433333, 0.0
    .float  0.0, -5684.349, 5.766667, 0.0, 0.0, -5696.9775
    .float  5.8, -0.832321, -0.832321, -5694.3394, 6.8, -1.04763
    .float  -1.04763, -5695.845

entry   scene_5_at_z_n
    .4byte  8

entry   scene_5_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 1.7, 0.0
    .float  0.0, 45.0, 3.4, 0.0, 0.0, 45.0
    .float  3.433333, 0.0, 0.0, 45.0, 5.766667, 0.0
    .float  0.0, 45.0, 5.8, 0.0, 0.0, 45.0
    .float  6.8, 0.0, 0.0, 45.0

entry   scene_5_view_ang_n
    .4byte  7

entry   scene_5_zang
    .float  0.0, 0.0, 0.0, 0.0, 1.7, 0.0
    .float  0.0, 0.0, 3.4, 0.0, 0.0, 0.0
    .float  3.433333, 0.0, 0.0, 0.0, 5.766667, 0.0
    .float  0.0, 0.0, 5.8, 0.0, 0.0, 0.0
    .float  6.8, 0.0, 0.0, 0.0

entry   scene_5_zang_n
    .4byte  7

entry   scene_6_x
    .float  0.0, -18.886576, -18.886576, -1347.261, 3.4, -12.159719
    .float  -12.159719, -1410.9089, 6.8, 147.45595, 147.45595, -1234.9222
    .float  6.833333, -96.67861, -96.67861, 218.5182, 13.633333, -91.34772
    .float  -91.34772, -444.35974, 13.666667, 0.0, 0.0, -278.1146
    .float  20.433332, 0.0, 0.0, -365.35748

entry   scene_6_x_n
    .4byte  7

entry   scene_6_y
    .float  0.0, 0.0, 0.0, 1994.2307, 3.4, -2.257367
    .float  -2.257367, 2002.6107, 6.8, -14.006124, -14.006124, 1978.8806
    .float  6.833333, 0.0, 0.0, 3542.6191, 13.633333, 0.0
    .float  0.0, 3483.5686, 13.666667, 0.0, 0.0, 3409.3677
    .float  20.433332, 0.0, 0.0, 3370.2312

entry   scene_6_y_n
    .4byte  7

entry   scene_6_z
    .float  0.0, 0.0, 0.0, -4490.2153, 3.4, 26.1671
    .float  26.1671, -4461.9224, 6.8, 98.03715, 98.03715, -4212.9277
    .float  6.833333, -5.126711, -5.126711, 756.75964, 13.633333, -4.40347
    .float  -4.40347, 722.3881, 13.666667, 0.0, 0.0, 732.8331
    .float  20.433332, 0.0, 0.0, 467.9642

entry   scene_6_z_n
    .4byte  7

entry   scene_6_at_x
    .float  0.0, 0.0, 0.0, -1269.9985, 3.4, 0.0
    .float  0.0, -1269.9985, 6.8, 100.35561, 100.35561, -974.6057
    .float  6.833333, -63.61448, -63.61448, 147.34457, 13.633333, -64.770096
    .float  -64.770096, -366.70538, 13.666667, 0.0, 0.0, -366.70538
    .float  20.433332, 0.0, 0.0, -366.70538

entry   scene_6_at_x_n
    .4byte  7

entry   scene_6_at_y
    .float  0.0, 0.0, 0.0, 1966.8192, 3.4, 0.0
    .float  0.0, 1966.8192, 6.8, 42.925602, 42.925602, 2068.9534
    .float  6.841742, -1.96867, -1.96867, 3364.5376, 13.641742, 4.059579
    .float  4.059579, 3369.627, 13.666667, 0.0, 0.0, 3369.627
    .float  20.433332, 0.0, 0.0, 3369.627

entry   scene_6_at_y_n
    .4byte  7

entry   scene_6_at_z
    .float  0.0, 0.0, 0.0, -4221.307, 3.4, 0.0
    .float  0.0, -4221.307, 6.8, 6.309343, 6.309343, -4194.4106
    .float  6.833333, -9.074282, -9.074282, 516.66724, 13.633333, -8.355964
    .float  -8.355964, 463.87213, 13.666667, 0.0, 0.0, 463.87213
    .float  20.433332, 0.0, 0.0, 463.87213

entry   scene_6_at_z_n
    .4byte  7

entry   scene_6_view_ang
    .float  0.0, 0.0, 0.0, 42.857147, 3.4, 0.0
    .float  0.0, 42.857147, 6.8, 0.0, 0.0, 42.857147
    .float  6.833333, 0.0, 0.0, 42.857147, 13.633333, 0.0
    .float  0.0, 42.857147, 13.666667, 0.0, 0.0, 42.857147
    .float  20.433332, 0.0, 0.0, 42.857147

entry   scene_6_view_ang_n
    .4byte  7

entry   scene_6_zang
    .float  0.0, 0.0, 0.0, 0.0, 3.4, 0.0
    .float  0.0, 0.0, 6.8, 0.0, 0.0, 0.0
    .float  6.833333, 0.0, 0.0, 0.0, 13.633333, 0.0
    .float  0.0, 0.0, 13.666667, 0.0, 0.0, 0.0
    .float  20.433332, 0.0, 0.0, 0.0

entry   scene_6_zang_n
    .4byte  7

entry   scene_2_x
    .float  0.0, 0.0, 0.0, 469.65823, 2.566667, -19.42926
    .float  -19.42926, 472.3836, 2.6, 3.365932, 3.365932, 419.14215
    .float  4.7, 3.835399, 3.835399, 427.98077, 4.733333, 0.383239
    .float  0.383239, 422.27432, 6.8, 0.20993, 0.20993, 423.01688

entry   scene_2_x_n
    .4byte  6

entry   scene_2_y
    .float  0.0, 0.0, 0.0, 427.76294, 2.566667, 6.51271
    .float  6.51271, 387.16806, 2.6, -6.747678, -6.747678, 444.69598
    .float  4.7, -6.146641, -6.146641, 429.94812, 4.733333, 0.677707
    .float  0.677707, 401.18808, 6.8, 0.805522, 0.805522, 402.34622

entry   scene_2_y_n
    .4byte  6

entry   scene_2_z
    .float  0.0, 0.0, 0.0, -68.11781, 2.566667, 18.89087
    .float  18.89087, -116.55233, 2.6, -7.464372, -7.464372, -19.001558
    .float  4.7, -7.993318, -7.993318, -36.048046, 4.733333, 1.896086
    .float  1.896086, -91.769485, 6.8, 2.141502, 2.141502, -88.880325

entry   scene_2_z_n
    .4byte  6

entry   scene_2_at_x
    .float  0.0, 0.0, 0.0, 440.74902, 2.566667, -3.39974
    .float  -3.39974, 433.95526, 2.6, -0.071126, -0.071126, 431.9097
    .float  4.7, -0.011786, -0.011786, 431.77396, 4.733333, 0.0
    .float  0.0, 430.40356, 6.8, 0.0, 0.0, 430.40356

entry   scene_2_at_x_n
    .4byte  6

entry   scene_2_at_y
    .float  0.0, 0.0, 0.0, 415.85953, 2.566667, 1.48449
    .float  1.48449, 419.52307, 2.6, 1.254578, 1.254578, 419.7192
    .float  4.7, 1.251893, 1.251893, 422.52768, 4.733333, 0.0
    .float  0.0, 413.86603, 6.8, 0.0, 0.0, 413.86603

entry   scene_2_at_y_n
    .4byte  6

entry   scene_2_at_z
    .float  0.0, 0.0, 0.0, -45.717957, 2.566667, 0.84311
    .float  0.84311, -41.19781, 2.6, -0.108131, -0.108131, -43.525875
    .float  4.7, -0.003282, -0.003282, -43.33407, 4.733333, 0.0
    .float  0.0, -60.142963, 6.8, 0.0, 0.0, -60.142963

entry   scene_2_at_z_n
    .4byte  6

entry   scene_2_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 2.566667, 0.0
    .float  0.0, 45.0, 2.6, 0.0, 0.0, 45.0
    .float  4.7, 0.0, 0.0, 45.0, 4.733333, 0.0
    .float  0.0, 45.0, 6.8, 0.0, 0.0, 45.0

entry   scene_2_view_ang_n
    .4byte  6

entry   scene_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 2.566667, 0.0
    .float  0.0, 0.0, 2.6, 0.0, 0.0, 0.0
    .float  4.7, 0.0, 0.0, 0.0, 4.733333, 0.0
    .float  0.0, 0.0, 6.8, 0.0, 0.0, 0.0

entry   scene_2_zang_n
    .4byte  6

entry   scene_8_x
    .float  0.0, 0.0, 0.0, -6.051834, 0.166667, 0.0
    .float  0.0, -6.051834, 0.2, 0.0, 0.0, 1.547517
    .float  0.366667, 0.0, 0.0, 1.547517, 0.4, 0.0
    .float  0.0, -2.789886, 0.566667, 0.0, 0.0, -2.789886
    .float  0.6, 0.0, 0.0, 3.46645, 0.766667, 0.0
    .float  0.0, 3.46645, 0.8, 0.0, 0.0, -3.834873
    .float  1.666667, 0.0, 0.0, -3.834873, 1.7, 0.0
    .float  0.0, 4.488585, 1.866667, 0.0, 0.0, 4.488585
    .float  1.9, 0.0, 0.0, -5.248055, 2.066667, 0.0
    .float  0.0, -5.248055, 2.1, 0.0, 0.0, -0.982472
    .float  2.533333, 0.0, 0.0, -0.982472, 2.566667, 0.0
    .float  0.0, -8.279875, 3.4, 0.0, 0.0, -8.279875

entry   scene_8_x_n
    .4byte  18

entry   scene_8_y
    .float  0.0, 0.0, 0.0, 10.391739, 0.166667, 0.0
    .float  0.0, 10.391739, 0.2, 0.0, 0.0, 0.161491
    .float  0.366667, 0.0, 0.0, 0.161491, 0.4, 0.0
    .float  0.0, 5.571197, 0.566667, 0.0, 0.0, 5.571197
    .float  0.6, 0.0, 0.0, 10.120553, 0.766667, 0.0
    .float  0.0, 10.120553, 0.8, 0.0, 0.0, 6.649986
    .float  1.666667, 0.0, 0.0, 6.649986, 1.7, 0.0
    .float  0.0, 8.647802, 1.866667, 0.0, 0.0, 8.647802
    .float  1.9, 0.0, 0.0, 2.966371, 2.066667, 0.0
    .float  0.0, 2.966371, 2.1, 0.0, 0.0, 9.362315
    .float  2.533333, 0.0, 0.0, 9.362315, 2.566667, 0.0
    .float  0.0, 14.898953, 3.4, 0.0, 0.0, 14.898953

entry   scene_8_y_n
    .4byte  18

entry   scene_8_z
    .float  0.0, 0.0, 0.0, 2.19183, 0.166667, 0.0
    .float  0.0, 2.19183, 0.2, 0.0, 0.0, 5.396167
    .float  0.366667, 0.0, 0.0, 5.396167, 0.4, 0.0
    .float  0.0, -6.084995, 0.566667, 0.0, 0.0, -6.084995
    .float  0.6, 0.0, 0.0, -3.769478, 0.766667, 0.0
    .float  0.0, -3.769478, 0.8, 0.0, 0.0, -8.588965
    .float  1.666667, 0.0, 0.0, -8.588965, 1.7, 0.0
    .float  0.0, -1.617037, 1.866667, 0.0, 0.0, -1.617037
    .float  1.9, 0.0, 0.0, 3.104734, 2.066667, 0.0
    .float  0.0, 3.104734, 2.1, 0.0, 0.0, -6.290053
    .float  2.533333, 0.0, 0.0, -6.290053, 2.566667, 0.0
    .float  0.0, -2.62289, 3.4, 0.0, 0.0, -2.62289

entry   scene_8_z_n
    .4byte  18

entry   scene_8_at_x
    .float  0.0, 0.0, 0.0, -2.115232, 0.166667, 0.0
    .float  0.0, -2.115232, 0.2, 0.0, 0.0, -0.882532
    .float  0.366667, 0.0, 0.0, -0.882532, 0.4, 0.0
    .float  0.0, -0.924319, 0.566667, 0.0, 0.0, -0.924319
    .float  0.6, 0.0, 0.0, 0.988558, 0.766667, 0.0
    .float  0.0, 0.988558, 0.8, 0.0, 0.0, -0.635886
    .float  1.666667, 0.0, 0.0, -0.635886, 1.7, 0.0
    .float  0.0, 1.287935, 1.866667, 0.0, 0.0, 1.287935
    .float  1.9, 0.0, 0.0, -1.550462, 2.066667, 0.0
    .float  0.0, -1.550462, 2.1, 0.0, 0.0, -0.214283
    .float  2.533333, 0.0, 0.0, -0.214283, 2.566667, 0.0
    .float  0.0, -0.453568, 3.4, 0.0, 0.0, -0.453568

entry   scene_8_at_x_n
    .4byte  18

entry   scene_8_at_y
    .float  0.0, 0.0, 0.0, 11.07556, 0.166667, 0.0
    .float  0.0, 11.07556, 0.2, 0.0, 0.0, 4.153148
    .float  0.366667, 0.0, 0.0, 4.153148, 0.4, 0.0
    .float  0.0, 5.811361, 0.566667, 0.0, 0.0, 5.811361
    .float  0.6, 0.0, 0.0, 10.577353, 0.766667, 0.0
    .float  0.0, 10.577353, 0.8, 0.0, 0.0, 10.087229
    .float  1.666667, 0.0, 0.0, 10.087229, 1.7, 0.0
    .float  0.0, 10.714365, 1.866667, 0.0, 0.0, 10.714365
    .float  1.9, 0.0, 0.0, 6.133793, 2.066667, 0.0
    .float  0.0, 6.133793, 2.1, 0.0, 0.0, 8.395758
    .float  2.533333, 0.0, 0.0, 8.395758, 2.566667, 0.0
    .float  0.0, 11.006826, 3.4, 0.0, 0.0, 11.006826

entry   scene_8_at_y_n
    .4byte  18

entry   scene_8_at_z
    .float  0.0, 0.0, 0.0, 0.301941, 0.166667, 0.0
    .float  0.0, 0.301941, 0.2, 0.0, 0.0, 2.178341
    .float  0.366667, 0.0, 0.0, 2.178341, 0.4, 0.0
    .float  0.0, -2.573924, 0.566667, 0.0, 0.0, -2.573924
    .float  0.6, 0.0, 0.0, -2.605357, 0.766667, 0.0
    .float  0.0, -2.605357, 0.8, 0.0, 0.0, -1.708331
    .float  1.666667, 0.0, 0.0, -1.708331, 1.7, 0.0
    .float  0.0, -0.047291, 1.866667, 0.0, 0.0, -0.047291
    .float  1.9, 0.0, 0.0, 1.191143, 2.066667, 0.0
    .float  0.0, 1.191143, 2.1, 0.0, 0.0, -4.412502
    .float  2.533333, 0.0, 0.0, -4.412502, 2.566667, 0.0
    .float  0.0, -1.1532, 3.4, 0.0, 0.0, -1.1532

entry   scene_8_at_z_n
    .4byte  18

entry   scene_8_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 0.166667, 0.0
    .float  0.0, 45.0, 0.2, 0.0, 0.0, 60.0
    .float  0.366667, 0.0, 0.0, 60.0, 0.4, 0.0
    .float  0.0, 60.0, 0.566667, 0.0, 0.0, 60.0
    .float  0.6, 0.0, 0.0, 60.0, 0.766667, 0.0
    .float  0.0, 60.0, 0.8, 0.0, 0.0, 45.0
    .float  1.666667, 0.0, 0.0, 45.0, 1.7, 0.0
    .float  0.0, 65.0, 1.866667, 0.0, 0.0, 65.0
    .float  1.9, 0.0, 0.0, 65.0, 2.066667, 0.0
    .float  0.0, 65.0, 2.1, 0.0, 0.0, 65.0
    .float  2.533333, 0.0, 0.0, 65.0, 2.566667, 0.0
    .float  0.0, 45.0, 3.4, 0.0, 0.0, 45.0

entry   scene_8_view_ang_n
    .4byte  18

entry   scene_8_zang
    .float  0.0, 0.0, 0.0, 0.0, 0.166667, 0.0
    .float  0.0, 0.0, 0.2, 0.0, 0.0, 0.0
    .float  0.366667, 0.0, 0.0, 0.0, 0.4, 0.0
    .float  0.0, 0.0, 0.566667, 0.0, 0.0, 0.0
    .float  0.6, 0.0, 0.0, 0.0, 0.766667, 0.0
    .float  0.0, 0.0, 0.8, 0.0, 0.0, 0.0
    .float  1.666667, 0.0, 0.0, 0.0, 1.7, 0.0
    .float  0.0, 0.0, 1.866667, 0.0, 0.0, 0.0
    .float  1.9, 0.0, 0.0, 0.0, 2.066667, 0.0
    .float  0.0, 0.0, 2.1, 0.0, 0.0, 0.0
    .float  2.533333, 0.0, 0.0, 0.0, 2.566667, 0.0
    .float  0.0, 0.0, 3.4, 0.0, 0.0, 0.0

entry   scene_8_zang_n
    .4byte  18

entry   scene_3_x
    .float  0.0, -0.105952, -0.105952, 1330.2543, 1.9, -0.114437
    .float  -0.114437, 1330.0664, 1.933333, 0.0, 0.0, 1349.0209
    .float  4.333333, 0.0, 0.0, 1349.0209, 4.366667, 0.0
    .float  0.0, 1342.8193, 6.8, 0.0, 0.0, 1342.8193

entry   scene_3_x_n
    .4byte  6

entry   scene_3_y
    .float  0.0, 1.31359, 1.31359, 9.376816, 1.9, 1.183284
    .float  1.183284, 11.925897, 1.933333, 0.0, 0.0, 4.375888
    .float  4.333333, 0.0, 0.0, 4.375888, 4.366667, 0.0
    .float  0.0, 5.631048, 6.8, 0.0, 0.0, 5.631048

entry   scene_3_y_n
    .4byte  6

entry   scene_3_z
    .float  0.0, 2.68033, 2.68033, -7818.404, 1.9, 2.651547
    .float  2.651547, -7812.8857, 1.933333, 0.0, 0.0, -7817.231
    .float  4.333333, 0.0, 0.0, -7817.231, 4.366667, 0.0
    .float  0.0, -7847.0146, 6.8, 0.0, 0.0, -7847.0146

entry   scene_3_z_n
    .4byte  6

entry   scene_3_at_x
    .float  0.0, 0.0, 0.0, 1329.7916, 1.9, 0.0
    .float  0.0, 1329.7916, 1.933333, 0.0, 0.0, 1330.5198
    .float  4.333333, 0.0, 0.0, 1330.5198, 4.366667, 0.0
    .float  0.0, 1336.9426, 6.8, 0.0, 0.0, 1336.9426

entry   scene_3_at_x_n
    .4byte  6

entry   scene_3_at_y
    .float  0.0, 0.0, 0.0, 15.659241, 1.9, 0.0
    .float  0.0, 15.659241, 1.933333, 0.0, 0.0, 23.905695
    .float  4.333333, 0.0, 0.0, 23.905695, 4.366667, 0.0
    .float  0.0, 20.83246, 6.8, 0.0, 0.0, 20.83246

entry   scene_3_at_y_n
    .4byte  6

entry   scene_3_at_z
    .float  0.0, 0.0, 0.0, -7804.806, 1.9, 0.0
    .float  0.0, -7804.806, 1.933333, 0.0, 0.0, -7813.109
    .float  4.333333, 0.0, 0.0, -7813.109, 4.366667, 0.0
    .float  0.0, -7829.3735, 6.8, 0.0, 0.0, -7829.3735

entry   scene_3_at_z_n
    .4byte  6

entry   scene_3_view_ang
    .float  0.0, 0.0, 0.0, 127.58939, 1.9, 0.0
    .float  0.0, 127.58939, 1.933333, 0.0, 0.0, 45.0
    .float  4.333333, 0.0, 0.0, 45.0, 4.366667, 0.0
    .float  0.0, 45.0, 6.8, 0.0, 0.0, 45.0

entry   scene_3_view_ang_n
    .4byte  6

entry   scene_3_zang
    .float  0.0, 0.0, 0.0, 10.091338, 1.9, 0.0
    .float  0.0, 10.091338, 1.933333, 0.0, 0.0, 0.0
    .float  4.333333, 0.0, 0.0, 0.0, 4.366667, 0.0
    .float  0.0, 0.0, 6.8, 0.0, 0.0, 0.0

entry   scene_3_zang_n
    .4byte  6

entry   scene_12_x
    .float  0.0, -25.220165, -25.220165, -1961.129, 1.8, 0.0
    .float  0.0, -1978.1447, 3.633333, 18.836668, 18.836668, -1965.3406
    .float  3.666667, 0.0, 0.0, -1900.5845, 11.333333, 0.0
    .float  0.0, -1900.6068, 11.366667, 0.027577, 0.027577, -1924.0442
    .float  13.633333, 0.042651, 0.042651, -1923.9636

entry   scene_12_x_n
    .4byte  7

entry   scene_12_y
    .float  0.0, -1.475968, -1.475968, 1936.726, 1.8, -1.015172
    .float  -1.015172, 1933.4795, 3.633333, -0.025137, -0.025137, 1932.4899
    .float  3.666667, 0.0, 0.0, 1933.0741, 11.333333, 0.0
    .float  0.0, 1931.5482, 11.366667, -2.337176, -2.337176, 1948.5962
    .float  13.633333, -2.104223, -2.104223, 1942.8304

entry   scene_12_y_n
    .4byte  7

entry   scene_12_z
    .float  0.0, 0.0, 0.0, -4846.592, 1.8, -16.287382
    .float  -16.287382, -4881.034, 3.633333, 0.142343, 0.142343, -4888.3384
    .float  3.666667, 0.0, 0.0, -4804.2817, 11.333333, 0.0
    .float  0.0, -4804.3223, 11.366667, 4.395883, 4.395883, -4850.2607
    .float  13.633333, 5.145086, 5.145086, -4838.4365

entry   scene_12_z_n
    .4byte  7

entry   scene_12_at_x
    .float  0.0, -0.206598, -0.206598, -1957.701, 1.8, 0.467714
    .float  0.467714, -1957.8966, 3.633333, 3.211502, 3.211502, -1954.3044
    .float  3.666667, 0.0, 0.0, -1915.32, 11.333333, 0.0
    .float  0.0, -1915.32, 11.366667, -0.416531, -0.416531, -1918.4434
    .float  13.633333, 0.0, 0.0, -1918.4773

entry   scene_12_at_x_n
    .4byte  7

entry   scene_12_at_y
    .float  0.0, 1.761881, 1.761881, 1933.177, 1.8, 1.451366
    .float  1.451366, 1936.1161, 3.633333, 1.349945, 1.349945, 1938.833
    .float  3.666667, 0.0, 0.0, 1933.2367, 11.333333, 0.0
    .float  0.0, 1933.2367, 11.366667, 0.0, 0.0, 1937.6127
    .float  13.633333, 0.0, 0.0, 1937.6605

entry   scene_12_at_y_n
    .4byte  7

entry   scene_12_at_z
    .float  0.0, -0.036174, -0.036174, -4875.913, 1.8, 0.621748
    .float  0.621748, -4875.7437, 3.633333, 2.725325, 2.725325, -4872.7236
    .float  3.666667, 0.0, 0.0, -4831.0244, 11.333333, 0.0
    .float  0.0, -4831.0244, 11.366667, 0.0, 0.0, -4828.7925
    .float  13.633333, 0.0, 0.0, -4828.7466

entry   scene_12_at_z_n
    .4byte  7

entry   scene_12_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 1.8, 0.0
    .float  0.0, 45.0, 3.633333, 0.0, 0.0, 45.0
    .float  3.666667, 0.0, 0.0, 45.0, 11.333333, 0.0
    .float  0.0, 45.0, 11.366667, 0.0, 0.0, 45.0
    .float  13.633333, 0.0, 0.0, 45.0

entry   scene_12_view_ang_n
    .4byte  7

entry   scene_12_zang
    .float  0.0, 0.0, 0.0, 0.0, 1.8, 0.0
    .float  0.0, 0.0, 3.633333, 0.0, 0.0, 0.0
    .float  3.666667, 0.0, 0.0, 0.0, 11.333333, 0.0
    .float  0.0, 0.0, 11.366667, 0.0, 0.0, 0.0
    .float  13.633333, 0.0, 0.0, 0.0

entry   scene_12_zang_n
    .4byte  7

entry   scene_11_x
    .float  0.0, -78.793655, -78.793655, -129.58528, 6.8, 0.0
    .float  0.0, -389.70996

entry   scene_11_x_n
    .4byte  2

entry   scene_11_y
    .float  0.0, 0.0, 0.0, 142.88673, 6.8, 0.0
    .float  0.0, 207.98932

entry   scene_11_y_n
    .4byte  2

entry   scene_11_z
    .float  0.0, -95.97543, -95.97543, 457.55588, 6.8, 0.0
    .float  0.0, 125.155426

entry   scene_11_z_n
    .4byte  2

entry   scene_11_at_x
    .float  0.0, -0.136777, -0.136777, -410.72855, 6.8, 0.0
    .float  0.0, -411.2224

entry   scene_11_at_x_n
    .4byte  2

entry   scene_11_at_y
    .float  0.0, -1.321314, -1.321314, 229.82591, 6.8, 0.0
    .float  0.0, 221.58826

entry   scene_11_at_y_n
    .4byte  2

entry   scene_11_at_z
    .float  0.0, 0.16542, 0.16542, 139.70062, 6.8, 0.0
    .float  0.0, 140.29967

entry   scene_11_at_z_n
    .4byte  2

entry   scene_11_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 6.8, 0.0
    .float  0.0, 45.0

entry   scene_11_view_ang_n
    .4byte  2

entry   scene_11_zang
    .float  0.0, 0.0, 0.0, 0.0, 6.8, 0.0
    .float  0.0, 0.0

entry   scene_11_zang_n
    .4byte  2

entry   scene_7_x
    .float  0.0, 3.486445, 3.486445, 78.856, 3.4, 5.106187
    .float  5.106187, 119.04536, 3.433333, 0.092945, 0.092945, 99.75256
    .float  6.8, 0.090345, 0.090345, 100.080414

entry   scene_7_x_n
    .4byte  4

entry   scene_7_y
    .float  0.0, 0.0, 0.0, 1755.3304, 3.4, 4.17025
    .float  4.17025, 1769.8357, 3.433333, 0.0, 0.0, 1769.6483
    .float  6.8, 0.0, 0.0, 1771.2097

entry   scene_7_y_n
    .4byte  4

entry   scene_7_z
    .float  0.0, 3.578401, 3.578401, 1057.0566, 3.4, -11.55237
    .float  -11.55237, 1051.7001, 3.433333, 2.491027, 2.491027, 1017.3935
    .float  6.8, 2.428478, 2.428478, 1025.9352

entry   scene_7_z_n
    .4byte  4

entry   scene_7_at_x
    .float  0.0, 0.836741, 0.836741, 98.82508, 3.4, 0.844014
    .float  0.844014, 101.71591, 3.433333, 0.038405, 0.038405, 99.71097
    .float  6.8, 0.038695, 0.038695, 99.87391

entry   scene_7_at_x_n
    .4byte  4

entry   scene_7_at_y
    .float  0.0, 0.465964, 0.465964, 1764.2377, 3.4, 0.470501
    .float  0.470501, 1765.8792, 3.433333, 0.683962, 0.683962, 1767.6962
    .float  6.8, 0.689174, 0.689174, 1770.0563

entry   scene_7_at_y_n
    .4byte  4

entry   scene_7_at_z
    .float  0.0, 0.527229, 0.527229, 1043.076, 3.4, 0.540864
    .float  0.540864, 1044.9628, 3.433333, -0.358025, -0.358025, 1043.4891
    .float  6.8, 0.0, 0.0, 1043.7455

entry   scene_7_at_z_n
    .4byte  4

entry   scene_7_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 3.4, 0.0
    .float  0.0, 45.0, 3.433333, 0.0, 0.0, 45.0
    .float  6.8, 0.0, 0.0, 45.0

entry   scene_7_view_ang_n
    .4byte  4

entry   scene_7_zang
    .float  0.0, 0.0, 0.0, 0.0, 3.4, 0.0
    .float  0.0, 0.0, 3.433333, 0.0, 0.0, 0.0
    .float  6.8, 0.0, 0.0, 0.0

entry   scene_7_zang_n
    .4byte  4

entry   scene_0_x
    .float  0.0, 0.0, 0.0, -2017.139, 1.266667, 0.0
    .float  0.0, -2017.139, 1.3, -7.049672, -7.049672, -1993.4825
    .float  2.566667, -6.772606, -6.772606, -2002.2947, 2.6, 0.0
    .float  0.0, -2024.4596, 6.8, 0.0, 0.0, -2022.2966

entry   scene_0_x_n
    .4byte  6

entry   scene_0_y
    .float  0.0, -4.328043, -4.328043, 1928.229, 1.266667, 0.0
    .float  0.0, 1925.229, 1.3, 11.127786, 11.127786, 1887.7764
    .float  2.566667, 12.516905, 12.516905, 1902.5432, 2.6, 0.0
    .float  0.0, 1950.8016, 6.8, 0.0, 0.0, 1937.7512

entry   scene_0_y_n
    .4byte  6

entry   scene_0_z
    .float  0.0, 0.0, 0.0, -4462.434, 1.266667, 0.0
    .float  0.0, -4462.434, 1.3, -8.46734, -8.46734, -4428.138
    .float  2.566667, -8.096437, -8.096437, -4439.2617, 2.6, 0.0
    .float  0.0, -4516.7534, 6.8, 0.0, 0.0, -4480.568

entry   scene_0_z_n
    .4byte  6

entry   scene_0_at_x
    .float  0.0, 0.0, 0.0, -2011.767, 1.266667, 0.0
    .float  0.0, -2011.767, 1.3, 0.0, 0.0, -2019.3062
    .float  2.566667, 0.0, 0.0, -2019.3062, 2.6, 0.0
    .float  0.0, -2019.4939, 6.8, 0.0, 0.0, -2019.3857

entry   scene_0_at_x_n
    .4byte  6

entry   scene_0_at_y
    .float  0.0, 0.0, 0.0, 1931.248, 1.266667, 0.0
    .float  0.0, 1931.248, 1.3, 0.0, 0.0, 1931.0524
    .float  2.566667, 0.0, 0.0, 1931.0524, 2.6, 1.413689
    .float  1.413689, 1931.2416, 6.8, 0.0, 0.0, 1937.037

entry   scene_0_at_y_n
    .4byte  6

entry   scene_0_at_z
    .float  0.0, 0.0, 0.0, -4484.385, 1.266667, 0.0
    .float  0.0, -4484.385, 1.3, 0.0, 0.0, -4460.7334
    .float  2.566667, 0.0, 0.0, -4460.7334, 2.6, 0.0
    .float  0.0, -4460.724, 6.8, 0.0, 0.0, -4470.7563

entry   scene_0_at_z_n
    .4byte  6

entry   scene_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 1.266667, 0.0
    .float  0.0, 45.0, 1.3, 0.0, 0.0, 45.0
    .float  2.566667, 0.0, 0.0, 45.0, 2.6, 0.0
    .float  0.0, 45.0, 6.8, 0.0, 0.0, 45.0

entry   scene_0_view_ang_n
    .4byte  6

entry   scene_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 1.266667, 0.0
    .float  0.0, 0.0, 1.3, 0.0, 0.0, 0.0
    .float  2.566667, 0.0, 0.0, 0.0, 2.6, 0.0
    .float  0.0, 0.0, 6.8, 0.0, 0.0, 0.0

entry   scene_0_zang_n
    .4byte  6

entry   sko_3_x
    .float  0.0, 0.0, 0.0, -3758.648, 2.0, 721.7033
    .float  721.7033, -3758.6477, 2.033333, 188.67392, 188.67392, -2291.1846
    .float  6.666667, 0.0, 0.0, -2878.1694

entry   sko_3_x_n
    .4byte  4

entry   sko_3_y
    .float  0.0, 0.0, 0.0, 2.0, 2.0, 1670.1771
    .float  1670.1771, 2.0, 2.033333, 916.39374, 916.39374, 3398.0269
    .float  6.666667, 0.0, 0.0, 4278.504

entry   sko_3_y_n
    .4byte  4

entry   sko_3_z
    .float  0.0, 0.0, 0.0, 18508.482, 2.0, -7895.2964
    .float  -7895.2964, 18508.482, 2.033333, -3817.4412, -3817.4412, 2454.7134
    .float  6.666667, 0.0, 0.0, 693.75793

entry   sko_3_z_n
    .4byte  4

entry   sko_3_at_x
    .float  0.0, 0.0, 0.0, -5485.593, 2.0, 2887.245
    .float  2887.245, -5485.5933, 2.033333, 0.0, 0.0, 385.1389

entry   sko_3_at_x_n
    .4byte  3

entry   sko_3_at_y
    .float  0.0, 0.0, 0.0, 0.0, 2.0, -893.01764
    .float  -893.01764, 0.0, 2.033333, 0.0, 0.0, -1815.8025

entry   sko_3_at_y_n
    .4byte  3

entry   sko_3_at_z
    .float  0.0, 0.0, 0.0, 22043.957, 2.0, -20868.785
    .float  -20868.785, 22043.957, 2.033333, 0.0, 0.0, -20389.24

entry   sko_3_at_z_n
    .4byte  3

entry   sko_3_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   sko_3_view_ang_n
    .4byte  1

entry   sko_3_zang
    .float  0.0, 0.0, 0.0, 0.0, 2.033333, -2.030661
    .float  -2.030661, 23.320156, 6.666667, 0.0, 0.0, -13.537738

entry   sko_3_zang_n
    .4byte  3

entry   raxel_opening_0_x
    .float  0.0, 0.0, 0.0, 0.0, 4.666667, 0.036116
    .float  0.036116, 0.0, 4.7, -0.066406, -0.066406, 17.997055
    .float  8.0, 0.0, 0.0, 12.040156

entry   raxel_opening_0_x_n
    .4byte  4

entry   raxel_opening_0_y
    .float  0.0, 0.0, 0.0, 17.152777, 4.666667, 0.52592
    .float  0.52592, 17.152777, 4.7, 0.000493, 0.000493, 2.1506
    .float  8.0, 0.0, 0.0, 11.825289

entry   raxel_opening_0_y_n
    .4byte  4

entry   raxel_opening_0_z
    .float  0.0, -1.32032, -1.32032, -12.234098, 4.666667, 0.040078
    .float  0.040078, -33.76897, 4.7, -0.048019, -0.048019, 27.932838
    .float  8.0, 0.0, 0.0, -7.978015

entry   raxel_opening_0_z_n
    .4byte  4

entry   raxel_opening_0_at_x
    .float  0.0, 0.0, 0.0, 0.0, 4.666667, 0.0
    .float  0.0, 0.0, 4.7, -0.346521, -0.346521, 0.0
    .float  8.0, 0.0, 0.0, -1.155071

entry   raxel_opening_0_at_x_n
    .4byte  4

entry   raxel_opening_0_at_y
    .float  0.0, 0.0, 0.0, 13.156215, 4.666667, 0.0
    .float  0.0, 13.156215, 4.7, -0.532749, -0.532749, 13.156215
    .float  8.0, 0.0, 0.0, 11.380383

entry   raxel_opening_0_at_y_n
    .4byte  4

entry   raxel_opening_0_at_z
    .float  0.0, 0.0, 0.0, 0.558695, 4.666667, 0.0
    .float  0.0, 0.558695, 4.7, -0.836746, -0.836746, 0.558695
    .float  8.0, 0.0, 0.0, -2.230459

entry   raxel_opening_0_at_z_n
    .4byte  4

entry   raxel_opening_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 8.0, 0.0
    .float  0.0, 45.0

entry   raxel_opening_0_view_ang_n
    .4byte  2

entry   raxel_opening_0_zang
    .float  8.0, 0.0, 0.0, 0.0

entry   raxel_opening_0_zang_n
    .4byte  1

entry   bm_opening_0_x
    .float  0.0, 0.0, 0.0, 0.0, 3.633333, 0.0
    .float  0.0, 0.0, 3.666667, 0.0, 0.0, 0.0
    .float  5.833333, -0.182343, -0.182343, 0.0, 5.866667, -0.185148
    .float  -0.185148, -0.401154, 8.0, 0.0, 0.0, -0.401154

entry   bm_opening_0_x_n
    .4byte  6

entry   bm_opening_0_y
    .float  0.0, 0.0, 0.0, -80.0, 3.633333, 27.877625
    .float  27.877625, 353.27786, 3.666667, -0.159648, -0.159648, 22.217953
    .float  5.833333, 0.187316, 0.187316, 22.217953, 5.866667, -0.872342
    .float  -0.872342, 14.272082, 8.0, 0.0, 0.0, 14.272082

entry   bm_opening_0_y_n
    .4byte  6

entry   bm_opening_0_z
    .float  0.0, 0.0, 0.0, -450.0, 3.633333, 115.07004
    .float  115.07004, -304.7852, 3.666667, 0.970846, 0.970846, -28.076508
    .float  5.833333, 0.088605, 0.088605, -28.076508, 5.866667, 0.093673
    .float  0.093673, -8.850613, 8.0, 0.0, 0.0, -8.850613

entry   bm_opening_0_z_n
    .4byte  6

entry   bm_opening_0_at_x
    .float  0.0, 0.0, 0.0, 0.0, 5.833333, -0.000275
    .float  -0.000275, 0.0, 5.866667, 0.001693, 0.001693, -0.48474
    .float  8.0, 0.0, 0.0, -0.48474

entry   bm_opening_0_at_x_n
    .4byte  4

entry   bm_opening_0_at_y
    .float  0.0, 0.0, 0.0, 11.402293, 5.833333, -0.002964
    .float  -0.002964, 11.402293, 5.866667, 0.024227, 0.024227, 15.007657
    .float  8.0, 0.0, 0.0, 15.007657

entry   bm_opening_0_at_y_n
    .4byte  4

entry   bm_opening_0_at_z
    .float  0.0, 0.0, 0.0, -3.442059, 5.833333, 0.003035
    .float  0.003035, -3.442059, 5.866667, -0.003648, -0.003648, -2.067812
    .float  8.0, 0.0, 0.0, -2.067812

entry   bm_opening_0_at_z_n
    .4byte  4

entry   bm_opening_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0, 8.0, 0.0
    .float  0.0, 45.0

entry   bm_opening_0_view_ang_n
    .4byte  2

entry   bm_opening_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 8.0, 0.0
    .float  0.0, 0.0

entry   bm_opening_0_zang_n
    .4byte  2

entry   raxel_opening_2_zang
    .space  16

entry   raxel_opening_2_zang_n
    .4byte  1

entry   picky_opening_1_zang
    .space  16

entry   picky_opening_1_zang_n
    .4byte  1

entry   charlie_opening_2_zang
    .space  16

entry   charlie_opening_2_zang_n
    .4byte  1

entry   charlie_victory_1_zang
    .space  16

entry   charlie_victory_1_zang_n
    .4byte  1

entry   charlie_victory_2_zang
    .space  16

entry   charlie_victory_2_zang_n
    .4byte  1

entry   charlie_victory_1_x
    .float  0.033333, 0.0, 0.0, -11.046344, 8.0, 0.0
    .float  0.0, -26.216879

entry   charlie_victory_1_x_n
    .4byte  2

entry   charlie_victory_1_y
    .float  0.033333, -7.986899, -7.986899, 45.02043, 8.0, -0.182852
    .float  -0.182852, 15.807607

entry   charlie_victory_1_y_n
    .4byte  2

entry   charlie_victory_1_z
    .float  0.033333, 0.0, 0.0, -33.387627, 8.0, 0.0
    .float  0.0, -34.364025

entry   charlie_victory_1_z_n
    .4byte  2

entry   charlie_victory_1_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 8.0, 0.0
    .float  0.0, 0.0

entry   charlie_victory_1_at_x_n
    .4byte  2

entry   charlie_victory_1_at_y
    .float  0.033333, 0.0, 0.0, 9.099997, 8.0, 0.0
    .float  0.0, 0.7

entry   charlie_victory_1_at_y_n
    .4byte  2

entry   charlie_victory_1_at_z
    .float  0.033333, 0.0, 0.0, -5.452754, 8.0, 0.0
    .float  0.0, -5.452754

entry   charlie_victory_1_at_z_n
    .4byte  2

entry   charlie_victory_1_view_ang
    .float  0.033333, 0.0, 0.0, 41.539, 6.25044, -0.000751
    .float  -0.000751, 41.541588, 7.21242, -13.999151, -13.999151, 16.184996
    .float  7.637637, 0.0, 0.0, 16.569057, 8.004445, 0.0
    .float  0.0, 16.169634

entry   charlie_victory_1_view_ang_n
    .4byte  5

entry   charlie_victory_2_x
    .float  0.033333, 0.0, 0.0, 27.848639, 3.8, -0.0516
    .float  -0.0516, 27.848639, 3.833333, -0.002058, -0.002058, 2.115067
    .float  8.007903, 0.0, 0.0, 2.071095

entry   charlie_victory_2_x_n
    .4byte  4

entry   charlie_victory_2_y
    .float  0.033333, 0.0, 0.0, 6.754436, 3.8, 0.007266
    .float  0.007266, 6.754436, 3.833333, -8.865619, -8.865619, 29.579773
    .float  8.0, 0.0, 0.0, 5.01349

entry   charlie_victory_2_y_n
    .4byte  4

entry   charlie_victory_2_z
    .float  0.033333, 0.0, 0.0, 28.76285, 3.8, -0.005042
    .float  -0.005042, 28.76285, 3.833333, -0.000683, -0.000683, -23.10238
    .float  7.996724, 0.0, 0.0, -23.086151

entry   charlie_victory_2_z_n
    .4byte  4

entry   charlie_victory_2_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 8.0, 0.0
    .float  0.0, -26.868698

entry   charlie_victory_2_at_x_n
    .4byte  2

entry   charlie_victory_2_at_y
    .float  0.033333, 0.0, 0.0, 8.800002, 8.0, 0.0
    .float  0.0, 6.754858

entry   charlie_victory_2_at_y_n
    .4byte  2

entry   charlie_victory_2_at_z
    .float  0.033333, 0.0, 0.0, 0.0, 8.0, 0.0
    .float  0.0, 1.159976

entry   charlie_victory_2_at_z_n
    .4byte  2

entry   charlie_victory_2_view_ang
    .float  0.033333, 0.0, 0.0, 31.98066, 3.8, -3.255329
    .float  -3.255329, 22.728056, 3.833333, 0.101343, 0.101343, 41.0
    .float  8.0, 0.0, 0.0, 25.170443

entry   charlie_victory_2_view_ang_n
    .4byte  4

entry   picky_opening_1_x
    .float  0.0, 0.0, 0.0, -44.728, 3.466667, -0.149324
    .float  -0.149324, -44.728, 3.5, 4.551705, 4.551705, 9.10943
    .float  8.0, 0.0, 0.0, 16.877588

entry   picky_opening_1_x_n
    .4byte  4

entry   picky_opening_1_y
    .float  0.0, 0.0, 0.0, 52.463, 3.466667, -0.030434
    .float  -0.030434, 52.463, 3.5, 6.371729, 6.371729, 5.085268
    .float  8.0, 0.0, 0.0, 14.874128

entry   picky_opening_1_y_n
    .4byte  4

entry   picky_opening_1_z
    .float  0.0, 0.0, 0.0, -38.514, 3.466667, 0.039647
    .float  0.039647, -38.514, 3.5, 2.799323, 2.799323, -21.932268
    .float  8.0, 0.0, 0.0, -18.844543

entry   picky_opening_1_z_n
    .4byte  4

entry   picky_opening_1_at_x
    .float  0.0, 0.0, 0.0, 0.333, 3.466667, 0.0
    .float  0.0, 0.333, 3.5, -0.035548, -0.035548, 0.333
    .float  8.0, 0.0, 0.0, 0.171847

entry   picky_opening_1_at_x_n
    .4byte  4

entry   picky_opening_1_at_y
    .float  0.0, 0.0, 0.0, 4.1, 8.0, 0.0
    .float  0.0, 11.542447

entry   picky_opening_1_at_y_n
    .4byte  2

entry   picky_opening_1_at_z
    .float  0.0, 0.0, 0.0, 1.999, 3.466667, 0.0
    .float  0.0, 1.999, 3.5, -1.089596, -1.089596, 1.999
    .float  8.0, 0.0, 0.0, -2.9405

entry   picky_opening_1_at_z_n
    .4byte  4

entry   picky_opening_1_view_ang
    .float  0.0, 0.280966, 0.280966, 12.713, 3.466667, 7.427853
    .float  7.427853, 22.158419, 3.5, -1.384897, -1.384897, 45.0
    .float  8.0, -0.490401, -0.490401, 22.728056

entry   picky_opening_1_view_ang_n
    .4byte  4

entry   raxel_opening_2_x
    .float  0.0, 0.0, 0.0, 25.458296, 2.466667, -0.062852
    .float  -0.062852, 25.458296, 2.5, -0.040139, -0.040139, -0.045417
    .float  4.137691, 0.0, 0.0, -0.014344, 4.166667, 6.595183
    .float  6.595183, 25.458296, 8.0, 0.0, 0.0, 25.458296

entry   raxel_opening_2_x_n
    .4byte  6

entry   raxel_opening_2_y
    .float  0.0, 0.0, 0.0, 12.741218, 2.466667, 0.041306
    .float  0.041306, 12.741218, 2.481369, -0.048194, -0.048194, 14.035791
    .float  4.13381, 0.0, 0.0, 14.035791, 4.166667, -0.334845
    .float  -0.334845, 12.741218, 8.0, 0.0, 0.0, 12.741218

entry   raxel_opening_2_y_n
    .4byte  6

entry   raxel_opening_2_z
    .float  0.0, 0.0, 0.0, -4.918561, 2.466667, -0.007345
    .float  -0.007345, -4.918561, 2.5, 0.063947, 0.063947, -23.025116
    .float  4.13386, 0.021206, 0.021206, -23.012468, 4.166667, 4.680096
    .float  4.680096, -4.918561, 8.0, 0.0, 0.0, -4.918561

entry   raxel_opening_2_z_n
    .4byte  6

entry   raxel_opening_2_at_x
    .float  0.0, 0.0, 0.0, 0.007081, 8.0, 0.0
    .float  0.0, -0.3045

entry   raxel_opening_2_at_x_n
    .4byte  2

entry   raxel_opening_2_at_y
    .float  0.0, 0.0, 0.0, 11.936473, 2.466403, -0.047479
    .float  -0.047479, 11.936913, 2.5, -0.042457, -0.042457, 14.417545
    .float  4.134063, 0.0, 0.0, 14.398374, 4.166667, 0.216977
    .float  0.216977, 11.445083, 8.0, 0.0, 0.0, 11.83345

entry   raxel_opening_2_at_y_n
    .4byte  6

entry   raxel_opening_2_at_z
    .float  0.0, 0.0, 0.0, 4.953506, 2.467646, 0.009847
    .float  0.009847, 4.942464, 2.5, -0.043535, -0.043535, 6.025465
    .float  4.133429, 0.0, 0.0, 6.055652, 4.166667, -1.899099
    .float  -1.899099, 1.908566, 8.0, 0.0, 0.0, -1.28735

entry   raxel_opening_2_at_z_n
    .4byte  6

entry   raxel_opening_2_view_ang
    .float  0.0, 0.1171, 0.1171, 41.0, 2.466667, -3.189642
    .float  -3.189642, 37.488342, 2.5, 0.014571, 0.014571, 20.839611
    .float  4.149039, -0.047062, -0.047062, 20.814026, 4.166667, -3.375504
    .float  -3.375504, 33.208675, 8.019231, 0.0, 0.0, 22.389454

entry   raxel_opening_2_view_ang_n
    .4byte  6

entry   sko_5_x
    .float  0.0, 0.0, 0.0, 762.447, 6.666667, 0.0
    .float  0.0, -1010.958

entry   sko_5_x_n
    .4byte  2

entry   sko_5_y
    .float  0.0, 0.0, 0.0, -467.49, 3.333333, 63.39746
    .float  63.39746, 87.671295, 6.666667, -113.32193, -113.32193, -44.840256

entry   sko_5_y_n
    .4byte  3

entry   sko_5_z
    .float  0.0, 0.0, 0.0, 281.479, 3.333333, 68.73208
    .float  68.73208, 921.66626, 6.666667, -167.53569, -167.53569, 739.6929

entry   sko_5_z_n
    .4byte  3

entry   sko_5_at_x
    .float  0.0, 0.0, 0.0, 60.778

entry   sko_5_at_x_n
    .4byte  1

entry   sko_5_at_y
    .float  0.0, 0.0, 0.0, 174.9

entry   sko_5_at_y_n
    .4byte  1

entry   sko_5_at_z
    .float  0.0, 0.0, 0.0, -292.018

entry   sko_5_at_z_n
    .4byte  1

entry   sko_5_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   sko_5_view_ang_n
    .4byte  1

entry   sko_5_zang
    .space  16

entry   sko_5_zang_n
    .4byte  1

entry   sko_4_x
    .float  0.0, 0.0, 0.0, -8.4, 8.0, 0.0
    .float  0.0, -6.2

entry   sko_4_x_n
    .4byte  2

entry   sko_4_y
    .float  0.0, 0.0, 0.0, -6.2, 8.0, 0.0
    .float  0.0, -3.6

entry   sko_4_y_n
    .4byte  2

entry   sko_4_z
    .float  0.0, 0.0, 0.0, 26.2, 8.0, 0.0
    .float  0.0, 16.9

entry   sko_4_z_n
    .4byte  2

entry   sko_4_at_x
    .float  0.0, 0.0, 0.0, -5.181, 8.0, 0.0
    .float  0.0, -4.634798

entry   sko_4_at_x_n
    .4byte  2

entry   sko_4_at_y
    .float  0.0, 0.0, 0.0, -0.081, 8.0, 0.0
    .float  0.0, -0.529543

entry   sko_4_at_y_n
    .4byte  2

entry   sko_4_at_z
    .float  0.0, 0.0, 0.0, -19.41, 8.0, 0.0
    .float  0.0, -19.486254

entry   sko_4_at_z_n
    .4byte  2

entry   sko_4_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   sko_4_view_ang_n
    .4byte  1

entry   sko_4_zang
    .space  16

entry   sko_4_zang_n
    .4byte  1

entry   sko_2_x
    .float  0.0, 0.0, 0.0, -43.0, 4.0, 0.0
    .float  0.0, 91.8

entry   sko_2_x_n
    .4byte  2

entry   sko_2_y
    .float  0.0, 0.0, 0.0, -20.0, 4.0, 0.0
    .float  0.0, -20.0

entry   sko_2_y_n
    .4byte  2

entry   sko_2_z
    .float  0.0, 0.0, 0.0, 1730.0, 4.0, 0.0
    .float  0.0, 1730.0

entry   sko_2_z_n
    .4byte  2

entry   sko_2_at_x
    .float  0.0, 0.0, 0.0, 557.0

entry   sko_2_at_x_n
    .4byte  1

entry   sko_2_at_y
    .float  0.0, 0.0, 0.0, 1025.0

entry   sko_2_at_y_n
    .4byte  1

entry   sko_2_at_z
    .float  0.0, 0.0, 0.0, -3005.0

entry   sko_2_at_z_n
    .4byte  1

entry   sko_2_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   sko_2_view_ang_n
    .4byte  1

entry   sko_2_zang
    .space  16

entry   sko_2_zang_n
    .4byte  1, 0, 0
    .float  2.192718, -243.7078, 1.45, 238.90717, 238.90718, -34.359833
    .float  2.616667, 167.85336, 167.85262, 231.11267, 2.75, -92.663895
    .float  -92.66464, 244.5515, 2.966667, 0.0, 0.0, 232.57507
    .float  4.0, 0.0, 0.0, 232.57507
    .4byte  6, 0, 0
    .float  -0.845947, 391.1281, 1.883333, -242.86691, -242.86674, 179.94249
    .float  2.6, -348.30826, -348.30695, -33.784218, 2.716667, -194.3379
    .float  -194.34044, -71.04539, 2.783333, 171.3287, 171.33122, -65.86846
    .float  2.933333, 2.996049, 2.995968, -50.578964, 4.0, 0.0
    .float  0.0, -50.74904
    .4byte  7, 0, 0
    .float  1.801822, 551.4639, 1.5, 202.52394, 202.52403, 735.345
    .float  2.683333, 143.61278, 143.61093, 962.32544, 2.8, 50.95877
    .float  50.95822, 979.7182, 3.25, 6.358257, 6.359872, 983.91595
    .float  4.0, 0.175779, 0.0, 987.54144
    .4byte  6, 0, 0
    .float  4.54834, -286.75616, 1.55, 295.7123, 295.71246, -29.74662
    .float  2.1, 314.972, 314.97202, 142.5557, 2.616667, 188.81477
    .float  188.81221, 282.04056, 2.683333, -190.94525, -190.94781, 283.0943
    .float  2.733333, 19.862068, 19.824554, 276.99518, 4.0, 0.0
    .float  0.0, 282.4154
    .4byte  7, 0, 0
    .float  -3.197021, 399.92264, 1.066667, -167.21704, -167.21698, 302.27322
    .float  1.6, -206.48769, -206.4877, 201.4685, 2.6, -363.7934
    .float  -363.79904, -60.50796, 2.7, 222.96486, 222.96976, -73.851906
    .float  2.783333, 163.54263, 163.54283, -53.771107, 2.966667, 0.0
    .float  0.0, -50.041122, 4.0, 0.0, 0.0, -50.041122
    .4byte  8, 0, 0
    .float  3.867188, 575.328, 1.516667, 189.8752, 189.87503, 754.21313
    .float  2.066667, 216.80438, 216.80429, 866.5843, 2.583333, 194.68121
    .float  194.68094, 977.4855, 2.65, 386.3308, 386.3423, 993.6408
    .float  2.716667, -21.748976, -21.747158, 1012.3615, 2.75, -158.70871
    .float  -158.70946, 1007.7285, 2.966667, 36.836044, 36.83937, 988.14075
    .float  3.283333, 7.113551, 7.120074, 987.72076, 4.0, 0.37353
    .float  0.0, 991.47076
    .4byte  10, 0, 0, 0, 0
    .float  2.766667, 90.1978, 90.1978, 178.961, 3.0, 183.2646
    .float  183.2646, 270.5934, 3.166667, -67.8095, -67.8095, 270.5934
    .4byte  4

entry   building_harrier_1_x
    .float  0.033333, 0.0, -14.934876, -63.42084, 3.566667, -16.653105
    .float  -16.653131, -125.65082, 6.233333, -5.251879, -5.251966, -155.7507
    .float  9.1, 10.978776, 10.978773, -146.81233, 11.433333, 18.237528
    .float  18.237566, -111.19373, 15.433333, 9.149907, 9.149885, -47.671364
    .float  18.733334, -9.318727, -9.318613, -47.881516, 20.0, -14.804131
    .float  0.0, -63.42084

entry   building_harrier_1_x_n
    .4byte  8

entry   building_harrier_1_y
    .float  0.033333, 0.0, -9.733658, 59.382313, 3.733333, -1.548185
    .float  -1.548145, 35.748444, 5.5, 3.912237, 3.912227, 37.88299
    .float  6.5, 6.624187, 6.624193, 42.92758, 13.833333, 1.243761
    .float  1.243616, 98.89947, 17.2, -8.081377, -8.081367, 86.14549
    .float  20.0, -9.762997, 0.0, 59.382313

entry   building_harrier_1_y_n
    .4byte  7

entry   building_harrier_1_z
    .float  0.033333, 0.0, 1.597743, 245.91321, 2.9, 11.699021
    .float  11.699027, 266.23944, 5.533333, 13.265155, 13.2651, 300.17435
    .float  9.433333, 1.134008, 1.133793, 332.56012, 12.4, -10.324356
    .float  -10.324474, 317.79926, 17.8, -7.520691, -7.520693, 252.8638
    .float  20.0, 1.438129, 0.0, 245.91321

entry   building_harrier_1_z_n
    .4byte  7, 0, 0, 0, 0
    .float  6.666667, 0.0, 0.0, 20.0, 13.333333, 0.0
    .float  0.0, -40.0, 20.0
    .4byte  0, 0, 0, 4

entry   building_harrier_2_x
    .float  0.033333, 0.0, 15.281538, 123.03172, 7.733333, -4.795433
    .float  -4.795498, 200.52707, 16.766666, -0.091322, -0.091348, 98.52184
    .float  19.7, 12.648807, 12.648803, 119.16455, 20.0, 12.150229
    .float  0.0, 122.926865

entry   building_harrier_2_x_n
    .4byte  5

entry   building_harrier_2_y
    .float  0.033333, 0.0, 2.544696, 95.6512, 4.4, -7.903044
    .float  -7.903064, 86.19391, 12.466666, 3.091705, 3.091665, 37.370224
    .float  19.5, 5.56763, 5.567594, 92.848694, 20.0, 5.803111
    .float  0.0, 95.59956

entry   building_harrier_2_y_n
    .4byte  5

entry   building_harrier_2_z
    .float  0.033333, 0.0, -14.292245, 375.139, 4.4, 7.693251
    .float  7.693205, 351.74146, 13.133333, 0.050429, 0.05037, 474.5564
    .float  18.5, -19.967472, -19.967531, 403.4224, 20.0, -18.397776
    .float  0.0, 375.3007

entry   building_harrier_2_z_n
    .4byte  5
    .float  0.033333, 0.0, 0.0, 0.0, 6.666667, 0.0
    .float  0.0, 20.0, 13.333333, 0.0, 0.0, -30.0
    .float  20.0
    .4byte  0, 0, 0, 4

entry   picky_victory_0_x
    .float  0.0, 5.678894, 5.678894, -21.1489, 2.1, 8.496207
    .float  8.496207, -6.38759, 2.133333, 0.0, 0.0, 30.010084
    .float  3.5, 0.0, 0.0, 30.010084, 3.533333, 0.0
    .float  0.0, 31.30458, 4.0, -1.720197, -1.720197, 30.781866
    .float  5.666667, 0.0, 0.0, 27.634827, 8.333333, 0.0
    .float  0.0, 19.8143

entry   picky_victory_0_x_n
    .4byte  8

entry   picky_victory_0_y
    .float  0.0, -7.959429, -7.959429, 37.98655, 2.1, -9.473077
    .float  -9.473077, 18.235977, 2.133333, 0.0, 0.0, 0.520034
    .float  3.5, 0.0, 0.0, 0.520034, 3.533333, 0.0
    .float  0.0, 34.55263, 4.0, -10.521977, -10.521977, 30.632444
    .float  5.666667, 0.0, 0.0, 12.105745, 8.333333, 0.0
    .float  0.0, 14.815112

entry   picky_victory_0_y_n
    .4byte  8

entry   picky_victory_0_z
    .float  0.0, -3.286342, -3.286342, -31.966251, 2.1, -3.230965
    .float  -3.230965, -40.469566, 2.133333, 0.0, 0.0, -34.81339
    .float  3.5, 0.0, 0.0, -34.81339, 3.533333, 0.0
    .float  0.0, -33.959793, 4.0, -5.457896, -5.457896, -34.45455
    .float  5.033333, -8.003752, -8.003752, -42.146637, 5.666667, 0.0
    .float  0.0, -45.528618, 8.333333, 0.0, 0.0, -43.68324

entry   picky_victory_0_z_n
    .4byte  9

entry   picky_victory_0_at_x
    .float  0.0, -0.919455, -0.919455, 5.701773, 2.1, -0.926346
    .float  -0.926346, 3.330019, 2.133333, 0.0, 0.0, 7.386357
    .float  3.5, 0.0, 0.0, 7.386357, 3.533333, 0.0
    .float  0.0, 11.862879, 4.0, 1.791964, 1.791964, 12.174528
    .float  5.666667, 0.0, 0.0, 15.685736, 8.333333, 0.0
    .float  0.0, 15.137839

entry   picky_victory_0_at_x_n
    .4byte  8

entry   picky_victory_0_at_y
    .float  0.0, -0.530994, -0.530994, 11.500237, 2.1, -0.556501
    .float  -0.556501, 10.169198, 2.133333, 0.0, 0.0, 11.519453
    .float  3.5, 0.0, 0.0, 11.519453, 3.533333, 0.0
    .float  0.0, 13.855737, 4.0, 0.916893, 0.916893, 14.014645
    .float  5.666667, 0.0, 0.0, 15.811774, 8.333333, 0.0
    .float  0.0, 15.829744

entry   picky_victory_0_at_y_n
    .4byte  8

entry   picky_victory_0_at_z
    .float  0.0, -8.048944, -8.048944, 11.27712, 2.1, -9.934381
    .float  -9.934381, -9.673582, 2.133333, 0.0, 0.0, -18.44059
    .float  3.5, 0.0, 0.0, -18.44059, 3.533333, 0.0
    .float  0.0, -27.6046, 4.0, -5.856224, -5.856224, -29.175241
    .float  5.0, -6.779463, -6.779463, -36.19373, 5.666667, -4.081399
    .float  0.0, -40.099686, 8.333333, 0.0, 0.0, -40.0803

entry   picky_victory_0_at_z_n
    .4byte  9

entry   picky_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 41.0, 2.1, 0.0
    .float  0.0, 41.0, 2.133333, 0.0, 0.0, 41.0
    .float  3.5, 0.0, 0.0, 41.0, 3.533333, 0.0
    .float  0.0, 41.0, 4.0, 0.0, 0.0, 41.0
    .float  5.666667, 0.0, 0.0, 41.0, 8.333333, 0.0
    .float  0.0, 41.0

entry   picky_victory_0_view_ang_n
    .4byte  8

entry   picky_victory_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 2.1, 0.0
    .float  0.0, 0.0, 2.133333, 0.0, 0.0, 0.0
    .float  3.5, 0.0, 0.0, 0.0, 3.533333, 0.0
    .float  0.0, 0.0, 4.0, 0.0, 0.0, 0.0
    .float  5.666667, 0.0, 0.0, 0.0, 8.333333, 0.0
    .float  0.0, 0.0

entry   picky_victory_0_zang_n
    .4byte  8

entry   picky_victory_1_x
    .float  0.0, -2.038812, -2.038812, -6.429006, 3.966667, -1.482074
    .float  -1.482074, -15.050683, 4.0, 0.0, 0.0, 29.230343
    .float  6.666667, -2.871667, -2.871667, 21.215858, 8.333333, 0.0
    .float  0.0, 19.008314

entry   picky_victory_1_x_n
    .4byte  5

entry   picky_victory_1_y
    .float  0.0, 0.0, 0.0, 0.635037, 3.966667, -0.020444
    .float  -0.020444, 0.635037, 4.0, 0.0, 0.0, 9.068605
    .float  6.466667, 1.417354, 1.417354, 13.9, 8.333333, 0.0
    .float  0.0, 15.087138

entry   picky_victory_1_y_n
    .4byte  5

entry   picky_victory_1_z
    .float  0.0, 0.706064, 0.706064, -37.84211, 3.966667, 0.726562
    .float  0.726562, -34.49117, 4.0, 0.0, 0.0, -45.613823
    .float  6.666667, 2.558846, 2.558846, -36.49106, 8.333333, 0.0
    .float  0.0, -34.577904

entry   picky_victory_1_z_n
    .4byte  5

entry   picky_victory_1_at_x
    .float  0.0, 0.0, 0.0, 1.595554, 3.966667, 0.001403
    .float  0.001403, 1.595554, 4.0, 0.0, 0.0, 4.655127
    .float  8.333333, 0.0, 0.0, 5.427708

entry   picky_victory_1_at_x_n
    .4byte  4

entry   picky_victory_1_at_y
    .float  0.0, 0.0, 0.0, 10.337366, 3.966667, 0.000955
    .float  0.000955, 10.337366, 4.0, 0.0, 0.0, 7.758824
    .float  6.433333, 1.335668, 1.335668, 13.099999, 8.333333, 0.0
    .float  0.0, 14.363331

entry   picky_victory_1_at_y_n
    .4byte  5

entry   picky_victory_1_at_z
    .float  0.0, 0.0, 0.0, -4.428718, 3.966667, -0.042881
    .float  -0.042881, -4.428718, 4.0, 0.0, 0.0, -23.775772
    .float  6.666667, 0.094248, 0.094248, -22.511497, 8.333333, 0.0
    .float  0.0, -22.509865

entry   picky_victory_1_at_z_n
    .4byte  5

entry   picky_victory_1_view_ang
    .float  0.0, 0.0, 0.0, 40.0, 3.966667, 0.0
    .float  0.0, 40.0, 4.0, 0.0, 0.0, 40.0
    .float  6.666667, 0.0, 0.0, 40.0, 8.333333, 0.0
    .float  0.0, 40.0

entry   picky_victory_1_view_ang_n
    .4byte  5

entry   picky_victory_1_zang
    .float  0.0, 0.0, 0.0, 0.0, 3.966667, 0.0
    .float  0.0, 0.0, 4.0, 0.0, 0.0, 0.0
    .float  6.666667, 0.0, 0.0, 0.0, 8.333333, 0.0
    .float  0.0, 0.0

entry   picky_victory_1_zang_n
    .4byte  5

entry   mahler_victory_0_x
    .float  0.0, 0.0, 0.0, -0.050179, 3.0, 0.106315
    .float  0.106315, 0.164737, 3.033333, -1.086622, -1.086622, 11.130936
    .float  5.666667, -1.558907, -1.558907, 8.887556, 5.7, 0.0
    .float  0.0, -5.719207, 8.333333, 0.0, 0.0, -5.719207

entry   mahler_victory_0_x_n
    .4byte  6

entry   mahler_victory_0_y
    .float  0.0, 0.0, 0.0, 2.141036, 3.0, 0.95162
    .float  0.95162, 4.799918, 3.033333, 0.302473, 0.302473, 4.987454
    .float  5.666667, 0.429255, 0.429255, 5.619205, 5.7, 0.0
    .float  0.0, 11.441377, 8.333333, 0.0, 0.0, 11.441377

entry   mahler_victory_0_y_n
    .4byte  6

entry   mahler_victory_0_z
    .float  0.0, 3.904405, 3.904405, -57.110966, 3.0, 12.547938
    .float  12.547938, -26.690647, 3.033333, 1.724547, 1.724547, -17.62657
    .float  5.666667, 1.297338, 1.297338, -14.926102, 5.7, 0.0
    .float  0.0, -10.641436, 8.333333, 0.0, 0.0, -10.641436

entry   mahler_victory_0_z_n
    .4byte  6

entry   mahler_victory_0_at_x
    .float  0.0, 0.0, 0.0, 0.583238, 3.0, 0.007745
    .float  0.007745, 0.598889, 3.033333, -0.063164, -0.063164, 0.528547
    .float  5.666667, -0.068576, -0.068576, 0.423183, 5.7, 0.0
    .float  0.0, 0.535637, 8.333333, 0.0, 0.0, 0.535637

entry   mahler_victory_0_at_x_n
    .4byte  6

entry   mahler_victory_0_at_y
    .float  0.0, 0.0, 0.0, 11.258018, 3.0, -0.0909
    .float  -0.0909, 11.048802, 3.033333, 0.27151, 0.27151, 10.064646
    .float  5.666667, 0.307536, 0.307536, 10.520273, 5.7, 0.0
    .float  0.0, 11.443735, 8.333333, 0.0, 0.0, 11.443735

entry   mahler_victory_0_at_y_n
    .4byte  6

entry   mahler_victory_0_at_z
    .float  0.0, 0.0, 0.0, -2.47418, 3.0, -0.997266
    .float  -0.997266, -5.012179, 3.033333, -0.224902, -0.224902, -5.499221
    .float  5.666667, -0.216832, -0.216832, -5.811162, 5.7, 0.0
    .float  0.0, -7.230864, 8.333333, 0.0, 0.0, -7.230864

entry   mahler_victory_0_at_z_n
    .4byte  6

entry   mahler_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 3.0, 0.0
    .float  0.0, 41.53944, 3.033333, 0.0, 0.0, 41.53944
    .float  5.666667, 0.0, 0.0, 41.53944, 5.7, 0.0
    .float  0.0, 41.53944, 8.333333, 0.0, 0.0, 41.53944

entry   mahler_victory_0_view_ang_n
    .4byte  6

entry   mahler_victory_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 3.0, 0.0
    .float  0.0, 0.0, 3.033333, 0.0, 0.0, 0.0
    .float  5.666667, 0.0, 0.0, 0.0, 5.7, 0.0
    .float  0.0, 0.0, 8.333333, 0.0, 0.0, 0.0

entry   mahler_victory_0_zang_n
    .4byte  6

entry   grace_victory_0_x
    .float  0.0, 12.366821, 12.366821, -24.331522, 3.0, 14.761908
    .float  14.761908, 18.977713, 3.033333, 1.266061, 1.266061, -0.21063
    .float  8.333333, 0.0, 0.0, 4.659646

entry   grace_victory_0_x_n
    .4byte  4

entry   grace_victory_0_y
    .float  0.0, 0.0, 0.0, 0.773476, 3.0, -0.35013
    .float  -0.35013, 0.581768, 3.033333, -5.071483, -5.071483, 22.069246
    .float  8.333333, 0.0, 0.0, 15.798446

entry   grace_victory_0_y_n
    .4byte  4

entry   grace_victory_0_z
    .float  0.0, -16.349045, -16.349045, -15.691056, 3.0, 11.67707
    .float  11.67707, -18.168976, 3.033333, 0.195425, 0.195425, 40.029675
    .float  8.333333, 0.0, 0.0, 32.550377

entry   grace_victory_0_z_n
    .4byte  4

entry   grace_victory_0_at_x
    .float  0.0, -0.439268, -0.439268, 1.477722, 3.0, -0.472159
    .float  -0.472159, -0.063194, 3.033333, 0.23983, 0.23983, 0.200559
    .float  8.333333, 0.0, 0.0, 0.185865

entry   grace_victory_0_at_x_n
    .4byte  4

entry   grace_victory_0_at_y
    .float  0.0, -0.264248, -0.264248, 9.321882, 3.0, 0.035104
    .float  0.035104, 9.107649, 3.033333, -2.795193, -2.795193, 12.593136
    .float  8.333333, 0.0, 0.0, 14.284205

entry   grace_victory_0_at_y_n
    .4byte  4

entry   grace_victory_0_at_z
    .float  0.0, 1.003329, 1.003329, 0.104465, 3.0, 1.787594
    .float  1.787594, 4.510395, 3.033333, 0.303178, 0.303178, 15.577484
    .float  8.333333, 0.0, 0.0, 20.778635

entry   grace_victory_0_at_z_n
    .4byte  4

entry   grace_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 3.0, 0.0
    .float  0.0, 41.53944, 3.033333, 0.0, 0.0, 41.53944
    .float  8.333333, 0.0, 0.0, 41.53944

entry   grace_victory_0_view_ang_n
    .4byte  4

entry   grace_victory_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 3.0, 0.0
    .float  0.0, 0.0, 3.033333, 0.0, 0.0, 0.0
    .float  8.333333, 0.0, 0.0, 0.0

entry   grace_victory_0_zang_n
    .4byte  4

entry   grace_victory_1_x
    .float  0.0, 0.0, 0.0, -20.83019, 3.7, 0.0
    .float  0.0, -23.990608, 8.333333, 0.0, 0.0, -7.243866

entry   grace_victory_1_x_n
    .4byte  3

entry   grace_victory_1_y
    .float  0.0, 0.0, 0.0, 0.450274, 3.033333, 6.649394
    .float  6.649394, 11.221418, 3.7, 1.062886, 1.062886, 14.71713
    .float  8.333333, 0.0, 0.0, 16.581453

entry   grace_victory_1_y_n
    .4byte  4

entry   grace_victory_1_z
    .float  0.0, 0.171598, 0.171598, 37.1263, 2.0, -9.303054
    .float  -9.303054, 30.6113, 3.7, 4.594639, 4.594639, 10.602133
    .float  8.333333, 0.0, 0.0, 34.80916

entry   grace_victory_1_z_n
    .4byte  4

entry   grace_victory_1_at_x
    .float  0.0, 0.0, 0.0, -3.675226, 3.333333, 1.112553
    .float  1.112553, -2.392, 3.7, 0.182505, 0.182505, -1.994396
    .float  4.166667, -0.412326, -0.412326, -2.179582, 8.333333, 0.0
    .float  0.0, -2.648609

entry   grace_victory_1_at_x_n
    .4byte  5

entry   grace_victory_1_at_y
    .float  0.0, 1.169581, 1.169581, 8.706235, 3.7, 0.270753
    .float  1.008757, 11.294927, 8.333333, 0.0, 0.0, 16.275133

entry   grace_victory_1_at_y_n
    .4byte  3

entry   grace_victory_1_at_z
    .float  0.0, 0.0, 0.0, 12.05097, 3.466667, 6.973905
    .float  6.973905, 19.511564, 4.366667, 5.246328, 5.246328, 24.511045
    .float  8.333333, 0.0, 0.0, 38.91496

entry   grace_victory_1_at_z_n
    .4byte  4

entry   grace_victory_1_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 3.7, 0.0
    .float  0.0, 41.53944, 8.333333, 0.0, 0.0, 41.53944

entry   grace_victory_1_view_ang_n
    .4byte  3

entry   grace_victory_1_zang
    .float  0.0, 0.0, 0.0, 0.0, 3.7, 0.0
    .float  0.0, 0.0, 8.333333, 0.0, 0.0, 0.0

entry   grace_victory_1_zang_n
    .4byte  3

entry   grace_victory_2_x
    .float  0.0, 0.0, 0.0, -28.356659, 3.0, 2.831722
    .float  2.831722, -10.962991, 3.033333, -0.61927, -0.61927, 18.921251
    .float  5.8, 0.857675, 0.857675, 15.262976, 8.333333, 6.476651
    .float  6.476651, 23.466928

entry   grace_victory_2_x_n
    .4byte  5

entry   grace_victory_2_y
    .float  0.0, 0.0, 0.0, 29.915003, 1.8, -13.401196
    .float  -13.401196, 9.503341, 3.0, 0.0, 0.0, 0.837385
    .float  3.033333, -1.093055, -1.093055, 1.464352, 5.8, 1.740541
    .float  1.740541, 1.922263, 8.333333, 0.0, 0.0, 10.689219

entry   grace_victory_2_y_n
    .4byte  6

entry   grace_victory_2_z
    .float  0.0, 0.0, 0.0, 45.606873, 3.0, 0.0
    .float  0.0, 58.369156, 3.033333, 0.0, 0.0, -5.57597
    .float  5.8, 5.957529, 5.957529, 8.244034, 8.333333, 6.408967
    .float  6.408967, 25.998932

entry   grace_victory_2_z_n
    .4byte  5

entry   grace_victory_2_at_x
    .float  0.0, 0.0, 0.0, -2.323463, 3.0, 2.69435
    .float  2.69435, 0.203657, 3.033333, 4.088974, 4.088974, 7.109756
    .float  5.8, 3.688434, 3.688434, 17.084467, 7.333333, 4.280504
    .float  4.280504, 22.478014, 8.333333, 6.465638, 6.465638, 27.928408

entry   grace_victory_2_at_x_n
    .4byte  6

entry   grace_victory_2_at_y
    .float  0.0, 0.0, 0.0, 12.978819, 1.8, 0.843157
    .float  0.843157, 15.249578, 3.0, 0.0, 0.0, 13.874403
    .float  3.033333, -0.77256, -0.77256, 10.882393, 5.8, 0.588575
    .float  0.588575, 9.000153, 8.333333, 0.0, 0.0, 14.001838

entry   grace_victory_2_at_y_n
    .4byte  6

entry   grace_victory_2_at_z
    .float  0.0, -0.510483, -0.510483, 17.277504, 3.0, 2.908152
    .float  2.908152, 19.996538, 3.033333, 1.378508, 1.378508, 33.77631
    .float  5.8, 0.328054, 0.328054, 35.282867, 8.333333, 0.0
    .float  0.0, 35.514996

entry   grace_victory_2_at_z_n
    .4byte  5

entry   grace_victory_2_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 3.0, 0.0
    .float  0.0, 41.53944, 3.033333, 0.0, 0.0, 41.53944
    .float  5.8, 0.0, 0.0, 41.53944, 8.333333, 0.0
    .float  0.0, 41.53944

entry   grace_victory_2_view_ang_n
    .4byte  5

entry   grace_victory_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 3.0, 0.0
    .float  0.0, 0.0, 3.033333, 0.0, 0.0, 0.0
    .float  5.8, 0.0, 0.0, 0.0, 8.333333, 0.0
    .float  0.0, 0.0

entry   grace_victory_2_zang_n
    .4byte  5; .float  0.0, -0.117512, -0.117512, 0.357456, 3.3, -0.060626, -0.060626, 0.11707
        .float  3.333333, 0.0
    .4byte  0; .float  -3.893902, 4.033333, 0.0, 0.0, -3.893902, 4.066667, 0.0, 0.0, 4.319631
        .float  4.766667
    .4byte  0; .float  0.0, 4.319631, 4.8, 0.071393, 0.071393, 0.11707, 8.333333, 0.0, 0.0, 0.357456
    .4byte  8; .float  0.0, 0.548847, 0.548847, 11.330643, 3.3, 0.985844, 0.985844, 15.369428
        .float  3.333333, 0.0
    .4byte  0; .float  17.242813, 4.033333, 0.0, 0.0, 17.242813, 4.066667, 0.0, 0.0, 16.680552
        .float  4.766667
    .4byte  0; .float  0.0, 16.680552, 4.8, -1.072809, -1.072809, 15.369428, 8.333333, 0.0, 0.0
        .float  11.330643
    .4byte  8; .float  0.0, 4.884158, 4.884158, -29.570803, 3.3, 4.537455, 4.537455, -12.6616
        .float  3.333333, 0.0
    .4byte  0; .float  -3.524167, 4.033333, 0.0, 0.0, -3.524167, 4.066667, 0.0, 0.0, -3.310002
        .float  4.766667
    .4byte  0; .float  0.0, -3.310002, 4.8, -6.280307, -6.280307, -12.6616, 8.333333, 0.0, 0.0
        .float  -29.570803
    .4byte  8; .float  0.0, 0.0, 0.0, -0.175008, 3.3, 0.0, 0.0, -0.101512, 3.333333, 0.0
    .4byte  0; .float  -0.219514, 4.033333, 0.0, 0.0, -0.219514, 4.066667, 0.0, 0.0, 0.10306
        .float  4.766667
    .4byte  0; .float  0.0, 0.10306, 4.8, 0.0, 0.0, -0.101512, 8.333333, 0.0, 0.0, -0.175008
    .4byte  8; .float  0.0, 1.255876, 1.255876, 10.328191, 3.3, 1.354183, 1.354183, 14.957911
        .float  3.333333, 0.0
    .4byte  0; .float  16.424175, 4.033333, -0.001956, -0.001956, 16.424175, 4.066667, 0.0, 0.0
        .float  16.42274, 4.766667
    .4byte  0; .float  0.0, 16.42274, 4.8, -1.752444, -1.752444, 14.957911, 8.333333, 0.0, 0.0
        .float  10.328191
    .4byte  8; .float  0.0, 0.0, 0.0, -0.644993, 3.3, 0.0, 0.0, -0.787281, 3.333333, 0.0
    .4byte  0; .float  -0.241168, 4.033333, 0.0, 0.0, -0.241168, 4.066667, 0.0, 0.0, -0.284511
        .float  4.766667
    .4byte  0; .float  0.0, -0.284511, 4.8, 0.0, 0.0, -0.787281, 8.333333, 0.0, 0.0, -0.644993
    .4byte  8; .float  0.0, 0.0, 0.0, 40.0, 3.3, 0.0, 0.0, 40.0, 3.333333, 0.0
    .4byte  0; .float  40.0, 4.033333, 0.0, 0.0, 40.0, 4.066667, 0.0, 0.0, 40.0, 4.766667
    .4byte  0; .float  0.0, 40.0, 4.8, 0.0, 0.0, 40.0, 8.333333, 0.0, 0.0, 40.0
    .4byte  8; .float  0.0, 0.0, 0.0, 0.0, 3.3, 0.0, 0.0, 0.0, 3.333333, 0.0
    .4byte  0; .float  0.0, 4.033333, 0.0, 0.0, 0.0, 4.066667, 0.0, 0.0, 0.0, 4.766667
    .4byte  0; .float  0.0, 0.0, 4.8, 0.0, 0.0, 0.0, 8.333333, 0.0, 0.0, 0.0
    .4byte  8

entry   mahler_victory_2_x
    .float  0.0, 0.194864, 0.194864, -0.369453, 8.333333, 0.0
    .float  0.0, 0.843

entry   mahler_victory_2_x_n
    .4byte  2

entry   mahler_victory_2_y
    .float  0.0, 0.902899, 0.902899, 10.199827, 8.333333, 0.0
    .float  0.0, 16.696

entry   mahler_victory_2_y_n
    .4byte  2

entry   mahler_victory_2_z
    .float  0.0, 4.88237, 4.88237, -31.87262, 8.333333, 0.0
    .float  0.0, 8.503

entry   mahler_victory_2_z_n
    .4byte  2

entry   mahler_victory_2_at_x
    .float  0.0, 0.077928, 0.077928, 0.191862, 8.333333, 0.0
    .float  0.0, 0.718

entry   mahler_victory_2_at_x_n
    .4byte  2

entry   mahler_victory_2_at_y
    .float  0.0, 1.07259, 1.07259, 9.659065, 8.333333, 0.0
    .float  0.0, 16.643

entry   mahler_victory_2_at_y_n
    .4byte  2

entry   mahler_victory_2_at_z
    .float  0.0, 0.990347, 0.990347, 4.999779, 8.333333, 0.0
    .float  0.0, 12.109

entry   mahler_victory_2_at_z_n
    .4byte  2

entry   mahler_victory_2_view_ang
    .float  0.0, 0.0, 0.0, 41.539, 8.333333, 0.0
    .float  0.0, 41.539

entry   mahler_victory_2_view_ang_n
    .4byte  2

entry   mahler_victory_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 8.333333, 0.0
    .float  0.0, 0.0

entry   mahler_victory_2_zang_n
    .4byte  2

entry   raxel_victory_0_x
    .float  0.0, -21.573835, -21.573835, -22.671553, 3.566667, 33.28757
    .float  33.28757, -4.724881, 3.6, 4.206995, 4.206995, 22.016497
    .float  8.333333, 3.207712, 3.207712, 35.40329

entry   raxel_victory_0_x_n
    .4byte  4

entry   raxel_victory_0_y
    .float  0.0, 0.0, 0.0, 4.218715, 3.566667, -0.264489
    .float  -0.264489, 16.962217, 3.6, -2.254469, -2.254469, 3.266556
    .float  8.333333, 0.0, 0.0, 0.226045

entry   raxel_victory_0_y_n
    .4byte  4

entry   raxel_victory_0_z
    .float  0.0, -17.617165, -17.617165, 30.695915, 3.566667, 0.0
    .float  0.0, -22.612041, 3.6, -2.186818, -2.186818, -10.344258
    .float  8.333333, -1.176093, -1.176093, -19.177204

entry   raxel_victory_0_z_n
    .4byte  4

entry   raxel_victory_0_at_x
    .float  0.0, 0.0, 0.0, -2.661287, 3.566667, 0.0
    .float  0.0, -2.004379, 3.6, 0.0, 0.0, -2.697737
    .float  8.333333, 0.0, 0.0, -2.529694

entry   raxel_victory_0_at_x_n
    .4byte  4

entry   raxel_victory_0_at_y
    .float  0.0, 0.0, 0.0, 9.420109, 3.566667, 0.0
    .float  0.0, 10.299438, 3.6, 0.09216, 0.09216, 9.484107
    .float  8.333333, 0.0, 0.0, 9.769142

entry   raxel_victory_0_at_y_n
    .4byte  4

entry   raxel_victory_0_at_z
    .float  0.0, 0.0, 0.0, 4.150283, 3.566667, 0.0
    .float  0.0, 5.740475, 3.6, 0.0, 0.0, 6.435366
    .float  8.333333, 0.0, 0.0, 6.577251

entry   raxel_victory_0_at_z_n
    .4byte  4

entry   raxel_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 41.0, 3.566667, 0.0
    .float  0.0, 41.0, 3.6, 0.0, 0.0, 41.0
    .float  8.333333, 0.0, 0.0, 41.0

entry   raxel_victory_0_view_ang_n
    .4byte  4

entry   raxel_victory_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 3.566667, 0.0
    .float  0.0, 0.0, 3.6, 0.0, 0.0, 0.0
    .float  8.333333, 0.0, 0.0, 0.0

entry   raxel_victory_0_zang_n
    .4byte  4

entry   raxel_victory_2_x
    .float  0.0, 0.0, 0.0, -1.865929, 1.7, 0.0
    .float  0.0, -1.865929, 1.733333, -2.75678, -2.75678, 15.949396
    .float  4.333333, -2.998356, -2.998356, 7.43398, 4.366667, 6.306109
    .float  6.306109, 2.342592, 6.133333, -4.718455, -4.718455, 9.124566
    .float  8.333333, 0.0, 0.0, -16.443886

entry   raxel_victory_2_x_n
    .4byte  7

entry   raxel_victory_2_y
    .float  0.0, 0.0, 0.0, 0.498955, 1.7, 0.0
    .float  0.0, 0.498955, 1.733333, 1.057934, 1.057934, 8.224241
    .float  4.333333, 1.627806, 1.627806, 10.092148, 4.366667, 0.0
    .float  0.0, 36.229046, 8.333333, 0.0, 0.0, 0.09637

entry   raxel_victory_2_y_n
    .4byte  6

entry   raxel_victory_2_z
    .float  0.0, 0.0, 0.0, -29.43497, 1.7, 0.0
    .float  0.0, -29.43497, 1.733333, 3.727041, 3.727041, -31.253828
    .float  4.333333, 7.476619, 7.476619, -16.322092, 4.366667, 0.0
    .float  0.0, -1.066608, 8.333333, 0.0, 0.0, -18.575409

entry   raxel_victory_2_z_n
    .4byte  6

entry   raxel_victory_2_at_x
    .float  0.0, 0.0, 0.0, 0.453023, 1.7, 0.0
    .float  0.0, 0.453023, 1.733333, 0.458007, 0.458007, 2.137729
    .float  4.333333, 0.357353, 0.357353, 3.308831, 4.366667, 0.222552
    .float  0.222552, 0.373889, 5.466667, 0.285007, 0.285007, 1.029899
    .float  8.333333, 0.284496, 0.284496, 1.504417

entry   raxel_victory_2_at_x_n
    .4byte  7

entry   raxel_victory_2_at_y
    .float  0.0, 0.0, 0.0, 11.149718, 1.7, 0.0
    .float  0.0, 11.149718, 1.733333, 0.227585, 0.227585, 9.366539
    .float  4.333333, 0.405001, 0.405001, 10.020363, 4.366667, -0.029868
    .float  -0.029868, 10.029256, 6.066667, 0.444494, 0.444494, 10.490474
    .float  6.7, -0.240955, -0.240955, 11.066407, 8.333333, -0.015985
    .float  -0.015985, 9.944308

entry   raxel_victory_2_at_y_n
    .4byte  8

entry   raxel_victory_2_at_z
    .float  0.0, 0.0, 0.0, 0.080322, 1.7, 0.0
    .float  0.0, 0.080322, 1.733333, 0.235742, 0.235742, -2.036911
    .float  4.333333, 0.264278, 0.264278, -1.508701, 4.366667, -0.27729
    .float  -0.27729, -1.068197, 5.733333, -0.262093, -0.262093, -1.115199
    .float  8.333333, -0.195674, -0.195674, -2.107833

entry   raxel_victory_2_at_z_n
    .4byte  7

entry   raxel_victory_2_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 1.7, 0.0
    .float  0.0, 41.53944, 1.733333, 0.0, 0.0, 41.53944
    .float  4.333333, 0.0, 0.0, 41.53944, 4.366667, 0.0
    .float  0.0, 41.53944, 8.333333, 0.0, 0.0, 41.53944

entry   raxel_victory_2_view_ang_n
    .4byte  6

entry   raxel_victory_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 1.7, 0.0
    .float  0.0, 0.0, 1.733333, 0.0, 0.0, 0.0
    .float  4.333333, 0.0, 0.0, 0.0, 4.366667, 0.0
    .float  0.0, 0.0, 8.333333, 0.0, 0.0, 0.0

entry   raxel_victory_2_zang_n
    .4byte  6

entry   kuhn_victory_0_x
    .float  0.0, 0.0, 0.0, 1.918969, 3.433333, 0.825186
    .float  0.825186, 4.78213, 3.466667, 2.425252, 2.425252, -20.620909
    .float  8.133333, 8.307799, 8.307799, 16.180813, 8.166667, -2.80792
    .float  -2.80792, 18.425755, 11.0, 0.0, 0.0, 8.81261

entry   kuhn_victory_0_x_n
    .4byte  6

entry   kuhn_victory_0_y
    .float  0.0, 0.0, 0.0, 0.064759, 3.433333, 0.803948
    .float  0.803948, 2.539366, 3.466667, 0.0, 0.0, 2.818783
    .float  8.133333, 0.0, 0.0, 0.385138, 8.166667, -1.506828
    .float  -1.506828, 22.57252, 11.0, 0.0, 0.0, 18.8597

entry   kuhn_victory_0_y_n
    .4byte  6

entry   kuhn_victory_0_z
    .float  0.0, 0.0, 0.0, -35.085075, 3.433333, 3.860232
    .float  3.860232, -22.562174, 3.466667, -6.110273, -6.110273, -22.432842
    .float  8.133333, 1.552452, 1.552452, -29.095928, 8.166667, 4.553686
    .float  4.553686, -28.907928, 11.0, 0.0, 0.0, -17.42394

entry   kuhn_victory_0_z_n
    .4byte  6

entry   kuhn_victory_0_at_x
    .float  0.0, -0.092472, -0.092472, 1.574475, 3.433333, -0.157137
    .float  -0.157137, 0.906503, 3.466667, 0.572074, 0.572074, -1.953216
    .float  8.133333, 0.665301, 0.665301, 1.400679, 8.166667, -0.433531
    .float  -0.433531, 1.82294, 11.0, 0.0, 0.0, 0.384001

entry   kuhn_victory_0_at_x_n
    .4byte  6

entry   kuhn_victory_0_at_y
    .float  0.0, 0.0, 0.0, 9.924219, 1.7, -1.143224
    .float  -1.143224, 11.624056, 3.433333, 0.0, 0.0, 5.999151
    .float  3.466667, 0.27681, 0.27681, 7.916516, 8.133333, 0.342998
    .float  0.342998, 9.240268, 8.166667, 0.888262, 0.888262, 10.026147
    .float  11.0, 0.0, 0.0, 13.210225

entry   kuhn_victory_0_at_y_n
    .4byte  7

entry   kuhn_victory_0_at_z
    .float  0.0, 0.140213, 0.140213, -5.368208, 3.433333, 0.185561
    .float  0.185561, -4.519859, 3.466667, -0.245259, -0.245259, -5.646324
    .float  8.133333, -0.127945, -0.127945, -6.417583, 8.166667, 0.132131
    .float  0.132131, -6.212736, 11.0, 0.0, 0.0, -5.902473

entry   kuhn_victory_0_at_z_n
    .4byte  6

entry   kuhn_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 3.433333, 0.0
    .float  0.0, 41.53944, 3.466667, 0.0, 0.0, 41.53944
    .float  8.133333, 0.0, 0.0, 41.53944, 8.166667, 0.0
    .float  0.0, 41.53944, 11.0, 0.0, 0.0, 41.53944

entry   kuhn_victory_0_view_ang_n
    .4byte  6

entry   kuhn_victory_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 3.433333, 0.0
    .float  0.0, 0.0, 3.466667, 0.0, 0.0, 0.0
    .float  8.133333, 0.0, 0.0, 0.0, 8.166667, 0.0
    .float  0.0, 0.0, 11.0, 0.0, 0.0, 0.0

entry   kuhn_victory_0_zang_n
    .4byte  6

entry   kuhn_victory_2_x
    .float  0.0, -0.445745, -0.445745, 9.972422, 4.7, -0.723649
    .float  -0.723649, 7.404872, 4.733333, 6.332237, 6.332237, -17.61261
    .float  7.633333, 6.341805, 6.341805, 2.85264, 7.666667, -14.181291
    .float  -14.181291, 9.498351, 11.666667, 0.0, 0.0, -14.255136

entry   kuhn_victory_2_x_n
    .4byte  6

entry   kuhn_victory_2_y
    .float  0.0, 0.0, 0.0, 2.234488, 4.7, -0.135154
    .float  -0.135154, 2.057654, 4.733333, 0.0, 0.0, 0.206742
    .float  7.633333, 0.0, 0.0, 0.63935, 7.666667, -10.987093
    .float  -10.987093, 30.59796, 11.666667, 0.0, 0.0, 1.739772

entry   kuhn_victory_2_y_n
    .4byte  6

entry   kuhn_victory_2_z
    .float  0.0, 2.335386, 2.335386, -32.025337, 4.7, 0.804052
    .float  0.804052, -25.088999, 4.733333, -4.921657, -4.921657, -18.164062
    .float  7.633333, 0.497927, 0.497927, -25.618689, 7.666667, -9.27121
    .float  -9.27121, -20.680437, 11.666667, 0.0, 0.0, -30.02605

entry   kuhn_victory_2_z_n
    .4byte  6

entry   kuhn_victory_2_at_x
    .float  0.0, -0.09407, -0.09407, -1.099127, 4.7, -0.093223
    .float  -0.093223, -1.616141, 4.733333, 0.497929, 0.497929, -0.988247
    .float  7.633333, 0.437329, 0.437329, 0.352048, 7.666667, -0.042428
    .float  -0.042428, 0.56978, 11.666667, 0.0, 0.0, -1.156639

entry   kuhn_victory_2_at_x_n
    .4byte  6

entry   kuhn_victory_2_at_y
    .float  0.0, 0.0, 0.0, 12.933772, 4.7, 0.0
    .float  0.0, 10.775351, 4.733333, 0.134692, 0.134692, 9.96933
    .float  7.633333, 0.320176, 0.320176, 10.668362, 7.666667, 0.129799
    .float  0.129799, 11.261599, 11.666667, 0.0, 0.0, 12.440482

entry   kuhn_victory_2_at_y_n
    .4byte  6

entry   kuhn_victory_2_at_z
    .float  0.0, 0.143375, 0.143375, 2.728287, 4.7, -0.000328
    .float  -0.000328, 3.227995, 4.733333, -0.11492, -0.11492, 2.75104
    .float  7.633333, -0.05166, -0.05166, 2.592464, 7.666667, -0.714803
    .float  -0.714803, 3.155422, 11.666667, 0.0, 0.0, 2.617344

entry   kuhn_victory_2_at_z_n
    .4byte  6

entry   kuhn_victory_2_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 4.7, 0.0
    .float  0.0, 41.53944, 4.733333, 0.0, 0.0, 41.53944
    .float  7.633333, 0.0, 0.0, 41.53944, 7.666667, 0.0
    .float  0.0, 41.53944, 11.666667, 0.0, 0.0, 41.53944

entry   kuhn_victory_2_view_ang_n
    .4byte  6

entry   kuhn_victory_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 4.7, 0.0
    .float  0.0, 0.0, 4.733333, 0.0, 0.0, 0.0
    .float  7.633333, 0.0, 0.0, 0.0, 7.666667, 0.0
    .float  0.0, 0.0, 11.666667, 0.0, 0.0, 0.0

entry   kuhn_victory_2_zang_n
    .4byte  6

entry   sanman_victory_1_x
    .float  0.0, 2.377923, 2.377923, -25.989029, 1.833333, 4.706234
    .float  4.706234, -18.780396, 1.866667, -0.325979, -0.325979, -0.374512
    .float  8.333333, -0.273245, -0.273245, -1.90428

entry   sanman_victory_1_x_n
    .4byte  4

entry   sanman_victory_1_y
    .float  0.0, -0.443475, -0.443475, 2.323255, 1.833333, -0.399019
    .float  -0.399019, 1.214863, 1.866667, -0.004895, -0.004895, 9.880713
    .float  8.333333, 0.0, 0.0, 7.868176

entry   sanman_victory_1_y_n
    .4byte  4

entry   sanman_victory_1_z
    .float  0.0, -0.396924, -0.396924, -30.391747, 1.833333, 6.416222
    .float  6.416222, -22.468641, 1.866667, -6.325422, -6.325422, -14.437906
    .float  8.333333, -5.399961, -5.399961, -55.20611

entry   sanman_victory_1_z_n
    .4byte  4

entry   sanman_victory_1_at_x
    .float  0.0, 0.040908, 0.040908, 0.238536, 1.833333, 0.041041
    .float  0.041041, 0.323661, 1.866667, 0.000218, 0.000218, 0.295457
    .float  8.333333, 0.0, 0.0, 0.295457

entry   sanman_victory_1_at_x_n
    .4byte  4

entry   sanman_victory_1_at_y
    .float  0.0, -0.388202, -0.388202, 9.923598, 1.833333, -1.028706
    .float  -1.028706, 8.518502, 1.866667, -0.025585, -0.025585, 9.886201
    .float  8.333333, 0.0, 0.0, 7.886201

entry   sanman_victory_1_at_y_n
    .4byte  4

entry   sanman_victory_1_at_z
    .float  0.0, 0.047915, 0.047915, -2.327536, 1.833333, 0.041874
    .float  0.041874, -2.026785, 1.866667, 0.019088, 0.019088, -2.335106
    .float  8.333333, 0.0, 0.0, -2.335106

entry   sanman_victory_1_at_z_n
    .4byte  4

entry   sanman_victory_1_view_ang
    .float  0.0, 0.0, 0.0, 35.0, 1.833333, 0.0
    .float  0.0, 35.0, 1.866667, 0.0, 0.0, 35.0
    .float  8.333333, 0.0, 0.0, 35.0

entry   sanman_victory_1_view_ang_n
    .4byte  4

entry   sanman_victory_1_zang
    .float  0.0, 0.0, 0.0, 0.0, 1.833333, 0.0
    .float  0.0, 0.0, 1.866667, 0.0, 0.0, 0.0
    .float  8.333333, 0.0, 0.0, 0.0

entry   sanman_victory_1_zang_n
    .4byte  4, 0; .float  -3.936907, -3.936907, -7.589031, 2.966667, -1.872638, -1.872638
        .float  -22.761988, 3.0, -5.301863, -5.301863, 37.997257, 8.333333; .4byte  0, 0
        .float  10.581297
    .4byte  4, 0; .float  2.011827, 2.011827, 16.038567, 2.966667, 1.201262, 1.201262, 20.51775, 3.0
        .float  -0.171151, -0.171151, 0.087031, 8.333333; .4byte  0, 0; .float  8.524277
    .4byte  4, 0; .float  0.911742, 0.911742, -18.521904, 2.966667, 0.159602, 0.159602, -14.760345
        .float  3.0, -0.160177, -0.160177, -22.558153, 8.333333; .4byte  0, 0; .float  -12.736599
    .4byte  4, 0; .float  0.0, 0.0, 0.11652, 2.966667, -0.107904, -0.107904, -0.650326, 3.0
        .float  -0.23906, -0.23906, 2.691874, 8.333333; .4byte  0, 0; .float  1.595966
    .4byte  4, 0; .float  0.0, 0.0, 9.189175, 2.966667, -0.345414, -0.345414, 7.835438, 3.0, 0.0
        .float  0.0, 10.093485, 8.333333; .4byte  0, 0; .float  14.256848
    .4byte  4, 0; .float  0.0, 0.0, 0.68145, 2.966667, 0.007898, 0.007898, 0.667721, 3.0, 0.120986
        .float  0.120986, -0.305794, 8.333333; .4byte  0, 0; .float  0.729578
    .4byte  4, 0; .float  0.0, 0.0, 41.53944, 2.966667, 0.0, 0.0, 41.53944, 3.0, 0.0, 0.0, 41.53944
        .float  8.333333; .4byte  0, 0; .float  41.53944
    .4byte  4, 0; .float  0.0, 0.0, 0.0, 2.966667, 0.0, 0.0, 0.0, 3.0, 0.0, 0.0, 0.0, 8.333333
        .4byte  0, 0; .float  0.0
    .4byte  4

entry   scene_0_b_x
    .float  0.0, 0.0, 0.0, -21.294313, 4.046173, 7.596848
    .float  7.596848, 33.332886, 9.696233, -16.881868, -16.881868, -0.51292
    .float  15.37667, 1.947904, 1.947904, -27.051107, 19.993923, 0.0
    .float  0.0, -0.128308

entry   scene_0_b_x_n
    .4byte  5

entry   scene_0_b_y
    .float  0.0, 0.417024, 0.417024, 40.0, 9.756987, -1.836688
    .float  -1.836688, 14.486925, 19.963549, 0.0, 0.0, 3.333194

entry   scene_0_b_y_n
    .4byte  3

entry   scene_0_b_z
    .float  0.0, 0.0, 0.0, 50.0, 9.513973, 0.0
    .float  0.0, -39.743286, 19.872416, -0.26378, -0.26378, 20.640709

entry   scene_0_b_z_n
    .4byte  3

entry   scene_0_b_at_x
    .float  0.0, 0.0, 0.0, 0.56, 20.0, 0.0
    .float  0.0, 0.56

entry   scene_0_b_at_x_n
    .4byte  2

entry   scene_0_b_at_y
    .float  0.0, 0.0, 0.0, 9.421, 20.0, 0.0
    .float  0.0, 9.421

entry   scene_0_b_at_y_n
    .4byte  2

entry   scene_0_b_at_z
    .float  0.0, 0.0, 0.0, -0.704, 20.0, 0.0
    .float  0.0, -0.704

entry   scene_0_b_at_z_n
    .4byte  2

entry   scene_0_b_view_ang
    .float  0.0, 0.0, 0.0, 45.309, 20.0, 0.0
    .float  0.0, 57.691

entry   scene_0_b_view_ang_n
    .4byte  2

entry   scene_0_b_zang
    .float  0.0, 0.0, 0.0, 0.0, 20.0, 0.0
    .float  0.0, 0.0

entry   scene_0_b_zang_n
    .4byte  2

entry   bm_victory_0_x
    .float  0.0, 0.0, 0.0, -3.723893, 2.733333, 0.241733
    .float  0.241733, -3.570807, 8.333333, 0.0, 0.0, -1.70945

entry   bm_victory_0_x_n
    .4byte  3

entry   bm_victory_0_y
    .float  0.0, -18.194736, -18.194736, 48.87497, 2.733333, -4.63598
    .float  -4.63598, 14.14956, 8.333333, 0.0, 0.0, 10.241802

entry   bm_victory_0_y_n
    .4byte  3

entry   bm_victory_0_z
    .float  0.0, 6.59432, 6.59432, -50.44548, 2.733333, 4.024257
    .float  4.024257, -37.337673, 8.333333, 0.0, 0.0, -16.910006

entry   bm_victory_0_z_n
    .4byte  3

entry   bm_victory_0_at_x
    .float  0.0, 0.0, 0.0, -0.114517, 2.733333, -0.029125
    .float  -0.029125, -0.031117, 8.333333, 0.0, 0.0, -0.357223

entry   bm_victory_0_at_x_n
    .4byte  3

entry   bm_victory_0_at_y
    .float  0.0, 0.0, 0.0, 11.688184, 1.333333, -0.038609
    .float  -0.038609, 11.664515, 2.733333, 0.352511, 0.352511, 11.42025
    .float  8.333333, 0.0, 0.0, 14.13209

entry   bm_victory_0_at_y_n
    .4byte  4

entry   bm_victory_0_at_z
    .float  0.0, 0.0, 0.0, -4.506696, 2.733333, -0.231664
    .float  -0.231664, -4.614246, 8.333333, 0.0, 0.0, -6.437229

entry   bm_victory_0_at_z_n
    .4byte  3

entry   bm_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 6.666667, 0.0
    .float  0.0, 41.53944

entry   bm_victory_0_view_ang_n
    .4byte  2

entry   bm_victory_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 6.666667, 0.0
    .float  0.0, 0.0

entry   bm_victory_0_zang_n
    .4byte  2, 0, 0; .float  0.0, -2.16559, 3.733333, -0.056963, -0.056963, -4.687268, 3.766667
        .float  -1.287566, -1.287566, -12.213764, 8.333333; .4byte  0, 0; .float  -10.610069
    .4byte  4, 0, 0; .float  0.0, 2.800994, 3.733333, 0.023004, 0.023004, 8.739942, 3.766667
        .float  1.212693, 1.212693, 14.220704, 8.333333; .4byte  0, 0; .float  14.31833
    .4byte  4, 0, 0; .float  0.0, -29.977541, 3.733333, -0.029471, -0.029471, -27.0058, 3.766667
        .float  8.259485, 8.259485, 9.426987, 8.333333; .4byte  0, 0; .float  10.98783
    .4byte  4, 0, 0; .float  0.0, -0.58797, 3.733333, -0.150935, -0.150935, -0.320334, 3.766667
        .float  -0.169982, -0.169982, -1.15649, 8.333333; .4byte  0, 0; .float  -1.102249
    .4byte  4, 0, 0; .float  0.0, 13.990314, 3.733333, 0.001984, 0.001984, 12.787679, 3.766667
        .float  0.458572, 0.458572, 15.531388, 8.333333; .4byte  0, 0; .float  14.897109
    .4byte  4, 0, 0; .float  0.0, 19.955938, 3.733333, 0.03564, 0.03564, 19.327877, 3.766667
        .float  4.026601, 4.026601, 1.884758, 8.333333; .4byte  0, 0; .float  20.241556
    .4byte  4, 0, 0; .float  0.0, 41.53944, 2.0, -0.000216, -0.000216, 41.53944, 2.033333, -0.000285
        .float  -0.000285, 41.539, 3.766667; .4byte  0, 0; .float  41.538937
    .4byte  0x41055555, 0, 0; .float  41.539; .4byte  0x00000005; .float  0.0, 0.0, 0.0, 0.0, 2.0
        .float  0.0, 0.0, 0.0, 2.033333; .4byte  0, 0; .float  0.0
    .float  3.766667, 0.0, 0.0, 0.0, 8.333333
    .4byte  0, 0, 0, 5

entry   honey_victory_0_x
    .float  0.0, 2.817569, 2.817569, -18.941217, 8.333333, 0.0
    .float  0.0, 12.719378

entry   honey_victory_0_x_n
    .4byte  2

entry   honey_victory_0_y
    .float  0.0, 0.0, 0.0, 1.233433, 8.333333, 0.0
    .float  0.0, 7.734234

entry   honey_victory_0_y_n
    .4byte  2

entry   honey_victory_0_z
    .float  0.0, -3.306621, -3.306621, -20.301798, 8.333333, 0.0
    .float  0.0, -12.199787

entry   honey_victory_0_z_n
    .4byte  2

entry   honey_victory_0_at_x
    .float  0.0, -0.010824, -0.010824, 0.811314, 6.0, -0.01121
    .float  -0.01121, 0.72548

entry   honey_victory_0_at_x_n
    .4byte  2

entry   honey_victory_0_at_y
    .float  0.0, -1.350071, -1.350071, 7.378158, 6.0, 0.0
    .float  0.0, 3.584131

entry   honey_victory_0_at_y_n
    .4byte  2

entry   honey_victory_0_at_z
    .float  0.0, -0.022682, -0.022682, -1.269388, 6.0, 0.0
    .float  0.0, -1.697354

entry   honey_victory_0_at_z_n
    .4byte  2

entry   honey_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 34.999996, 6.0, 0.0
    .float  0.0, 34.999996

entry   honey_victory_0_view_ang_n
    .4byte  2

entry   honey_victory_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, 0.0

entry   honey_victory_0_zang_n
    .4byte  2

entry   honey_victory_1_x
    .float  0.0, 0.0, 0.0, -18.754276, 1.933333, 8.519058
    .float  8.519058, 19.173185, 3.5, -11.907363, -11.907363, 11.062427
    .float  3.533333, -0.13119, -0.13119, 0.121406, 8.333333, 0.0
    .float  0.0, 0.109499

entry   honey_victory_1_x_n
    .4byte  5

entry   honey_victory_1_y
    .float  0.0, 0.0, 0.0, 24.951136, 1.933333, -4.076778
    .float  -4.076778, 18.88198, 3.5, -2.811309, -2.811309, 10.682413
    .float  3.533333, -0.08222, -0.08222, 14.383886, 8.333333, 0.0
    .float  0.0, 13.772116

entry   honey_victory_1_y_n
    .4byte  5

entry   honey_victory_1_z
    .float  0.0, 0.0, 0.0, -25.646393, 1.933333, 11.664892
    .float  11.664892, -13.99034, 3.5, 4.119904, 4.119904, 15.180728
    .float  3.533333, -5.405797, -5.405797, -7.398494, 8.333333, 0.0
    .float  0.0, -16.336895

entry   honey_victory_1_z_n
    .4byte  5

entry   honey_victory_1_at_x
    .float  0.0, 0.0, 0.0, 0.087291, 1.933333, 0.047615
    .float  0.047615, -0.194529, 3.5, 0.000565, 0.000565, 0.253943
    .float  3.533333, -0.012273, -0.012273, 0.194624, 8.333333, 0.0
    .float  0.0, 0.194624

entry   honey_victory_1_at_x_n
    .4byte  5

entry   honey_victory_1_at_y
    .float  0.0, 0.0, 0.0, 10.339202, 1.933333, 0.238278
    .float  0.238278, 10.746117, 3.5, -0.011706, -0.011706, 11.173175
    .float  3.533333, -0.002727, -0.002727, 14.786958, 8.333333, 0.0
    .float  0.0, 14.786958

entry   honey_victory_1_at_y_n
    .4byte  5

entry   honey_victory_1_at_z
    .float  0.0, 0.0, 0.0, -0.230112, 1.933333, -0.394865
    .float  -0.394865, -0.150188, 3.5, -0.049278, -0.049278, -1.612139
    .float  3.533333, 0.021268, 0.021268, -1.509342, 8.333333, 0.0
    .float  0.0, -1.509342

entry   honey_victory_1_at_z_n
    .4byte  5

entry   honey_victory_1_view_ang
    .float  0.0, 0.0, 0.0, 34.999996, 6.333333, 0.0
    .float  0.0, 34.999996

entry   honey_victory_1_view_ang_n
    .4byte  2

entry   honey_victory_1_zang
    .float  0.0, 0.0, 0.0, 0.0, 6.333333, 0.0
    .float  0.0, 0.0

entry   honey_victory_1_zang_n
    .4byte  2

entry   honey_victory_2_x
    .float  0.0, -0.439574, -0.439574, -0.290876, 1.7, -0.438861
    .float  -0.438861, -1.213904, 1.733333, -6.208492, -6.208492, -9.453766
    .float  3.666667, 0.0, 0.0, -20.24788, 5.7, 3.083595
    .float  3.083595, -26.238737, 8.333333, 0.0, 0.0, -12.534408

entry   honey_victory_2_x_n
    .4byte  6

entry   honey_victory_2_y
    .float  0.0, 0.320906, 0.320906, 8.335785, 1.7, 0.545539
    .float  0.545539, 9.337811, 1.733333, -2.938663, -2.938663, 4.735898
    .float  3.666667, 0.0, 0.0, 0.49514, 8.333333, 0.0
    .float  0.0, 0.49514

entry   honey_victory_2_y_n
    .4byte  5

entry   honey_victory_2_z
    .float  0.0, -2.08562, -2.08562, -12.645202, 1.7, -4.039353
    .float  -4.039353, -19.268215, 1.733333, -3.988334, -3.988334, -16.595768
    .float  3.666667, 0.0, 0.0, -21.249636, 8.333333, 0.0
    .float  0.0, 27.286327

entry   honey_victory_2_z_n
    .4byte  5

entry   honey_victory_2_at_x
    .float  0.0, 0.0, 0.0, -0.31012, 1.7, 0.000116
    .float  0.000116, -0.31012, 1.733333, -0.053118, -0.053118, -0.380722
    .float  3.666667, 0.0, 0.0, -0.463892, 8.333333, 0.0
    .float  0.0, -0.463892

entry   honey_victory_2_at_x_n
    .4byte  5

entry   honey_victory_2_at_y
    .float  0.0, 0.0, 0.0, 6.520907, 1.7, -0.008826
    .float  -0.008826, 6.520907, 1.733333, 0.659499, 0.659499, 7.348986
    .float  3.666667, 0.0, 0.0, 8.324484, 8.333333, 0.0
    .float  0.0, 8.324484

entry   honey_victory_2_at_y_n
    .4byte  5

entry   honey_victory_2_at_z
    .float  0.0, 0.0, 0.0, -0.609952, 1.7, 0.001456
    .float  0.001456, -0.609952, 1.733333, 0.471837, 0.471837, -0.106241
    .float  3.666667, 0.0, 0.0, 0.487143, 8.333333, 0.0
    .float  0.0, 0.487143

entry   honey_victory_2_at_z_n
    .4byte  5

entry   honey_victory_2_view_ang
    .float  0.0, 0.0, 0.0, 34.999996, 1.7, 0.0
    .float  0.0, 34.999996, 1.733333, 0.0, 0.0, 34.999996
    .float  3.666667, 0.0, 0.0, 34.999996, 7.333333, 0.0
    .float  0.0, 34.999996

entry   honey_victory_2_view_ang_n
    .4byte  5

entry   honey_victory_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 1.7, 0.0
    .float  0.0, 0.0, 1.733333, 0.0, 0.0, 0.0
    .float  3.666667, 0.0, 0.0, 0.0, 7.333333, 0.0
    .float  0.0, 0.0

entry   honey_victory_2_zang_n
    .4byte  5, 0, 0, 0; .float  -12.744153, 1.166667; .4byte  0, 0; .float  -12.744153, 1.2
        .float  -2.096557, -2.096557, -9.664982, 3.633333; .4byte  0, 0; .float  -17.91566, 3.666667
        .float  0.120676, 0.120676, -0.058845, 9.0; .4byte  0, 0; .float  -0.735013
    .4byte  6, 0, 0, 0; .float  4.180907, 1.166667; .4byte  0, 0; .float  4.180907, 1.2, 6.863122
        .float  6.863122, 19.23254, 3.633333; .4byte  0, 0; .float  21.10994, 3.666667, -0.102253
        .float  -0.102253, 7.338165, 9.0; .4byte  0, 0; .float  15.179081
    .4byte  6, 0, 0, 0; .float  -31.6214, 1.166667; .4byte  0, 0; .float  -31.6214, 1.2, 17.604198
        .float  17.604198, -1.613725, 3.633333; .4byte  0, 0; .float  11.802291, 3.666667, -0.012673
        .float  -0.012673, -22.317337, 9.0; .4byte  0, 0; .float  -14.602028
    .4byte  6, 0, 0, 0; .float  1.631449, 1.166667; .4byte  0, 0; .float  1.631449, 1.2, -0.000304
        .float  -0.000304, -0.950033, 3.633333; .4byte  0, 0; .float  -0.949982, 3.666667, 0.925056
        .float  0.925056, 0.957763, 9.0; .4byte  0, 0; .float  4.879561
    .4byte  6, 0, 0, 0; .float  12.016765, 1.166667; .4byte  0, 0; .float  12.016765, 1.2, 0.017226
        .float  0.017226, 14.54735, 3.633333; .4byte  0, 0; .float  14.567774, 3.666667, 0.189955
        .float  0.189955, 11.440543, 9.0; .4byte  0, 0; .float  16.715897
    .4byte  6, 0, 0, 0; .float  -12.377527, 1.166667; .4byte  0, 0; .float  -12.377527, 1.2
        .float  -0.021971, -0.021971, -16.152473, 3.633333; .4byte  0, 0; .float  -16.143396, 3.666667
        .float  0.059033, 0.059033, -8.141756, 9.0; .4byte  0, 0; .float  -9.379852
    .4byte  6, 0, 0, 0; .float  41.53944, 1.166667; .4byte  0, 0; .float  41.53944, 1.2, 0.0, 0.0
        .float  41.53944, 3.633333; .4byte  0, 0; .float  41.53944, 3.666667, 0.0, 0.0, 41.53944, 9.0
        .4byte  0, 0; .float  41.53944
    .4byte  6, 0, 0, 0; .float  0.0, 1.166667; .4byte  0, 0; .float  0.0, 1.2, 0.0, 0.0, 0.0
        .float  3.633333; .4byte  0, 0; .float  0.0, 3.666667, 0.0, 0.0, 0.0, 9.0; .4byte  0, 0
        .float  0.0
    .4byte  6

entry   picky_victory_2_x
    .float  0.0, 0.026345, 0.026345, -27.104412, 4.5, 0.164149
    .float  0.164149, -26.638226, 4.533333, -3.907897, -3.907897, 8.63995
    .float  8.333333, 0.0, 0.0, 3.604386

entry   picky_victory_2_x_n
    .4byte  4

entry   picky_victory_2_y
    .float  0.0, 0.664557, 0.664557, 0.720754, 4.5, 0.68142
    .float  0.68142, 3.941711, 4.533333, -16.981697, -16.981697, 27.989964
    .float  8.333333, 0.0, 0.0, 8.70119

entry   picky_victory_2_y_n
    .4byte  4

entry   picky_victory_2_z
    .float  0.0, -3.848343, -3.848343, 4.932671, 4.5, -3.51087
    .float  -3.51087, -13.914879, 4.533333, 6.616171, 6.616171, -10.498731
    .float  8.333333, 0.0, 0.0, -3.283175

entry   picky_victory_2_z_n
    .4byte  4

entry   picky_victory_2_at_x
    .float  0.0, 0.0, 0.0, 1.280039, 4.5, -0.029535
    .float  -0.029535, 1.265785, 4.533333, -0.224094, -0.224094, 2.802647
    .float  8.333333, 0.0, 0.0, 2.127585

entry   picky_victory_2_at_x_n
    .4byte  4

entry   picky_victory_2_at_y
    .float  0.0, -0.404608, -0.404608, 9.986461, 4.5, -0.560103
    .float  -0.560103, 7.486328, 4.533333, -1.724983, -1.724983, 6.617895
    .float  8.333333, 0.0, 0.0, 3.776409

entry   picky_victory_2_at_y_n
    .4byte  4

entry   picky_victory_2_at_z
    .float  0.0, 0.276, 0.276, -2.766205, 4.5, 0.195767
    .float  0.195767, -1.281395, 4.533333, 4.809865, 4.809865, -3.766787
    .float  8.333333, 0.0, 0.0, 1.652598

entry   picky_victory_2_at_z_n
    .4byte  4

entry   picky_victory_2_view_ang
    .float  0.0, 0.0, 0.0, 41.0, 4.5, 0.0
    .float  0.0, 41.0, 4.533333, 0.0, 0.0, 41.0
    .float  6.0, 0.0, 0.0, 41.0

entry   picky_victory_2_view_ang_n
    .4byte  4

entry   picky_victory_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 4.5, 0.0
    .float  0.0, 0.0, 4.533333, 0.0, 0.0, 0.0
    .float  6.0, 0.0, 0.0, 0.0

entry   picky_victory_2_zang_n
    .4byte  4

entry   emi_victory_0_x
    .float  0.0, 0.576614, 0.576614, 0.183197, 2.666667, -0.379047
    .float  -0.379047, 1.702405, 2.7, -0.18771, -0.18771, -17.72282
    .float  8.333333, 0.0, 0.0, -12.164515

entry   emi_victory_0_x_n
    .4byte  4

entry   emi_victory_0_y
    .float  0.0, 2.365705, 2.365705, 17.607983, 2.666667, 0.007959
    .float  0.007959, 27.90514, 2.7, 0.222173, 0.222173, 15.30457
    .float  8.333333, 0.0, 0.0, 7.212955

entry   emi_victory_0_y_n
    .4byte  4

entry   emi_victory_0_z
    .float  0.0, -0.337366, -0.337366, -3.644194, 2.666667, 0.089597
    .float  0.089597, -7.954323, 2.7, 0.063458, 0.063458, -12.457
    .float  8.333333, 0.0, 0.0, 5.068386

entry   emi_victory_0_z_n
    .4byte  4

entry   emi_victory_0_at_x
    .float  0.0, -0.02295, -0.02295, -0.138455, 2.666667, 0.023737
    .float  0.023737, -0.282181, 2.7, -0.030582, -0.030582, -0.949198
    .float  8.333333, 0.0, 0.0, -3.773209

entry   emi_victory_0_at_x_n
    .4byte  4

entry   emi_victory_0_at_y
    .float  0.0, -4.646717, -4.646717, 15.713243, 0.666022, 1.11487
    .float  1.11487, 15.254434, 2.666667, -0.225329, -0.225329, 17.42135
    .float  2.7, 0.023714, 0.023714, 2.9956, 8.333333, 0.0
    .float  0.0, 2.674946

entry   emi_victory_0_at_y_n
    .4byte  5

entry   emi_victory_0_at_z
    .float  0.0, -1.42798, -1.42798, 0.61776, 2.666667, 0.053127
    .float  0.053127, 3.248748, 2.7, -0.185566, -0.185566, 13.445
    .float  8.333333, 0.0, 0.0, 15.346595

entry   emi_victory_0_at_z_n
    .4byte  4

entry   emi_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 34.999996, 2.666667, 0.0
    .float  0.0, 34.999996, 2.7, 0.0, 0.0, 34.999996
    .float  6.0, 0.0, 0.0, 34.999996

entry   emi_victory_0_view_ang_n
    .4byte  4

entry   emi_victory_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 2.666667, 0.0
    .float  0.0, 0.0, 2.7, 0.0, 0.0, 0.0
    .float  6.0, 0.0, 0.0, 0.0

entry   emi_victory_0_zang_n
    .4byte  4

entry   emi_victory_2_x
    .float  0.0, 8.191104, 8.191104, -21.28245, 2.666667, 22.22549
    .float  22.22549, 26.236076, 2.7, 1.124572, 1.124572, -2.864954
    .float  8.333333, 0.0, 0.0, 2.790924

entry   emi_victory_2_x_n
    .4byte  4

entry   emi_victory_2_y
    .float  0.0, 0.0, 0.0, 6.743352, 2.666667, 0.479418
    .float  0.479418, 6.552268, 2.7, 1.446641, 1.446641, 3.524168
    .float  8.333333, 0.0, 0.0, 10.979456

entry   emi_victory_2_y_n
    .4byte  4

entry   emi_victory_2_z
    .float  0.0, -0.812005, -0.812005, -35.258503, 2.666667, 17.696535
    .float  17.696535, -27.869204, 2.7, 1.214767, 1.214767, -44.60566
    .float  8.333333, 0.0, 0.0, -25.393536

entry   emi_victory_2_z_n
    .4byte  4

entry   emi_victory_2_at_x
    .float  0.0, 0.0, 0.0, 0.956905, 2.666667, 0.036074
    .float  0.036074, 1.010339, 2.7, 0.326066, 0.326066, 0.869577
    .float  8.333333, 0.0, 0.0, 2.254878

entry   emi_victory_2_at_x_n
    .4byte  4

entry   emi_victory_2_at_y
    .float  0.0, 0.0, 0.0, 11.6166, 2.666667, 0.0
    .float  0.0, 10.855055, 2.7, 0.025418, 0.025418, 7.337763
    .float  8.333333, 0.0, 0.0, 10.798743

entry   emi_victory_2_at_y_n
    .4byte  4

entry   emi_victory_2_at_z
    .float  0.0, 0.0, 0.0, -2.862247, 2.666667, 0.129089
    .float  0.129089, -2.784389, 2.7, -3.669254, -3.669254, -2.356987
    .float  8.333333, 0.0, 0.0, -16.226082

entry   emi_victory_2_at_z_n
    .4byte  4

entry   emi_victory_2_view_ang
    .float  0.0, 0.0, 0.0, 34.999996, 2.666667, 0.0
    .float  0.0, 34.999996, 2.7, 0.0, 0.0, 34.999996
    .float  6.666667, 0.0, 0.0, 34.999996

entry   emi_victory_2_view_ang_n
    .4byte  4

entry   emi_victory_2_zang
    .float  0.0, 0.0, 0.0, 0.0, 2.666667, 0.0
    .float  0.0, 0.0, 2.7, 0.0, 0.0, 0.0
    .float  6.666667, 0.0, 0.0, 0.0

entry   emi_victory_2_zang_n
    .4byte  4

entry   picky_opening_0_x
    .float  0.0, 18.104134, 18.104134, -27.484901, 4.399994, -0.024614
    .float  -0.024614, 0.005245, 4.433333, -0.115601, -0.115601, 10.48381
    .float  7.034571, -9.797573, -9.797573, 14.883822, 8.5, 0.0
    .float  0.0, 9.870761

entry   picky_opening_0_x_n
    .4byte  5

entry   picky_opening_0_y
    .float  0.0, 0.0, 0.0, 2.856577, 4.399407, -0.083196
    .float  -0.083196, 11.36421, 4.432559, 0.08963, 0.08963, 1.360599
    .float  8.5, 0.0, 0.0, 12.008298

entry   picky_opening_0_y_n
    .4byte  4

entry   picky_opening_0_z
    .float  0.0, -12.933179, -12.933179, -3.135229, 4.398186, -0.049306
    .float  -0.049306, -20.592075, 4.433333, 0.385343, 0.385343, 21.20547
    .float  6.970411, -17.690063, -17.690063, 13.096339, 8.5, 0.0
    .float  0.0, -4.294301

entry   picky_opening_0_z_n
    .4byte  5

entry   picky_opening_0_at_x
    .float  0.0, 0.0, 0.0, 0.0, 8.5, 0.0
    .float  0.0, -0.064931

entry   picky_opening_0_at_x_n
    .4byte  2

entry   picky_opening_0_at_y
    .float  0.0, 0.0, 0.0, 11.086335, 4.4, 0.119331
    .float  0.119331, 8.947754, 8.5, 0.0, 0.0, 12.100653

entry   picky_opening_0_at_y_n
    .4byte  3

entry   picky_opening_0_at_z
    .float  0.0, 0.0, 0.0, -1.937888, 8.5, 0.0
    .float  0.0, -2.650845

entry   picky_opening_0_at_z_n
    .4byte  2

entry   picky_opening_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   picky_opening_0_view_ang_n
    .4byte  1

entry   picky_opening_0_zang
    .space  16

entry   picky_opening_0_zang_n
    .4byte  1

entry   emi_opening_0_x
    .float  0.0, 1.207523, 1.207523, 16.373344, 5.4, -4.739885
    .float  -4.739885, 10.974744, 6.0, 0.0, 0.0, 8.990526

entry   emi_opening_0_x_n
    .4byte  3

entry   emi_opening_0_y
    .float  0.0, 0.0, 0.0, 15.097981, 6.0, 0.0
    .float  0.0, 13.016173

entry   emi_opening_0_y_n
    .4byte  2

entry   emi_opening_0_z
    .float  0.0, 0.0, 0.0, 22.096277, 5.233333, -13.614182
    .float  -13.614182, -1.523936, 6.0, 0.0, 0.0, -9.681697

entry   emi_opening_0_z_n
    .4byte  3

entry   emi_opening_0_at_x
    .float  0.0, 0.0, 0.0, -5.800351, 6.0, 0.0
    .float  0.0, -0.004507

entry   emi_opening_0_at_x_n
    .4byte  2

entry   emi_opening_0_at_y
    .float  0.0, 0.0, 0.0, 12.242255, 6.0, 0.0
    .float  0.0, 11.74892

entry   emi_opening_0_at_y_n
    .4byte  2

entry   emi_opening_0_at_z
    .float  0.0, -3.335378, -3.335378, 14.361748, 3.833333, -2.491892
    .float  -2.491892, 0.010426, 6.0, 0.0, 0.0, -2.000112

entry   emi_opening_0_at_z_n
    .4byte  3

entry   emi_opening_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   emi_opening_0_view_ang_n
    .4byte  1

entry   emi_opening_0_zang
    .space  16

entry   emi_opening_0_zang_n
    .4byte  1

entry   emi_opening_1_x
    .float  0.0, 0.0, 0.0, 35.285423, 5.033333, -3.46253
    .float  -3.46253, 16.23037, 7.333333, 0.0, 0.0, 9.893545

entry   emi_opening_1_x_n
    .4byte  3

entry   emi_opening_1_y
    .float  0.0, 0.0, 0.0, 24.313175, 5.033333, -1.46235
    .float  -1.46235, 15.759593, 7.333333, 0.0, 0.0, 13.589273

entry   emi_opening_1_y_n
    .4byte  3

entry   emi_opening_1_z
    .float  0.0, 0.0, 0.0, 9.366282, 5.033333, -2.090564
    .float  -2.090564, -3.925253, 7.333333, 0.0, 0.0, -5.964525

entry   emi_opening_1_z_n
    .4byte  3

entry   emi_opening_1_at_x
    .float  0.0, 0.0, 0.0, -1.636027, 7.333333, 0.0
    .float  0.0, -1.604555

entry   emi_opening_1_at_x_n
    .4byte  2

entry   emi_opening_1_at_y
    .float  0.0, 0.0, 0.0, 12.916911, 7.333333, 0.0
    .float  0.0, 11.768915

entry   emi_opening_1_at_y_n
    .4byte  2

entry   emi_opening_1_at_z
    .float  0.0, 0.0, 0.0, 3.086778, 7.333333, 0.0
    .float  0.0, -1.8653

entry   emi_opening_1_at_z_n
    .4byte  2

entry   emi_opening_1_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   emi_opening_1_view_ang_n
    .4byte  1

entry   emi_opening_1_zang
    .space  16

entry   emi_opening_1_zang_n
    .4byte  1

entry   charlie_opening_0_x
    .float  0.033333, 0.0, 0.0, 6.67383, 3.673183, 0.0
    .float  0.0, 24.742727, 6.0, 0.0, 0.0, 14.698811

entry   charlie_opening_0_x_n
    .4byte  3

entry   charlie_opening_0_y
    .float  0.033333, 0.0, 0.0, 37.710724, 6.0, 0.0
    .float  0.0, 11.969625

entry   charlie_opening_0_y_n
    .4byte  2

entry   charlie_opening_0_z
    .float  0.033333, 0.0, 0.0, -13.069427, 3.712665, 7.112892
    .float  7.112892, -23.99373, 6.0, 0.0, 0.0, -12.486221

entry   charlie_opening_0_z_n
    .4byte  3

entry   charlie_opening_0_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 6.00466, 0.0
    .float  0.0, 0.007906

entry   charlie_opening_0_at_x_n
    .4byte  2

entry   charlie_opening_0_at_y
    .float  0.033333, 0.0, 0.0, 10.000002, 6.014193, 0.0
    .float  0.0, 11.286939

entry   charlie_opening_0_at_y_n
    .4byte  2

entry   charlie_opening_0_at_z
    .float  0.033333, 0.0, 0.0, 15.750164, 1.3, -3.45026
    .float  -3.45026, 4.895725, 6.0118, 0.0, 0.0, -4.337695

entry   charlie_opening_0_at_z_n
    .4byte  3

entry   charlie_opening_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   charlie_opening_0_view_ang_n
    .4byte  1

entry   charlie_opening_0_zang
    .space  16

entry   charlie_opening_0_zang_n
    .4byte  1

entry   charlie_victory_0_x
    .float  0.033333, 0.0, 0.0, -15.06035, 1.433333, 0.411427
    .float  0.411427, -9.312903, 1.466667, -9.857324, -9.857324, 30.803738
    .float  3.3, 0.017913, 0.017913, 25.158401, 3.333333, -0.050542
    .float  -0.050542, -17.437796, 5.433333, 5.922934, 5.922934, 4.73293
    .float  8.033334, 0.0, 0.0, 10.400001

entry   charlie_victory_0_x_n
    .4byte  7

entry   charlie_victory_0_y
    .float  0.033333, 0.0, 0.0, 59.161877, 1.433333, -0.096186
    .float  -0.096186, 10.026688, 1.466667, 6.011845, 6.011845, 6.642118
    .float  3.3, 0.423869, 0.423869, 9.269607, 3.333333, 0.129064
    .float  0.129064, 2.078376, 5.4, 3.208205, 3.208205, 14.15
    .float  8.0, 0.0, 0.0, 17.050001

entry   charlie_victory_0_y_n
    .4byte  7

entry   charlie_victory_0_z
    .float  0.033333, 0.0, 0.0, -30.629429, 1.433333, 0.22481
    .float  0.22481, -21.174362, 1.466667, -5.390538, -5.390538, 23.920025
    .float  3.3, 0.128637, 0.128637, 18.090075, 3.333333, 0.128068
    .float  0.128068, -23.160408, 5.433333, 2.92723, 2.92723, -13.206893
    .float  8.0, 0.0, 0.0, -9.5

entry   charlie_victory_0_z_n
    .4byte  7

entry   charlie_victory_0_at_x
    .float  0.033333, 0.0, 0.0, -0.225663, 1.433333, 0.061764
    .float  0.061764, -0.14147, 1.466667, 0.172271, 0.172271, -0.137134
    .float  3.3, 0.172534, 0.172534, 0.180102, 3.333333, 0.359101
    .float  0.359101, 0.184928, 5.433333, 0.132593, 0.132593, 0.946184
    .float  8.0, 0.0, 0.0, 0.803696

entry   charlie_victory_0_at_x_n
    .4byte  7

entry   charlie_victory_0_at_y
    .float  0.033333, 0.0, 0.0, 8.992099, 1.433333, 2.09452
    .float  2.09452, 9.494829, 1.466667, 2.099294, 2.099294, 11.994245
    .float  3.3, -0.36804, -0.36804, 13.413511, 3.333333, 0.724005
    .float  0.724005, 11.307236, 5.433333, 0.821003, 0.821003, 14.958055
    .float  8.0, 0.0, 0.0, 15.138582

entry   charlie_victory_0_at_y_n
    .4byte  7

entry   charlie_victory_0_at_z
    .float  0.033333, 0.0, 0.0, -1.672518, 1.433333, 0.018549
    .float  0.018549, -1.647233, 1.466667, 0.051737, 0.051737, -1.64593
    .float  3.3, 0.051816, 0.051816, -1.550656, 3.333333, 0.187587
    .float  0.187587, -1.549207, 5.433333, 0.039821, 0.039821, -1.150469
    .float  8.0, 0.0, 0.0, -1.363375

entry   charlie_victory_0_at_z_n
    .4byte  7

entry   charlie_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   charlie_victory_0_view_ang_n
    .4byte  1

entry   charlie_victory_0_zang
    .space  16

entry   charlie_victory_0_zang_n
    .4byte  1

entry   picky_opening_2_x
    .float  0.0, 0.0, 0.0, 21.16811, 4.938406, -5.441283
    .float  -5.441283, 17.469097, 6.0, -2.810178, -2.810178, 8.394042

entry   picky_opening_2_x_n
    .4byte  3

entry   picky_opening_2_y
    .float  0.0, 0.0, 0.0, 12.363164, 6.0, 0.0
    .float  0.0, 13.307645

entry   picky_opening_2_y_n
    .4byte  2

entry   picky_opening_2_z
    .float  0.0, 0.0, 0.0, 19.141418, 6.0, 0.0
    .float  0.0, -5.419819

entry   picky_opening_2_z_n
    .4byte  2

entry   picky_opening_2_at_x
    .float  0.0, 0.2688, 0.2688, -6.652949, 4.168478, 4.553727
    .float  4.553727, -1.93148, 6.0, 0.0, 0.0, -0.425348

entry   picky_opening_2_at_x_n
    .4byte  3

entry   picky_opening_2_at_y
    .float  0.0, 0.0, 0.0, 9.574722, 6.0, 0.0
    .float  0.0, 12.187312

entry   picky_opening_2_at_y_n
    .4byte  2

entry   picky_opening_2_at_z
    .float  0.0, -3.404755, -3.404755, 17.904922, 2.972826, -0.280562
    .float  -0.280562, 11.719861, 3.67029, -3.621674, -3.621674, 10.924005
    .float  6.0, 0.0, 0.0, -2.105239

entry   picky_opening_2_at_z_n
    .4byte  4

entry   picky_opening_2_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   picky_opening_2_view_ang_n
    .4byte  1

entry   picky_opening_2_zang
    .space  16

entry   picky_opening_2_zang_n
    .4byte  1, 0, 0, 0
    .float  -3.072289, 3.0, 0.0, 0.0, -3.081656, 6.0
    .float  0.673537, 0.673537, 12.812675, 7.333333, 0.0, 0.0
    .float  11.158733
    .4byte  4
    .float  0.033333, 12.522623, 12.522623, 1.686644, 2.1, 2.324693
    .float  2.324693, 13.382175, 7.333333, 0.0, 0.0, 16.813482
    .4byte  3, 0
    .float  -6.492897, -6.492897, -19.725292, 4.966667, 8.888993, 8.888993
    .float  -18.299643, 7.333333, 0.0, 0.0, -12.028502
    .4byte  3, 0, 0, 0, 0, 0x40EAAAAA, 0, 0
    .4byte  0, 2
    .float  0.033333, 0.0, 0.0, 11.623607, 7.333333, 0.0
    .float  0.0, 12.891933
    .4byte  2, 0, 0, 0
    .float  -4.051717, 7.333333, 0.0, 0.0, -0.655425
    .4byte  2, 0, 0, 0, 0x42340000, 1, 0, 0
    .4byte  0, 0, 1

entry   jane_opening_2_x
    .float  0.0, 0.0, 0.0, 0.008219, 5.1, 2.166681
    .float  2.166681, 5.600663, 6.0, 0.0, 0.0, 13.008302

entry   jane_opening_2_x_n
    .4byte  3

entry   jane_opening_2_y
    .float  0.0, 0.0, 0.0, 9.341997, 5.1, 0.472646
    .float  0.472646, 13.210254, 6.0, 0.0, 0.0, 12.177876

entry   jane_opening_2_y_n
    .4byte  3

entry   jane_opening_2_z
    .float  0.0, -1.229711, -1.229711, -17.25877, 3.326087, -1.732611
    .float  -1.732611, -18.71438, 5.63587, 13.061221, 13.061221, -17.615803
    .float  6.0, 0.0, 0.0, -10.167274

entry   jane_opening_2_z_n
    .4byte  4

entry   jane_opening_2_at_x
    .float  0.0, 0.0, 0.0, 0.0, 6.0, 0.0
    .float  0.0, -0.001153

entry   jane_opening_2_at_x_n
    .4byte  2

entry   jane_opening_2_at_y
    .float  0.0, 4.436045, 4.436045, 6.534297, 0.98913, 1.626656
    .float  1.626656, 9.896184, 6.0, 0.0, 0.0, 12.498906

entry   jane_opening_2_at_y_n
    .4byte  3

entry   jane_opening_2_at_z
    .float  0.0, 0.0, 0.0, 9.497029, 1.533333, -2.463221
    .float  -2.463221, 9.406919, 4.856979, -2.703674, -2.703674, -2.466785
    .float  6.0, 0.910143, 0.910143, -1.908417

entry   jane_opening_2_at_z_n
    .4byte  4

entry   jane_opening_2_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   jane_opening_2_view_ang_n
    .4byte  1

entry   jane_opening_2_zang
    .space  16

entry   jane_opening_2_zang_n
    .4byte  1

entry   tokio_opening_0_x
    .float  0.009788, 0.651588, 0.651588, -4.462158, 3.07724, 2.390288
    .float  2.390288, 15.180779, 6.0, 0.0, 0.0, 9.856174

entry   tokio_opening_0_x_n
    .4byte  3

entry   tokio_opening_0_y
    .float  0.055064, 0.0, 0.0, 20.1533, 6.0, 0.0
    .float  0.0, 12.675627

entry   tokio_opening_0_y_n
    .4byte  2

entry   tokio_opening_0_z
    .float  0.019116, 1.236925, 1.236925, -26.493677, 6.0, 0.0
    .float  0.0, -5.86853

entry   tokio_opening_0_z_n
    .4byte  2

entry   tokio_opening_0_at_x
    .float  0.0, 0.0, 0.0, 0.088946, 6.0, 0.0
    .float  0.0, 0.088946

entry   tokio_opening_0_at_x_n
    .4byte  2

entry   tokio_opening_0_at_y
    .float  0.0, 0.0, 0.0, 11.099284, 4.068841, 0.324979
    .float  0.324979, 11.475034, 6.0, 0.0, 0.0, 13.049156

entry   tokio_opening_0_at_y_n
    .4byte  3

entry   tokio_opening_0_at_z
    .float  0.0, 0.155553, 0.155553, -5.603611, 5.54529, 2.04162
    .float  2.04162, -1.899096, 6.0, 0.0, 0.0, -1.602948

entry   tokio_opening_0_at_z_n
    .4byte  3

entry   tokio_opening_0_view_ang
    .float  6.0, 0.0, 0.0, 41.53944

entry   tokio_opening_0_view_ang_n
    .4byte  1

entry   tokio_opening_0_zang
    .float  6.0, 0.0, 0.0, 0.0

entry   tokio_opening_0_zang_n
    .4byte  1

entry   tokio_opening_2_x
    .float  0.733333, 0.0, 0.0, 16.605043, 6.166667, 0.0
    .float  0.0, 11.999264

entry   tokio_opening_2_x_n
    .4byte  2

entry   tokio_opening_2_y
    .float  0.733333, 0.0, 0.0, 19.458086, 6.166667, 0.0
    .float  0.0, 13.864921

entry   tokio_opening_2_y_n
    .4byte  2

entry   tokio_opening_2_z
    .float  0.733333, 0.0, 0.0, -18.265385, 6.166667, 0.0
    .float  0.0, -6.112072

entry   tokio_opening_2_z_n
    .4byte  2

entry   tokio_opening_2_at_x
    .float  0.0, 0.0, 0.0, 0.0, 6.166667, 0.0
    .float  0.0, 0.0

entry   tokio_opening_2_at_x_n
    .4byte  2

entry   tokio_opening_2_at_y
    .float  -0.007448, 0.0, 0.0, 10.487906, 4.638033, 0.327503
    .float  0.327503, 12.800345, 6.166667, 0.0, 0.0, 12.509946

entry   tokio_opening_2_at_y_n
    .4byte  3

entry   tokio_opening_2_at_z
    .float  0.0, 0.0, 0.0, -1.222657, 0.733333, -0.010312
    .float  -0.010312, -4.440769, 6.166667, 0.0, 0.0, -1.286251

entry   tokio_opening_2_at_z_n
    .4byte  3

entry   tokio_opening_2_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   tokio_opening_2_view_ang_n
    .4byte  1

entry   tokio_opening_2_zang
    .space  16

entry   tokio_opening_2_zang_n
    .4byte  1

entry   emi_victory_1_x
    .float  0.0, 0.0, 0.0, 28.492214, 4.8, -2.345475
    .float  -2.345475, 23.19888, 4.833333, 0.0, 0.0, 6.632481
    .float  9.666667, 0.0, 0.0, 6.632481

entry   emi_victory_1_x_n
    .4byte  4

entry   emi_victory_1_y
    .float  0.0, 0.0, 0.0, 9.49857, 4.8, -0.139251
    .float  -0.139251, 9.71461, 4.833333, 0.0, 0.0, 3.546213
    .float  9.666667, 0.0, 0.0, 3.546213

entry   emi_victory_1_y_n
    .4byte  4

entry   emi_victory_1_z
    .float  0.0, -3.622391, -3.622391, 5.469246, 4.8, -7.361116
    .float  -7.361116, -22.391449, 4.833333, 0.0, 0.0, -32.70992
    .float  9.666667, 0.0, 0.0, -32.70992

entry   emi_victory_1_z_n
    .4byte  4

entry   emi_victory_1_at_x
    .float  0.0, 0.0, 0.0, 0.824765, 4.8, -0.010292
    .float  -0.010292, 0.890427, 4.833333, 0.0, 0.0, 1.947576
    .float  9.666667, 0.0, 0.0, 1.947576

entry   emi_victory_1_at_x_n
    .4byte  4

entry   emi_victory_1_at_y
    .float  0.0, 0.0, 0.0, 8.942369, 4.8, -0.03407
    .float  -0.03407, 8.790262, 4.833333, 0.0, 0.0, 3.354395
    .float  9.666667, 0.0, 0.0, 3.354395

entry   emi_victory_1_at_y_n
    .4byte  4

entry   emi_victory_1_at_z
    .float  0.0, 0.0, 0.0, -0.358801, 4.8, -0.187695
    .float  -0.187695, -0.656006, 4.833333, 0.0, 0.0, -13.432812
    .float  9.666667, 0.0, 0.0, -13.432812

entry   emi_victory_1_at_z_n
    .4byte  4

entry   emi_victory_1_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 4.8, 0.0
    .float  0.0, 41.53944, 4.833333, 0.0, 0.0, 41.53944
    .float  9.666667, 0.0, 0.0, 41.53944

entry   emi_victory_1_view_ang_n
    .4byte  4

entry   emi_victory_1_zang
    .float  0.0, 0.0, 0.0, 0.0, 4.8, 0.0
    .float  0.0, 0.0, 4.833333, 0.0, 0.0, 0.0
    .float  9.666667, 0.0, 0.0, 0.0

entry   emi_victory_1_zang_n
    .4byte  4

entry   tokio_opening_1_x
    .float  0.0, 0.0, 0.0, 15.064126, 2.133333, -1.618381
    .float  -1.618381, 15.064126, 6.0, 0.0, 0.0, 5.35384

entry   tokio_opening_1_x_n
    .4byte  3

entry   tokio_opening_1_y
    .float  0.0, 0.0, 0.0, 39.400158, 2.133333, -4.825182
    .float  -4.825182, 39.400158, 6.0, 0.0, 0.0, 10.449067

entry   tokio_opening_1_y_n
    .4byte  3

entry   tokio_opening_1_z
    .float  0.0, 0.0, 0.0, -29.311739, 2.133333, 2.80472
    .float  2.80472, -29.311739, 6.0, 0.0, 0.0, -12.483419

entry   tokio_opening_1_z_n
    .4byte  3

entry   tokio_opening_1_at_x
    .float  0.0, 0.0, 0.0, -1.161583, 2.133333, 0.137706
    .float  0.137706, 1.431695, 6.0, 0.0, 0.0, -0.335349

entry   tokio_opening_1_at_x_n
    .4byte  3

entry   tokio_opening_1_at_y
    .float  0.0, 0.0, 0.0, 10.466863, 2.133333, 0.318191
    .float  0.318191, 8.512934, 6.0, 0.0, 0.0, 12.37601

entry   tokio_opening_1_at_y_n
    .4byte  3

entry   tokio_opening_1_at_z
    .float  0.0, 0.0, 0.0, 5.153402, 2.133333, -0.949717
    .float  -0.949717, -11.992333, 6.0, 0.0, 0.0, -0.544897

entry   tokio_opening_1_at_z_n
    .4byte  3

entry   tokio_opening_1_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   tokio_opening_1_view_ang_n
    .4byte  1

entry   tokio_opening_1_zang
    .space  16

entry   tokio_opening_1_zang_n
    .4byte  1

entry   bahn_opening_0_x
    .float  0.0, 0.0, 0.0, -8.556915, 6.0, 0.0
    .float  0.0, 7.622356

entry   bahn_opening_0_x_n
    .4byte  2

entry   bahn_opening_0_y
    .float  0.0, 0.0, 0.0, 5.252797, 6.0, 0.0
    .float  0.0, 12.781101

entry   bahn_opening_0_y_n
    .4byte  2

entry   bahn_opening_0_z
    .float  0.010869, 0.0, 0.0, -24.78681, 2.46558, 0.0
    .float  0.0, -24.738964, 4.781117, 4.390058, 4.390058, -5.049667
    .float  6.0, 0.0, 0.0, -3.557253

entry   bahn_opening_0_z_n
    .4byte  4

entry   bahn_opening_0_at_x
    .float  0.0, 0.0, 0.0, 0.042875, 6.0, 0.0
    .float  0.0, -0.779049

entry   bahn_opening_0_at_x_n
    .4byte  2

entry   bahn_opening_0_at_y
    .float  0.0, 0.0, 0.0, 10.310411, 2.466667, 0.422977
    .float  0.422977, 9.32602, 6.0, 0.0, 0.0, 12.848271

entry   bahn_opening_0_at_y_n
    .4byte  3

entry   bahn_opening_0_at_z
    .float  0.0, 0.0, 0.0, -0.927313, 2.447464, 1.359205
    .float  1.359205, 4.162824, 4.938406, -4.820726, -4.820726, 2.176022
    .float  6.0, 0.0, 0.0, -1.888999

entry   bahn_opening_0_at_z_n
    .4byte  4

entry   bahn_opening_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   bahn_opening_0_view_ang_n
    .4byte  1

entry   bahn_opening_0_zang
    .space  16

entry   bahn_opening_0_zang_n
    .4byte  1

entry   bahn_opening_1_x
    .float  0.0, 0.321338, 0.321338, -12.861917, 2.023401, 7.439568
    .float  7.439568, -2.835881, 7.333333, 0.0, 0.0, 8.900239

entry   bahn_opening_1_x_n
    .4byte  3

entry   bahn_opening_1_y
    .float  0.0, 0.0, 0.0, 0.831407, 7.333333, 0.0
    .float  0.0, 11.360963

entry   bahn_opening_1_y_n
    .4byte  2

entry   bahn_opening_1_z
    .float  -0.006607, -0.212695, -0.212695, -40.31161, 2.245018, 0.821914
    .float  0.821914, -20.704885, 4.01795, 8.321928, 8.321928, -15.131067
    .float  7.333333, 0.0, 0.0, -6.987178

entry   bahn_opening_1_z_n
    .4byte  4

entry   bahn_opening_1_at_x
    .float  0.0, 0.0, 0.0, -0.272732, 2.066667, -0.126509
    .float  -0.126509, 0.124497, 7.333333, 0.0, 0.0, -1.200467

entry   bahn_opening_1_at_x_n
    .4byte  3

entry   bahn_opening_1_at_y
    .float  0.0, 0.0, 0.0, 9.309045, 2.238527, 0.288328
    .float  0.288328, 4.978354, 4.674114, 1.479611, 1.479611, 11.464587
    .float  7.333333, 0.0, 0.0, 12.516686

entry   bahn_opening_1_at_y_n
    .4byte  4

entry   bahn_opening_1_at_z
    .float  0.0, -0.125635, -0.125635, -3.121065, 7.342189, 0.0
    .float  0.0, -4.470097

entry   bahn_opening_1_at_z_n
    .4byte  2

entry   bahn_opening_1_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   bahn_opening_1_view_ang_n
    .4byte  1

entry   bahn_opening_1_zang
    .space  16

entry   bahn_opening_1_zang_n
    .4byte  1

entry   bahn_opening_2_x
    .float  0.0, 0.0, 0.0, -17.339148, 2.2, 6.643846
    .float  6.643846, -0.220423, 6.0, 0.0, 0.0, 7.910447

entry   bahn_opening_2_x_n
    .4byte  3

entry   bahn_opening_2_y
    .float  0.0, 0.0, 0.0, 17.534874, 6.0, 0.0
    .float  0.0, 12.568214

entry   bahn_opening_2_y_n
    .4byte  2

entry   bahn_opening_2_z
    .float  0.0, 0.0, 0.0, -0.21802, 2.2, -1.424495
    .float  -1.424495, -15.546437, 3.8, 3.429221, 3.429221, -14.813326
    .float  6.0, 0.0, 0.0, -6.629176

entry   bahn_opening_2_z_n
    .4byte  4

entry   bahn_opening_2_at_x
    .float  0.0, 0.0, 0.0, -0.302482, 6.0, 0.0
    .float  0.0, -0.302482

entry   bahn_opening_2_at_x_n
    .4byte  2

entry   bahn_opening_2_at_y
    .float  0.0, 0.0, 0.0, 13.969279, 6.0, 0.0
    .float  0.0, 13.990045

entry   bahn_opening_2_at_y_n
    .4byte  2

entry   bahn_opening_2_at_z
    .float  0.0, 0.0, 0.0, 1.93123, 6.0, 0.0
    .float  0.0, -2.985017

entry   bahn_opening_2_at_z_n
    .4byte  2

entry   bahn_opening_2_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   bahn_opening_2_view_ang_n
    .4byte  1

entry   bahn_opening_2_zang
    .space  16

entry   bahn_opening_2_zang_n
    .4byte  1

entry   jane_opening_1_x
    .float  0.024356, 0.536328, 0.536328, -11.528275, 3.102053, 10.847771
    .float  10.847771, 1.441902, 7.331119, 0.0, 0.0, 11.8901

entry   jane_opening_1_x_n
    .4byte  3

entry   jane_opening_1_y
    .float  0.013285, 0.0, 0.0, 1.26176, 3.567029, 3.350053
    .float  3.350053, 3.87381, 7.333333, 0.0, 0.0, 13.385272

entry   jane_opening_1_y_n
    .4byte  3

entry   jane_opening_1_z
    .float  0.0, 0.0, 0.0, -11.013844, 3.113124, -0.18069
    .float  -0.18069, -14.320465, 7.333333, 0.0, 0.0, -7.282041

entry   jane_opening_1_z_n
    .4byte  3

entry   jane_opening_1_at_x
    .float  0.0, 0.0, 0.0, 0.0, 3.8, 0.0
    .float  0.0, 0.0, 7.333333, 0.0, 0.0, 0.0

entry   jane_opening_1_at_x_n
    .4byte  3

entry   jane_opening_1_at_y
    .float  0.0, 0.0, 0.0, 12.799479, 3.8, 0.0
    .float  0.0, 12.799479, 7.333333, 0.0, 0.0, 12.799479

entry   jane_opening_1_at_y_n
    .4byte  3

entry   jane_opening_1_at_z
    .float  0.0, 2.285882, 2.285882, -7.988214, 3.8, 0.887821
    .float  0.887821, 1.330407, 7.333333, 0.0, 0.0, -1.47753

entry   jane_opening_1_at_z_n
    .4byte  3

entry   jane_opening_1_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   jane_opening_1_view_ang_n
    .4byte  1

entry   jane_opening_1_zang
    .space  16

entry   jane_opening_1_zang_n
    .4byte  1; .float  0.0, -2.33805, -2.33805, 4.151698; .4byte  0x3FEEEEF2; .float  -2.35756
        .float  -2.35756, 0.140483, 6.0; .4byte  0; .float  0.0, -9.993661; .2byte  0, 3; .float  0.0
        .2byte  0, 0; .float  0.0, 20.133774; .2byte  16366, -4366; .float  -1.012868, -1.012868
        .float  20.133774, 6.0, 0.0, 0.0, 14.056564; .2byte  0, 3, 0, 0, 16645, 6391; .float  8.318595
        .float  -35.651512; .2byte  16366, -4366; .float  3.570738, 3.570738, -23.083803, 6.0, 0.0, 0.0
        .float  -14.227085; .2byte  0, 3; .float  0.0; .4byte  0, 0; .float  -0.763787
        .4byte  0x3FEEEEF2; .float  0.002183, 0.002183, -0.763787, 6.0, 0.0, 0.0, -0.750691; .2byte  0
        .2byte  3; .float  0.0; .2byte  0, 0; .float  0.0, 10.817288; .2byte  16366, -4366
        .float  0.100487, 0.100487, 10.817288; .2byte  16576, 0; .float  0.0; .2byte  0, 0
        .float  11.42021; .2byte  0, 3; .float  0.0, 0.0, 0.0, 0.877681; .4byte  0x3FEEEEF2
        .float  -0.342489; .2byte  -16721, 23224; .float  0.877681, 6.0, 0.0, 0.0, -1.177255
        .2byte  0, 3, 0, 0; .float  0.0; .4byte  0; .float  45.0
    .4byte  1; .float  0.0, 0.0, 0.0, 0.0; .4byte  1; .float  0.0, 0.0, 0.0, 8.315782
        .4byte  0x4089999A; .float  -2.754508, -2.754508; .2byte  -16245, -28330; .float  7.333333
        .2byte  0, 0; .float  0.0, -11.883941; .2byte  0, 3; .float  0.0, 0.0, 0.0, 7.776112, 4.3
        .float  1.315216, 1.315216; .2byte  16746, 7104, 16618, -21846, 0, 0; .float  0.0, 17.421032
        .2byte  0, 3; .float  0.0, 0.0, 0.0, -13.176051, 4.3, -2.384126, -2.384126; .2byte  -15866
        .2byte  27934; .float  7.333333; .4byte  0, 0; .float  -30.659643; .4byte  3; .float  0.0, 0.0
        .float  0.0, 1.08595, 4.3, -0.159099, -0.159099; .2byte  -16346, 27699; .float  7.333333
        .2byte  0, 0; .float  0.0, -0.080779; .2byte  0, 3; .float  0.0, 0.0, 0.0; .2byte  16710, 22813
        .float  4.3; .2byte  -17116, -27703; .float  -0.04018; .2byte  16744, -30978; .float  7.333333
        .float  0.0, 0.0, 12.102104; .4byte  3; .float  0.0; .2byte  0, 0; .float  0.0, -1.295356, 4.3
        .float  -1.273542, -1.273542; .2byte  -15973, 13582, 16618, -21846; .float  0.0; .4byte  0
        .float  -10.634667
    .4byte  3; .float  0.0, 0.0, 0.0, 45.0; .4byte  1; .float  0.0, 0.0, 0.0, 0.0; .4byte  1
        .float  0.0, 0.0; .2byte  0, 0; .float  15.451438; .2byte  16433, 4370; .float  -5.910198
        .float  -5.910198; .2byte  16664, 25415; .float  4.466667, -8.651889, -8.651889, -10.947448, 6.0
        .float  0.0, 0.0; .2byte  -15981, -26107, 0, 4, 0, 0; .float  0.0, 0.0; .2byte  16674, -2856
        .float  2.766667, -0.321219, -0.321219, 10.184776, 4.466667, 0.006764, 0.006764; .2byte  16651
        .2byte  -3; .float  6.0; .4byte  0, 0; .float  10.206645; .4byte  4; .float  0.0, 0.0, 0.0
        .float  -16.293032, 2.766667, 0.988645, 0.988645; .2byte  -16029, -6166; .float  4.466667
        .2byte  16556, 6277; .float  5.377993, -11.877083; .2byte  16576, 0; .float  0.0, 0.0, 3.144725
        .2byte  0, 4; .float  2.766667; .2byte  0, 0; .float  0.0; .2byte  -16573, -7667; .float  6.0
        .float  0.0, 0.0, -0.319485; .4byte  2; .float  2.766667; .2byte  0, 0; .float  0.0, 10.721488
        .float  6.0, 0.0, 0.0; .2byte  16707, -9488, 0, 2; .float  2.766667; .4byte  0; .float  0.0
    .4byte  0x40ABBC6A; .float  6.0, 0.0, 0.0, -1.586297; .4byte  2; .float  0.0, 0.0, 0.0, 45.0
        .4byte  1; .float  0.0, 0.0; .2byte  0, 0; .float  0.0; .2byte  0, 1; .float  0.0, 0.0
        .2byte  0, 0; .float  -4.999579, 3.5781, -3.080483, -3.080483, 14.185913, 7.333333, 0.0
        .2byte  0, 0, 16660, -16092, 0, 3; .float  0.0, 0.0; .2byte  0, 0; .float  43.880154, 4.020934
        .float  -4.257965, -4.257965, 17.857727, 7.333333, 0.0; .2byte  0, 0; .float  12.655077
        .4byte  3, 0; .float  0.0; .4byte  0; .float  -34.61985, 4.36413, 3.752027, 3.752027, -8.61799
        .float  7.333333, 0.0; .2byte  0, 0; .float  -7.104988; .2byte  0, 3; .float  0.0, 0.0
        .2byte  0, 0; .float  -2.430216, 7.333333, 0.0; .2byte  0, 0; .float  -2.542453; .2byte  0, 2
        .float  0.0; .2byte  0, 0; .float  0.0, 8.855789, 7.333333, 0.0; .4byte  0; .float  13.516983
        .2byte  0, 2; .float  0.057568, 0.0, 0.0, -4.401561, 7.333333; .2byte  0, 0, 0, 0
        .float  -3.163244; .4byte  2; .float  0.0
    .float  0.0, 0.0, 41.53944
    .4byte  1, 0, 0, 0, 0, 1

entry   sanman_opening_1_x
    .float  0.0, 0.0, 0.0, -14.150589, 4.466667, 0.745704
    .float  0.745704, 3.794898, 4.493071, 0.018165, 0.018165, -10.80009
    .float  4.5, -0.00786, -0.00786, 8.987818, 6.0, 0.0
    .float  0.0, 10.307212

entry   sanman_opening_1_x_n
    .4byte  5

entry   sanman_opening_1_y
    .float  0.0, 0.0, 0.0, 5.276385, 4.466667, 3.376627
    .float  3.376627, 3.478029, 4.5, -0.047673, -0.047673, 20.471207
    .float  6.0, 0.0, 0.0, 13.511613

entry   sanman_opening_1_y_n
    .4byte  4

entry   sanman_opening_1_z
    .float  0.0, 0.0, 0.0, 17.958166, 4.466667, -6.138977
    .float  -6.138977, 8.87921, 4.5, -0.008029, -0.008029, -9.667232
    .float  6.0, 0.0, 0.0, -7.018424

entry   sanman_opening_1_z_n
    .4byte  4

entry   sanman_opening_1_at_x
    .float  0.0, 0.0, 0.0, -4.203261, 4.466667, 0.637578
    .float  0.637578, -3.067616, 4.5, 1.658943, 1.658943, -1.334159
    .float  6.0, 0.0, 0.0, -0.523905

entry   sanman_opening_1_at_x_n
    .4byte  4

entry   sanman_opening_1_at_y
    .float  0.0, 0.0, 0.0, 11.119916, 4.466667, 0.413418
    .float  0.413418, 12.787244, 4.5, -0.082705, -0.082705, 12.980296
    .float  6.0, 0.0, 0.0, 12.660429

entry   sanman_opening_1_at_y_n
    .4byte  4

entry   sanman_opening_1_at_z
    .float  0.0, 0.0, 0.0, 2.31228, 4.466667, -0.68186
    .float  -0.68186, 0.91989, 4.5, -2.437673, -2.437673, -0.75609
    .float  6.0, 0.0, 0.0, -2.817876

entry   sanman_opening_1_at_z_n
    .4byte  4

entry   sanman_opening_1_view_ang
    .float  0.0, 0.0, 0.0, 41.53944

entry   sanman_opening_1_view_ang_n
    .4byte  1

entry   sanman_opening_1_zang
    .space  16

entry   sanman_opening_1_zang_n
    .2byte  0, 1; .4byte  0; .float  0.0, 0.0, 0.135309, 4.005435, 0.0, 0.0, 0.081888, 4.422101
        .2byte  16792, -29042; .float  19.069607, 11.53158, 5.98913, 0.0; .2byte  0, 0
        .4byte  0x418D35BE, 4
    .2byte  0, 0; .4byte  0; .float  0.0, 30.206423, 2.719203, -3.804261, -3.804261, 26.534624
        .float  4.286232, -4.375845; .2byte  -16244, 1772; .float  13.900481, 6.0, 0.0, 0.0
        .2byte  16706, -9580; .4byte  4, 0
    .2byte  0, 0; .4byte  0; .float  -31.937866, 2.510869, -0.061542, -0.061542, -32.09569, 3.344203
        .float  24.907343, 24.907343; .2byte  -15971, 17804; .float  3.625, 0.908079, 0.908079
        .float  -21.633043; .2byte  16576, 0; .4byte  0, 0
    .2byte  -16240, -30436; .4byte  5; .float  0.000856, 0.0, 0.0, -0.000485, 6.002446, 0.0, 0.0
        .float  -0.004501; .2byte  0, 2; .float  -0.007247, 0.0, 0.0, 12.376255; .2byte  16576, 0
        .4byte  0, 0
    .2byte  16710, 31559; .4byte  2; .float  0.010869, 0.0, 0.0, -2.766164, 6.0, 0.0, 0.0, -2.746935
        .2byte  0, 2; .float  0.0, 0.0, 0.0, 45.0; .2byte  0, 1; .4byte  0, 0
    .4byte  0, 0, 1

entry   sanman_victory_0_x
    .float  0.0, 2.196033, 2.196033, 24.533453, 1.9, -9.783278
    .float  -9.783278, 18.276844, 1.933333, -0.633425, -0.633425, 5.562843
    .float  6.666667, -0.406552, -0.406552, 1.975584

entry   sanman_victory_0_x_n
    .4byte  4

entry   sanman_victory_0_y
    .float  0.0, -3.045141, -3.045141, 3.153029, 1.9, -1.31833
    .float  -1.31833, 0.854189, 1.933333, -5.008767, -5.008767, 35.393116
    .float  6.666667, -0.97501, -0.97501, 24.801546

entry   sanman_victory_0_y_n
    .4byte  4

entry   sanman_victory_0_z
    .float  0.0, 15.245067, 15.245067, -17.091753, 1.9, 1.754678
    .float  1.754678, 16.082773, 1.933333, 0.155456, 0.155456, -0.708847
    .float  6.666667, 0.0, 0.0, -0.084246

entry   sanman_victory_0_z_n
    .4byte  4

entry   sanman_victory_0_at_x
    .float  0.0, -0.523873, -0.523873, 0.505944, 1.9, 0.197778
    .float  0.197778, -0.888992, 1.933333, 0.02999, 0.02999, -1.01724
    .float  6.666667, 0.0, 0.0, -1.01724

entry   sanman_victory_0_at_x_n
    .4byte  4

entry   sanman_victory_0_at_y
    .float  0.0, 0.0, 0.0, 8.964504, 1.9, 0.0136
    .float  0.0136, 8.964504, 1.933333, 0.003635, 0.003635, 15.965063
    .float  6.666667, 0.0, 0.0, 15.965063

entry   sanman_victory_0_at_y_n
    .4byte  4

entry   sanman_victory_0_at_z
    .float  0.0, -0.535191, -0.535191, 1.143912, 1.9, -0.290219
    .float  -0.290219, -0.417363, 1.933333, -0.025804, -0.025804, 0.436854
    .float  6.666667, 0.0, 0.0, 0.436854

entry   sanman_victory_0_at_z_n
    .4byte  4

entry   sanman_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 41.53944, 1.9, 0.0
    .float  0.0, 41.53944, 1.933333, 0.0, 0.0, 41.53944
    .float  6.666667, 0.0, 0.0, 41.53944

entry   sanman_victory_0_view_ang_n
    .4byte  4

entry   sanman_victory_0_zang
    .float  0.0, 0.0, 0.0, 0.0, 1.9, 0.0
    .float  0.0, 0.0, 1.933333, 0.0, 0.0, 0.0
    .float  6.666667, 0.0, 0.0, 0.0

entry   sanman_victory_0_zang_n
    .4byte  4

entry   kuma_victory_0_x
    .float  0.0, 0.0, 0.0, 13.989185, 8.0, 0.0
    .float  0.0, 13.989185

entry   kuma_victory_0_x_n
    .4byte  2

entry   kuma_victory_0_y
    .float  0.0, 0.0, 0.0, 9.8835, 8.0, 0.0
    .float  0.0, 9.8835

entry   kuma_victory_0_y_n
    .4byte  2

entry   kuma_victory_0_z
    .float  0.0, 0.0, 0.0, -43.448112, 8.0, 0.0
    .float  0.0, -43.448112

entry   kuma_victory_0_z_n
    .4byte  2

entry   kuma_victory_0_at_x
    .float  0.0, 0.0, 0.0, -2.108881, 8.0, 0.0
    .float  0.0, -2.108881

entry   kuma_victory_0_at_x_n
    .4byte  2

entry   kuma_victory_0_at_y
    .float  0.0, 0.0, 0.0, 11.656034, 8.0, 0.0
    .float  0.0, 11.656034

entry   kuma_victory_0_at_y_n
    .4byte  2

entry   kuma_victory_0_at_z
    .float  0.0, 0.0, 0.0, -2.577917, 8.0, 0.0
    .float  0.0, -2.577917

entry   kuma_victory_0_at_z_n
    .4byte  2

entry   kuma_victory_0_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   kuma_victory_0_view_ang_n
    .4byte  1

entry   kuma_victory_0_zang
    .space  16

entry   kuma_victory_0_zang_n
    .4byte  1; .float  0.0; .2byte  0, 0; .4byte  0; .float  -23.878, 3.133333, 0.68337, 0.68337
        .float  -4.20799, 5.014682, 0.0, -0.295521, -4.158414, 6.381632, 0.0; .2byte  0, 0
        .float  -8.848236; .4byte  4, 0; .float  0.0; .2byte  0, 0; .float  11.318, 3.133333, 0.22391
        .float  0.22391, 7.624973, 5.027339, -0.344757; .byte   190, 176, 131, 253; .float  7.454478
        .float  6.672742
    .4byte  0; .float  0.0; .2byte  16579, -21959; .4byte  4; .float  0.0, 0.0, 0.0, -17.517
        .float  3.103483, -0.388648, -0.388648, -15.659645, 5.014682, -0.194437, -0.194437
        .2byte  -16004, 22342; .float  6.508201; .4byte  0, 0; .float  -14.208033; .2byte  0, 4
        .float  0.0, 0.0, 0.0, 0.652, 5.044532, -0.234004, -0.234004; .byte   63, 12, 32, 62
        .float  6.324605, 0.0
    .4byte  0; .float  -0.827985; .2byte  0, 3; .4byte  0; .float  0.0, 0.0, 8.512, 5.057594, 0.0
        .float  0.0, 8.502054, 6.324605, 0.0, 0.0, 11.402824; .2byte  0, 3; .float  0.0; .4byte  0, 0
        .float  -3.952; .2byte  16546, 8739; .float  0.066278, 0.066278, -3.952, 6.311543, 0.0, 0.0
        .float  -3.52957; .byte   0, 0, 0, 3; .float  0.0, 0.0
    .float  0.0, 41.0, 8.6, 0.0, 0.0, 41.0
    .4byte  2, 0, 0, 0, 0, 0x4109999A, 0, 0
    .4byte  0, 2

entry   sko_0_x
    .float  0.0, 0.0, 0.0, 0.2, 6.333333, 0.0
    .float  0.0, 0.2

entry   sko_0_x_n
    .4byte  2

entry   sko_0_y
    .float  0.0, 0.0, 0.0, -942.404, 6.333333, 0.0
    .float  0.0, 248.14478

entry   sko_0_y_n
    .4byte  2

entry   sko_0_z
    .float  0.0, 0.0, 0.0, -6096.262, 6.333333, 0.0
    .float  0.0, -227.53409

entry   sko_0_z_n
    .4byte  2

entry   sko_0_at_x
    .space  16

entry   sko_0_at_x_n
    .4byte  1

entry   sko_0_at_y
    .float  0.0, 0.0, 0.0, -550.639

entry   sko_0_at_y_n
    .4byte  1

entry   sko_0_at_z
    .float  0.0, 0.0, 0.0, -26857.402

entry   sko_0_at_z_n
    .4byte  1

entry   sko_0_view_ang
    .float  0.0, 0.0, 0.0, 43.0

entry   sko_0_view_ang_n
    .4byte  1

entry   sko_0_zang
    .space  16

entry   sko_0_zang_n
    .4byte  1

entry   sko_1_x
    .float  0.0, 0.0, 0.0, 76.77873, 1.966667, 81.18368
    .float  81.18368, 76.77873, 2.0, -34.546246, -34.546246, 239.14609
    .float  6.666667, 0.0, 0.0, -85.58861

entry   sko_1_x_n
    .4byte  4

entry   sko_1_y
    .float  0.0, 0.0, 0.0, -1703.1753, 1.966667, 511.9396
    .float  511.9396, -1703.1753, 2.0, 312.1782, 312.1782, -679.2961
    .float  6.666667, 0.0, 0.0, -235.93787

entry   sko_1_y_n
    .4byte  4

entry   sko_1_z
    .float  0.0, 0.0, 0.0, 1121.4655, 1.966667, -4051.1362
    .float  -4051.1362, 2294.9429, 2.0, -738.3786, -738.3786, -6980.807
    .float  6.666667, 0.0, 0.0, -1175.4365

entry   sko_1_z_n
    .4byte  4

entry   sko_1_at_x
    .float  0.0, 0.0, 0.0, -533.52966, 1.966667, 262.9292
    .float  262.9292, -533.52966, 2.0, 0.0, 0.0, -7.671295

entry   sko_1_at_x_n
    .4byte  3

entry   sko_1_at_y
    .float  0.0, 0.0, 0.0, -1656.9592, 1.966667, 0.0
    .float  0.0, -1656.9592, 2.0, 0.0, 0.0, -1656.9592

entry   sko_1_at_y_n
    .4byte  3

entry   sko_1_at_z
    .float  0.0, 0.0, 0.0, 14053.056, 1.966667, -26159.37
    .float  -26159.37, 14053.056, 2.0, 0.0, 0.0, -38265.684

entry   sko_1_at_z_n
    .4byte  3

entry   sko_1_view_ang
    .float  0.0, 0.0, 0.0, 45.0

entry   sko_1_view_ang_n
    .4byte  1

entry   sko_1_zang
    .space  16

entry   sko_1_zang_n
    .4byte  1

entry   default_stage_x
    .float  0.033333, 0.0, 0.0, 0.0, 8.0, 0.0
    .float  0.0, 0.0

entry   default_stage_x_n
    .4byte  2

entry   default_stage_y
    .float  0.033333, 0.0, 0.0, 100.0, 8.0, 0.0
    .float  0.0, 9.3

entry   default_stage_y_n
    .4byte  2

entry   default_stage_z
    .float  0.033333, 0.0, 0.0, 200.0, 8.0, 0.0
    .float  0.0, 45.0

entry   default_stage_z_n
    .4byte  2

entry   default_stage_at_x
    .float  0.033333, 0.0, 0.0, 0.0, 8.0, 0.0
    .float  0.0, 0.0

entry   default_stage_at_x_n
    .4byte  2

entry   default_stage_at_y
    .float  0.033333, 0.0, 0.0, 9.32, 8.0, 0.0
    .float  0.0, 11.5

entry   default_stage_at_y_n
    .4byte  2

entry   default_stage_at_z
    .float  0.033333, 0.0, 0.0, 0.0, 8.0, 0.0
    .float  0.0, 0.0

entry   default_stage_at_z_n
    .4byte  2

entry   default_stage_view_ang
    .float  0.033333, 0.0, 0.0, 41.539, 8.0, 0.0
    .float  0.0, 41.539

entry   default_stage_view_ang_n
    .4byte  2

entry   default_stage_zang
    .space  16

entry   default_stage_zang_n
    .4byte  1, 0, 0, 0
    .float  10.497544, 6.0, 0.0, 0.0, -19.915483
    .4byte  2, 0, 0, 0
    .float  15.266487, 6.0, 0.0, 0.0, 0.646384
    .4byte  2, 0, 0, 0
    .float  -15.586453, 6.0, 0.0, 0.0, -7.450229
    .4byte  2, 0, 0, 0
    .float  -0.596523, 6.0, 0.0, 0.0, -0.596523
    .4byte  2, 0, 0, 0
    .float  12.01048, 6.0, 0.0, 0.0, 12.01048
    .4byte  2, 0, 0, 0
    .float  -1.953217, 6.0, 0.0, 0.0, -1.953217
    .4byte  2
    .float  0.033333, 0.0, 0.0, 50.0, 15.0, -3.337041
    .float  -3.337041, -50.0, 30.0, 3.333333, 3.333333, -50.0
    .float  45.0, 3.333333, 3.333333, 50.0, 60.0, -3.333333
    .float  -3.333333, 50.0, 75.0, -3.333333, -3.333333, -50.0
    .float  90.0, 3.333333, 3.333333, -50.0, 105.0, 3.333333
    .float  3.333333, 50.0, 120.0, -3.333333, -3.333333, 50.0
    .float  135.0, -3.333333, -3.333333, -50.0, 150.0, 3.333333
    .float  3.333333, -50.0, 165.0, 3.333333, 3.333333, 50.0
    .float  180.0, -3.333333, -3.333333, 50.0, 195.0, -3.333333
    .float  -3.333333, -50.0, 210.0, 3.333333, 3.333333, -50.0
    .float  225.0, 3.333333, 3.333333, 50.0, 240.0, 0.0
    .float  0.0, 50.0
    .4byte  17
    .float  0.033333, 0.0, 0.0, 40.0, 240.0, 0.0
    .float  0.0, 40.0
    .4byte  2
    .float  0.033333, 0.0, 0.0, 50.0, 15.0, -3.337041
    .float  -3.337041, 50.0, 30.0, -3.333333, -3.333333, -50.0
    .float  45.0, 3.333333, 3.333333, -50.0, 60.0, 3.333333
    .float  3.333333, 50.0, 75.0, -3.333333, -3.333333, 50.0
    .float  90.0, -3.333333, -3.333333, -50.0, 105.0, 3.333333
    .float  3.333333, -50.0, 120.0, 3.333333, 3.333333, 50.0
    .float  135.0, -3.333333, -3.333333, 50.0, 150.0, -3.333333
    .float  -3.333333, -50.0, 165.0, 3.333333, 3.333333, -50.0
    .float  180.0, 3.333333, 3.333333, 50.0, 195.0, -3.333333
    .float  -3.333333, 50.0, 210.0, -3.333333, -3.333333, -50.0
    .float  225.0, 3.333333, 3.333333, -50.0, 240.0, 0.0
    .float  0.0, 50.0
    .4byte  17
    .float  0.033333, 0.0, 0.0, 0.0, 240.0
    .4byte  0, 0, 0, 2
    .float  0.033333, 0.0, 0.0, 0.0, 240.0
    .4byte  0, 0, 0, 2
    .float  0.033333, 0.0, 0.0, 0.0, 240.0
    .4byte  0, 0, 0, 2
    .float  0.033333, 0.0, 0.0, 41.539, 240.0, 0.0
    .float  0.0, 41.539
    .4byte  2
    .float  0.033333, 0.0, 0.0, 0.0, 240.0
    .4byte  0, 0, 0, 2
