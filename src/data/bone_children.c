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

unsigned char D_275008[] = {1, 0, 0, 0};

unsigned char D_27500C[] = {2, 42, 0, 0};

unsigned char D_275010[] = {3, 0, 0, 0};

unsigned char D_275014[] = {4, 41, 0, 0};

unsigned char D_275018[] = {5, 0, 0, 0};

unsigned char D_27501C[] = {6, 11, 26, 0};

unsigned char D_275020[] = {7, 0, 0, 0};

unsigned char D_275024[] = {8, 0, 0, 0};

unsigned char D_275028[] = {9, 10, 0, 0};

unsigned char D_27502C[] = {12, 22, 0, 0};

unsigned char D_275030[] = {13, 0, 0, 0};

unsigned char D_275034[] = {14, 21, 0, 0};

unsigned char D_275038[] = {15, 20, 0, 0};

unsigned char D_27503C[] = {16, 0, 0, 0};

unsigned char D_275040[] = {17, 0, 0, 0};

unsigned char D_275044[] = {18, 0, 0, 0};

unsigned char D_275048[] = {19, 0, 0, 0};

unsigned char D_27504C[] = {23, 0, 0, 0};

unsigned char D_275050[] = {24, 25, 0, 0};

unsigned char D_275054[] = {27, 37, 0, 0};

unsigned char D_275058[] = {28, 0, 0, 0};

unsigned char D_27505C[] = {29, 36, 0, 0};

unsigned char D_275060[] = {30, 35, 0, 0};

unsigned char D_275064[] = {31, 0, 0, 0};

unsigned char D_275068[] = {32, 0, 0, 0};

unsigned char D_27506C[] = {33, 0, 0, 0};

unsigned char D_275070[] = {34, 0, 0, 0};

unsigned char D_275074[] = {38, 0, 0, 0};

unsigned char D_275078[] = {39, 40, 0, 0};

unsigned char D_27507C[] = {43, 0, 0, 0};

unsigned char D_275080[] = {44, 63, 0, 0};

unsigned char D_275084[] = {45, 54, 0, 0};

unsigned char D_275088[] = {46, 0, 0, 0};

unsigned char D_27508C[] = {47, 0, 0, 0};

unsigned char D_275090[] = {48, 53, 0, 0};

unsigned char D_275094[] = {49, 52, 0, 0};

unsigned char D_275098[] = {50, 0, 0, 0};

unsigned char D_27509C[] = {51, 0, 0, 0};

unsigned char D_2750A0[] = {55, 0, 0, 0};

unsigned char D_2750A4[] = {56, 0, 0, 0};

unsigned char D_2750A8[] = {57, 62, 0, 0};

unsigned char D_2750AC[] = {58, 61, 0, 0};

unsigned char D_2750B0[] = {59, 0, 0, 0};

unsigned char D_2750B4[] = {60, 0, 0, 0};

int tex_send_flag = 0;

int lzss_retry = 0;

int lzss_running = 0;

int lzss_miss = 0;

int dma_miss = 0;

int dma_vwait = 0;
