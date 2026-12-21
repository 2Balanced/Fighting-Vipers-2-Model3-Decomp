/* RODATA 0x8D118 */
# Lists with an entry for each stage
#
# The stages by number, then the models around each ring in squares of 6 by 6.

    .include "asm.inc"

    .section .rodata

# The stages by number.
entry   stage_records
    .4byte  test_stage                                      # 0 TEST
    .4byte  western_stage, ac_carrier_stage, room_00_stage, great_bm_stage, furnace_stage, store_stage
    .4byte  hangar_stage, capsule_stage, dam_stage, tower_stage, building_stage, museum_stage
    .4byte  finish00_stage, finish01_stage, finish02_stage, finish03_stage, finish04_stage
    .4byte  finish05_stage, adv_square_stage, adv_square2_stage, adv_tower_stage, adv_tower2_stage
    .4byte  adv_dam_stage, adv_dam2_stage, adv_bm_stage, select_stage

# TEST: models around the ring, 6 by 6 squares (-1: none).
entry   test_stage_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1

# WESTERN: models around the ring, 6 by 6 squares (-1: none).
entry   western_ground_1
    .2byte  -1, 2452, 2448, 2449, 2456, -1, 2453, -1, -1, -1, -1, 2451
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  2455, -1, -1, -1, -1, 2457, -1, 2450, -1, -1, 2454, -1

# AC_CARRIER: models around the ring, 6 by 6 squares (-1: none).
entry   ac_carrier_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, 2330, 2322, 2325, -1, -1, -1, 2320, 2314, 2317
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   room_00_ground_1
    .2byte  -1, -1, 2393, -1, -1, -1, -1, 2420, 2438, -1, 2404, -1
    .2byte  2392, 2398, 2427, 2433, 2414, 2419, -1, 2443, 2403, 2410, 2391, -1
    .2byte  -1, 2432, 2413, 2418, 2437, -1, -1, -1, 2390, 2397, -1, -1
entry   great_bm_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, 2426, 2431, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  2425, 2430, -1, -1, -1, -1, 2402, 2409, -1, -1, -1, -1
entry   furnace_ground_1
    .2byte  -1, -1, 2514, 2516, -1, -1, -1, -1, 2531, 2533, -1, -1
    .2byte  -1, -1, 2526, 2529, -1, -1, -1, -1, 2518, 2520, -1, -1
    .2byte  -1, -1, 2523, 2524, -1, -1, -1, -1, -1, -1, -1, -1
entry   store_ground_1
    .2byte  -1, -1, 2004, 2013, -1, -1, -1, 2047, 2069, 2075, 2023, -1
    .2byte  -1, -1, 2055, 2061, 2039, -1, -1, -1, 2022, 2030, 2003, -1
    .2byte  -1, -1, 2038, 2046, 2068, -1, -1, -1, 2002, 2012, -1, -1
entry   hangar_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, 2062, 2040, 2048, -1, -1, 2024, 2031, 2005, 2014
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   capsule_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   dam_ground_1
    .2byte  -1, -1, -1, 2538, -1, -1, -1, 2545, -1, 2549, 2540, -1
    .2byte  -1, 2537, 2547, 2548, 2543, -1, -1, -1, 2539, 2541, -1, -1
    .2byte  -1, -1, 2542, 2544, -1, -1, -1, -1, 2535, 2536, 2546, -1
entry   tower_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   building_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   museum_ground_1
    .2byte  -1, -1, 2359, 2363, -1, -1, 2370, 2373, 2380, 2383, 2365, 2367
    .2byte  2358, 2362, 2375, 2377, 2369, 2372, 2379, 2382, 2364, 2366, 2357, 2361
    .2byte  2374, 2376, 2368, 2371, 2378, 2381, -1, -1, 2356, 2360, -1, -1
entry   finish00_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   finish01_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   finish02_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   finish03_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   finish04_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   no_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   adv_tower_ground_1
    .2byte  2561, 2565, 2553, 2557, 2575, 2579, 2568, 2571, 2582, 2585, 2560, 2564
    .2byte  2552, 2556, 2574, 2578, 2567, 2570, 2581, 2584, 2559, 2563, 2551, 2555
    .2byte  2573, 2577, 2566, 2569, 2580, 2583, 2558, 2562, 2550, 2554, 2572, 2576
entry   adv_dam_ground_1
    .2byte  2477, 2481, 2463, 2470, -1, -1, -1, 2492, 2506, 2510, 2476, -1
    .2byte  -1, 2469, 2497, 2502, 2487, -1, -1, -1, 2475, 2480, -1, -1
    .2byte  -1, -1, 2486, 2491, 2505, -1, -1, -1, -1, 2468, 2496, -1
entry   adv_bm_ground_1
    .2byte  -1, 2485, 2467, 2474, 2501, -1, 2490, 2495, 2509, 2513, 2479, 2484
    .2byte  2466, 2473, 2500, 2504, 2489, 2494, 2508, 2512, 2478, 2483, 2465, 2472
    .2byte  2499, 2503, 2488, 2493, 2507, 2511, -1, 2482, 2464, 2471, 2498, -1
entry   select_ground_1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1

# TEST: the second layer around the ring, 6 by 6 squares.
entry   test_stage_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1

