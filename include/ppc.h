/* PowerPC operations the C of the time had no words for. */
#ifndef PPC_H
#define PPC_H

/* Byte-reversed (little-endian) 32-bit load: lwbrx. A plain asm, not volatile:
   a volatile one is scheduled differently (database_read_header). Like
   STORE_LE32 the address goes through a local copy: when the pointer is
   stepped, LOAD_LE32(q++), the original copies it first (database_add: `mr
   r0,r31` then `lwbrx r0,0,r0`). */
#define LOAD_LE32(p) \
    ({ unsigned int *p_ = (unsigned int *)(p); unsigned int v_; \
       asm ("lwbrx %0,0,%1" : "=r" (v_) : "r" (p_)); v_; })

/* The same load as a statement that writes to v itself (database_load). */
#define LOAD_LE32_TO(v, p) \
    { unsigned int *p_ = (unsigned int *)(p); asm ("lwbrx %0,0,%1" : "=r" (v) : "r" (p_)); }

/* Byte-reversed (little-endian) 32-bit store: stwbrx. The address goes
   through a local copy, as the original's does (texture_send_list: `mr r0,r9`
   before the stwbrx when the pointer is stepped, STORE_LE32(q++, v)). */
#define STORE_LE32(p, v) \
    ({ unsigned int *p_ = (p); asm ("stwbrx %0,0,%1" : : "r" (v), "r" (p_)); })

/* Estimate of 1 / sqrt(x): frsqrte (aim_speed_at_foe). */
#define RSQRTE(x) \
    ({ float v_; asm ("frsqrte %0,%1" : "=f" (v_) : "f" (x)); v_; })

/* Memory barrier around hardware registers: sync. Volatile, so it stays
   between the accesses it separates (jtag_clock). */
#define SYNC() asm volatile ("sync")

#endif
