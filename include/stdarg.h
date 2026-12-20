/* Variable arguments for this cc1 (PowerPC SVR4 calling sequence).

   The layout of va_list is the one the PowerPC SVR4 ABI defines (the field
   names are the ABI's). va_start fills it in the order the compiler's own
   header of the time did, which is the order the original stores it in
   (sprintf: gpr, fpr, register save area, overflow area). It works through
   cc1's builtins; __builtin_args_info (N) reads field N of the compiler's
   argument state: 0 = words of GP registers used by the named arguments,
   1 = next free FP register (33 = f1), 4 = offset of the register save area. */
#ifndef STDARG_H
#define STDARG_H

typedef struct __va_list_tag {
    char gpr;                   /* named GP register arguments (r3 = 0) */
    char fpr;                   /* named FP register arguments (f1 = 0) */
    char *overflow_arg_area;    /* next argument passed on the stack */
    char *reg_save_area;        /* r3-r10, then f1-f8 */
} va_list[1];

#define va_start(AP, LASTARG)                                               \
    (__builtin_next_arg (LASTARG), __extension__ ({                         \
        register int words_ = __builtin_args_info (0);                      \
        (AP)->gpr = words_ < 8 ? words_ : 8;                                \
        (AP)->fpr = __builtin_args_info (1) - 33;                           \
        (AP)->reg_save_area = (char *) __builtin_frame_address (0)          \
                              + __builtin_args_info (4);                    \
        (AP)->overflow_arg_area = (char *) __builtin_saveregs ()            \
                                  + (words_ >= 8 ? words_ - 8 : 0) * 4;     \
        (void) 0;                                                           \
    }))

/* va_arg, for the types the game uses: words (int, long, pointer) and double.
   A double comes from the next free FP register, a word from the next free GP
   register; when those are used up, from the stack. The four arms stand in
   this order in the original (vsprintf): the overflow arm is written twice,
   and the first copy also marks the GP registers as used up.
   __builtin_classify_type is 8 for floating-point types. */
#define va_arg(AP, TYPE)                                                    \
    (*(TYPE *) __extension__ ({                                             \
        register TYPE *ptr_;                                                \
        if (__builtin_classify_type (*(TYPE *) 0) == 8 && (AP)->fpr < 8) {  \
            ptr_ = (TYPE *) (void *) ((AP)->reg_save_area                   \
                                      + ((AP)->fpr * 8 + 32));              \
            (AP)->fpr++;                                                    \
        } else if (__builtin_classify_type (*(TYPE *) 0) != 8               \
                   && (AP)->gpr + sizeof (TYPE) / 4 <= 8) {                 \
            ptr_ = (TYPE *) (void *) ((AP)->reg_save_area + (AP)->gpr * 4); \
            (AP)->gpr++;                                                    \
        } else if (__builtin_classify_type (*(TYPE *) 0) != 8               \
                   && (AP)->gpr < 8) {                                      \
            (AP)->gpr = 8;                                                  \
            ptr_ = (TYPE *) (void *) (AP)->overflow_arg_area;               \
            (AP)->overflow_arg_area += sizeof (TYPE);                       \
        } else {                                                            \
            ptr_ = (TYPE *) (void *) (AP)->overflow_arg_area;               \
            (AP)->overflow_arg_area += sizeof (TYPE);                       \
        }                                                                   \
        ptr_;                                                               \
    }))

#define va_end(AP) ((void) 0)

#endif