# WESTERN: the second layer around the ring, 6 by 6 squares.
entry   western_ground_2
    .2byte  2275, 2279, 2267, 2271, 2290, 2294, 2282, 2285, 2297, 2300, 2274, 2278
    .2byte  2266, 2270, 2289, 2293, 2281, 2284, 2296, 2299, 2273, 2277, 2265, 2269
    .2byte  2288, 2292, 2280, 2283, 2295, 2298, 2272, 2276, 2264, 2268, 2287, 2291

# AC_CARRIER: the second layer around the ring, 6 by 6 squares.
entry   ac_carrier_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  2316, 2318, 2329, 2332, 2324, 2327, 2334, 2335, 2319, 2321, 2315, -1
    .2byte  2328, 2331, 2323, 2326, 2333, -1, -1, -1, -1, -1, -1, -1
entry   room_00_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, 2424, -1, -1, 2408, -1
    .2byte  -1, -1, 2429, -1, -1, -1, -1, -1, 2407, -1, -1, -1
    .2byte  -1, 2436, -1, -1, 2442, -1, -1, -1, -1, -1, -1, -1
entry   great_bm_ground_2
    .2byte  -1, -1, 2396, 2401, -1, -1, 2417, 2423, 2441, 2445, 2406, -1
    .2byte  2395, 2400, 2428, 2435, 2416, 2422, 2440, 2444, 2405, 2412, 2394, 2399
    .2byte  -1, 2434, 2415, 2421, 2439, -1, -1, 2411, -1, -1, -1, -1
entry   furnace_ground_2
    .2byte  -1, 2522, 2515, -1, 2528, -1, -1, 2525, -1, -1, 2519, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, 2530, -1, -1, 2532, -1, -1, 2521, -1, 2517, 2527, -1
entry   store_ground_2
    .2byte  -1, 2034, 2007, 2017, 2057, -1, -1, 2051, 2071, 2078, 2026, 2033
    .2byte  -1, 2016, 2056, 2064, 2042, 2050, -1, 2077, 2025, 2032, 2006, 2015
    .2byte  -1, 2063, 2041, 2049, 2070, 2076, -1, -1, -1, -1, -1, -1
entry   hangar_ground_2
    .2byte  2029, 2037, 2011, 2021, 2060, 2067, 2045, 2054, 2074, 2081, 2028, 2036
    .2byte  2010, 2020, -1, -1, 2044, 2053, 2073, 2080, -1, -1, 2009, 2019
    .2byte  2059, 2066, 2043, 2052, 2072, 2079, 2027, 2035, 2008, 2018, 2058, 2065
entry   capsule_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, 2308, 2311, 2313, 2304, -1
    .2byte  -1, 2303, -1, -1, 2306, -1, -1, 2312, -1, -1, 2302, -1
    .2byte  -1, 2309, 2305, 2307, 2310, -1, -1, -1, -1, -1, -1, -1
entry   dam_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   tower_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   building_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   museum_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   finish00_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   finish01_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   finish02_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   finish03_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   finish04_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   finish05_ground_2
    .2byte  -1, -1, 2396, 2401, -1, -1, 2417, 2423, 2441, 2445, 2406, -1
    .2byte  2395, 2400, 2428, 2435, 2416, 2422, 2440, 2444, 2405, 2412, 2394, 2399
    .2byte  -1, 2434, 2415, 2421, 2439, -1, -1, 2411, -1, -1, -1, -1
entry   adv_square_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   adv_square2_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   adv_tower_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   adv_tower2_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   adv_dam_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   adv_dam2_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   adv_bm_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
entry   select_ground_2
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1

# One more list of the fences by stage, in another numbering: from 13 on FINISH05 first, then
# FINISH00 to FINISH04, and the ADV stages as SQUARE, TOWER, DAM, BM, SQUARE2, TOWER2, DAM2. The
# comments give the stages of this revision's numbers. Nothing uses it.
entry   stage_fences
    .4byte  test_stage_fence                                # 0 TEST
    .4byte  western_fence                                   # 1 WESTERN
    .4byte  ac_carrier_fence                                # 2 AC_CARRIER
    .4byte  room_00_fence                                   # 3 ROOM_00
    .4byte  great_bm_fence                                  # 4 GREAT_BM
    .4byte  furnace_fence                                   # 5 FURNACE
    .4byte  store_fence                                     # 6 STORE
    .4byte  hangar_fence                                    # 7 HANGAR
    .4byte  capsule_fence                                   # 8 CAPSULE
    .4byte  dam_fence                                       # 9 DAM
    .4byte  tower_fence                                     # 10 TOWER
    .4byte  building_fence                                  # 11 BUILDING
    .4byte  museum_fence                                    # 12 MUSEUM
    .4byte  finish05_fence                                  # 13 FINISH00
    .4byte  finish00_fence                                  # 14 FINISH01
    .4byte  finish01_fence                                  # 15 FINISH02
    .4byte  finish02_fence                                  # 16 FINISH03
    .4byte  finish03_fence                                  # 17 FINISH04
    .4byte  finish04_fence                                  # 18 FINISH05
    .4byte  adv_square_fence                                # 19 ADV_SQUARE
    .4byte  adv_tower_fence                                 # 20 ADV_SQUARE2
    .4byte  adv_dam_fence                                   # 21 ADV_TOWER
    .4byte  adv_bm_fence                                    # 22 ADV_TOWER2
    .4byte  adv_square2_fence                               # 23 ADV_DAM
    .4byte  adv_tower2_fence                                # 24 ADV_DAM2
    .4byte  adv_dam2_fence                                  # 25 ADV_BM
    .4byte  select_fence                                    # 26 SELECT
