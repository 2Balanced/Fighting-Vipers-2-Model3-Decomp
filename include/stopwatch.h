#ifndef STOPWATCH_H
#define STOPWATCH_H

/* The time measurement in the fighters' code (stopwatch 1, check_timer1) and in the collisions'
   (stopwatch 0, check_timer0): START starts the stopwatch, LAP writes the time since then to *p and
   starts it again. The older revision has the stopwatches and the windows that show the times, but
   none of these calls. */
#ifdef FVIPERS2O
#define STOPWATCH0_START()
#define STOPWATCH0_LAP(p)
#define STOPWATCH1_START()
#define STOPWATCH1_LAP(p)
#else
#define STOPWATCH0_START() stopwatch0_start()
#define STOPWATCH0_LAP(p) stopwatch0_read(p); stopwatch0_start()
#define STOPWATCH1_START() stopwatch1_start()
#define STOPWATCH1_LAP(p) stopwatch1_read(p); stopwatch1_start()
#endif

#endif
