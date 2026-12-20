/* DATA 0x274DB4 */
/* Objects that move by a motion, like the fighters

   Eight of them, each with the first bone of its skeleton. They belong to the attract mode and
   to the stages GREAT_BM and AC_CARRIER; demo.c says what they are and how they move. */

typedef struct {
    char pad[0x14];
    int count;                      /* 0x14 */
    char pad2[0x2378 - 0x18];
    void *a;                        /* 0x2378 */
    void *b;                        /* 0x237C */
} Obj;
typedef struct Node Node;

extern Obj D_329C34[];
extern Obj D_331864[];
extern Obj D_320094[];
extern Obj D_32C760[];
extern Obj D_317A1C[];
extern Obj D_333248[];
extern Obj D_317B00[];
extern Obj D_320178[];
extern struct Node D_327F5C[];
extern struct Node D_31FE04[];
extern struct Node D_334C2C[];
extern struct Node D_3377BC[];
extern struct Node D_32FA44[];
extern struct Node D_3315D4[];
extern struct Node D_317BE4[];
extern struct Node D_31FB74[];

/* The eight objects. */
Obj *D_274DB4[] = {D_329C34, D_331864, D_320094, D_32C760, D_317A1C, D_333248, D_317B00, D_320178};

/* The first bone of each. */
struct Node *D_274DD4[] = {D_327F5C, D_31FE04, D_334C2C, D_3377BC, D_32FA44, D_3315D4, D_317BE4, D_31FB74};
