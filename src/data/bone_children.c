/* DATA 0x274FF0 */
/* The bones that hang on each bone

   skeletons.c points here; each list ends where the bone's count says. Before the lists how
   far hands and feet give way at most when something touches them, and how fast they come back
   (foot_give_way); the limits for the head and the chest are only shown in a debug window.
   Behind the lists numbers of the loader of textures, which the debug window TEX shows. */

float sink_speed_back = 0.9;

float D_274FF4 = 0.8;

float sink_kao_max = 0.2;

float sink_mune_max = 0.2;

float sink_te_max = 0.15;

float sink_asi_max = 0.25;

unsigned char children_1[] = {1, 0, 0, 0};

unsigned char children_2_42[] = {2, 42, 0, 0};

unsigned char children_3[] = {3, 0, 0, 0};

unsigned char children_4_41[] = {4, 41, 0, 0};

unsigned char children_5[] = {5, 0, 0, 0};

unsigned char children_6_11_26[] = {6, 11, 26, 0};

unsigned char children_7[] = {7, 0, 0, 0};

unsigned char children_8[] = {8, 0, 0, 0};

unsigned char children_9_10[] = {9, 10, 0, 0};

unsigned char children_12_22[] = {12, 22, 0, 0};

unsigned char children_13[] = {13, 0, 0, 0};

unsigned char children_14_21[] = {14, 21, 0, 0};

unsigned char children_15_20[] = {15, 20, 0, 0};

unsigned char children_16[] = {16, 0, 0, 0};

unsigned char children_17[] = {17, 0, 0, 0};

unsigned char children_18[] = {18, 0, 0, 0};

unsigned char children_19[] = {19, 0, 0, 0};

unsigned char children_23[] = {23, 0, 0, 0};

unsigned char children_24_25[] = {24, 25, 0, 0};

unsigned char children_27_37[] = {27, 37, 0, 0};

unsigned char children_28[] = {28, 0, 0, 0};

unsigned char children_29_36[] = {29, 36, 0, 0};

unsigned char children_30_35[] = {30, 35, 0, 0};

unsigned char children_31[] = {31, 0, 0, 0};

unsigned char children_32[] = {32, 0, 0, 0};

unsigned char children_33[] = {33, 0, 0, 0};

unsigned char children_34[] = {34, 0, 0, 0};

unsigned char children_38[] = {38, 0, 0, 0};

unsigned char children_39_40[] = {39, 40, 0, 0};

unsigned char children_43[] = {43, 0, 0, 0};

unsigned char children_44_63[] = {44, 63, 0, 0};

unsigned char children_45_54[] = {45, 54, 0, 0};

unsigned char children_46[] = {46, 0, 0, 0};

unsigned char children_47[] = {47, 0, 0, 0};

unsigned char children_48_53[] = {48, 53, 0, 0};

unsigned char children_49_52[] = {49, 52, 0, 0};

unsigned char children_50[] = {50, 0, 0, 0};

unsigned char children_51[] = {51, 0, 0, 0};

unsigned char children_55[] = {55, 0, 0, 0};

unsigned char children_56[] = {56, 0, 0, 0};

unsigned char children_57_62[] = {57, 62, 0, 0};

unsigned char children_58_61[] = {58, 61, 0, 0};

unsigned char children_59[] = {59, 0, 0, 0};

unsigned char children_60[] = {60, 0, 0, 0};

int tex_send_flag = 0;

int lzss_retry = 0;

int lzss_running = 0;

int lzss_miss = 0;

int dma_miss = 0;

int dma_vwait = 0;
