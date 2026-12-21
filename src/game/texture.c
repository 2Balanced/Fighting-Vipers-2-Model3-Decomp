/* FUNC 0x559A8 0x138C */
/* DATA 0x2750B8 */

/* The queues that load textures */

#include "texture.h"
#include "ppc.h"
#include "model.h"
#include "player.h"
#include "task.h"

#define GETC(c) { c = *src++; if (--n == 0) break; }

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern float sink_speed_back, unused_after_sink_speed_back, sink_kao_max, sink_mune_max, sink_te_max;
extern float sink_asi_max;
extern float test_model_x, test_model_y, test_model_z;
extern unsigned char children_1[], children_2_42[], children_3[], children_4_41[], children_5[];
extern unsigned char children_6_11_26[], children_7[], children_8[], children_9_10[], children_12_22[];
extern unsigned char children_13[], children_14_21[], children_15_20[], children_16[], children_17[];
extern unsigned char children_18[], children_19[], children_23[], children_24_25[], children_27_37[];
extern unsigned char children_28[], children_29_36[], children_30_35[], children_31[], children_32[];
extern unsigned char children_33[], children_34[], children_38[], children_39_40[], children_43[];
extern unsigned char children_44_63[], children_45_54[], children_46[], children_47[], children_48_53[];
extern unsigned char children_49_52[], children_50[], children_51[], children_55[], children_56[];
extern unsigned char children_57_62[], children_58_61[], children_59[], children_60[], load_in_spare_time;
extern unsigned char lzss_window[], *lzss_src, *lzss_dst, *ramobj_dma_end, ramobj_dma_list[];
extern unsigned char texture_buffer[];
extern int texture_queue_no, first_queue_write, first_queue_read, texture_retry_queue, CROM_TEXTURE_SETS[];
extern int CROM_TEXTURES[], lzss_left, lzss_ring_pos, polygon_ram_next, CROM_MODEL_NODES[];
extern int model_addresses[], CROM_MODEL_COUNT, loc_or_pol_num, vol0, vol1, vol2;
extern TextureQueue texture_queues[];
extern unsigned int lzss_flags, relocated_from, relocated_to, dma_buffer[];
extern char CROM_MODEL_FILES[];
extern ModelData CROM_MODEL_DATA[];
extern ModelNode *next_node;
extern TextureJob texture_first_jobs[];

extern void crom_bank(int);
extern void wait_frame_part(void);
extern void real3d_flush(int);
extern void wait_vblank(void);
extern void end_frame(void);
extern void pmg_push_state(void);
extern void mtx_push(void);
extern void mtx_identity(void);
extern void view_set_matrix(void);
extern void view_set_priority(int);
extern void pmg_open_node(void);
extern void mtx_translate(float, float, float);
extern void mtx_rot_z_back(int);
extern void mtx_rot_y_back(int);
extern void mtx_rot_x_back(int);
extern void pmg_draw_model();
extern void mtx_pop(void);
extern void pmg_pop_state(void);
extern void copy_word_block(unsigned char *, int *, unsigned int);
extern void dma_copy_and_wait(int, unsigned int *, int);
extern int frame_time_us(void);

void texture_queue_clear_first(void);
void texture_queue_clear(int);
void texture_load_first(int, int, int *, int);
void texture_loader_step(void);
int texture_loader_step_first(void);
void texture_note_queues(void);
void lzss_unpack(unsigned char *, int, unsigned char *);
void texture_send(int, int, unsigned int);
void send_model(int);
int count_nodes();
void relocate_nodes(ModelNode *a3, ModelNode *a4, int a5, int n);
void send_test_models(short *p);
void send_words(int *a, int *b, int n);
void texture_load_piece(TextureJob *p, PackedTexture *q);
unsigned int texture_page_word(int a, unsigned int b);
void texture_send_list(int *p);

int tex_send_flag = 0;

int lzss_retry = 0;

int lzss_running = 0;

int lzss_miss = 0;

int dma_miss = 0;

int dma_vwait = 0;

/* Clears the queues of the texture loader. */
void texture_queues_init(void)
{
    int i;

    texture_queue_clear_first();
    for (i = 0; i <= 4; i++)
        texture_queue_clear(i);
    texture_queue_no = 0;
    lzss_running = 0;
    lzss_retry = 0;
}

/* Clears queue i. */
void texture_queue_clear(int i)
{
    texture_queues[i].head = 0;
    texture_queues[i].tail = 0;
}

/* Clears the queue that goes before the others. */
void texture_queue_clear_first(void)
{
    first_queue_write = 0;
    first_queue_read = 0;
}

/* Asks for texture set n: into queue f, or with -1 into the one that goes first. */
void texture_load(int n, int m, int *p, int f)
{
    int *q;
    int a, b, c, i, k;
    TextureJob *e;

    if (texture_retry_queue == f)
        lzss_retry = 0;
    if (f == -1) {
        texture_load_first(n, m, p, -1);
        return;
    }
    texture_queues[f].head = 0;
    texture_queues[f].tail = 0;
    q = &CROM_TEXTURES[CROM_TEXTURE_SETS[n * 2]];
    k = CROM_TEXTURE_SETS[n * 2 + 1];
    if (*q == 0x90000000) {
        texture_send_list(q);
        return;
    }
    i = texture_queues[f].head;
    while ((a = *q++) != -1) {
        b = *q++;
        c = *q++;
        if (p != 0)
            b = *p++;
        if (f == 1 || f == 4)
            b += 0x400;
        e = &texture_queues[f].jobs[i];
        e->data = a;
        e->place = b;
        e->size = c;
        e->bank = k;
        e->kind = m;
        i++;
        if (i >= 0x80)
            i = 0;
        if (i == texture_queues[f].tail) {
            texture_queue_clear(f);
            break;
        }
    }
    texture_queues[f].head = i;
}

/* Asks for texture set n in the queue that goes before the others. */
void texture_load_first(int n, int m, int *p, int f)
{
    int *q = &CROM_TEXTURES[CROM_TEXTURE_SETS[n * 2]];
    int b = CROM_TEXTURE_SETS[n * 2 + 1];
    int v = *q;
    int x, y;
    TextureJob *e;

    if (v == 0x90000000) {
        texture_send_list(q);
        return;
    }
    q++;
    while (v != -1) {
        x = *q++;
        y = *q++;
        if (p != 0)
            x = *p++;
        if (f == 1 || f == 4)
            x += 0x400;
        e = &texture_first_jobs[first_queue_write];
        e->data = v;
        e->place = x;
        e->size = y;
        e->bank = b;
        e->kind = m;
        first_queue_write++;
        if (first_queue_write > 0xFF)
            first_queue_write = 0;
        if (first_queue_write == first_queue_read) {
            texture_queue_clear_first();
            return;
        }
        v = *q++;
    }
}

int lzss_comp = 0;

/* What the loader of textures is doing

   The debug window TEX shows them: the most pieces unpacked in one frame, the queue being
   worked on (99 for none), time, runs, and whether a piece is on its way to the board. */

int lzss_max_comp = 0;

int texture_retry_queue = 99;

int dma_time = 0;

int tex_exec_count = 0;

int tex_trans = 0;

/* Loads textures in what is left of the frame. */
void texture_loader_run(void)
{
    if (load_in_spare_time != 0) {
        frame_time_us();
        tex_exec_count++;
        lzss_comp = 0;
        texture_loader_step();
        if (lzss_retry == 0) {
            lzss_comp = 1;
            while (tex_trans == 0 && frame_time_us() <= 0x40C7) {
                texture_loader_step();
                if (lzss_retry != 0) {
                    if (lzss_max_comp < lzss_comp)
                        lzss_max_comp = lzss_comp;
                    return;
                }
                lzss_comp++;
            }
            if (lzss_max_comp < lzss_comp)
                lzss_max_comp = lzss_comp;
            if (tex_trans == 1)
                tex_exec_count--;
        }
    } else {
        texture_loader_step();
        texture_loader_step();
        texture_loader_step();
    }
}

/* Loads one piece: from the first queue, else from the next of the other five. */
void texture_loader_step(void)
{
    TextureJob *e;
    int *q;
    int n;

    if (texture_loader_step_first() == 1) {
        tex_trans = 0;
        texture_queue_no = -1;
    } else {
        texture_queue_no++;
        if (texture_queue_no > 4)
            texture_queue_no = 0;
        n = texture_queues[texture_queue_no].tail;
        e = &texture_queues[texture_queue_no].jobs[n];
        q = e->data;
        if (n != texture_queues[texture_queue_no].head) {
            tex_trans = 0;
            texture_load_piece(e, q);
            if (lzss_retry != 0) {
                texture_retry_queue = texture_queue_no;
                texture_queue_no--;
            } else {
                texture_retry_queue = 0x63;
                n++;
                if (n >= 0x80)
                    n = 0;
                texture_queues[texture_queue_no].tail = n;
            }
        } else {
            texture_queue_clear(texture_queue_no);
            tex_trans = 1;
        }
    }
    texture_note_queues();
}

/* Loads a piece of the first queue. 0 if it is empty. */
int texture_loader_step_first(void)
{
    int *tbl = texture_first_jobs;
    int i = first_queue_read;
    int *a = &tbl[i * 4];
    int b = *a;

    if (i != first_queue_write) {
        texture_load_piece(a, b);
        if (lzss_retry == 0) {
            texture_retry_queue = 0x63;
            first_queue_read = first_queue_read + 1;
            if (first_queue_read > 0xff)
                first_queue_read = lzss_retry;
        }
        return 1;
    }
    texture_queue_clear_first();
    return 0;
}

/* Unpacks a piece of texture and sends it to the graphics board. It stops when the frame is over
   and goes on in the next. */
void texture_load_piece(TextureJob *p, PackedTexture *q)
{
    unsigned int n;

    if (load_in_spare_time != 0) {
        if (lzss_retry != 2) {
            crom_bank(p->bank);
            if (q->kind == 2)
                lzss_unpack(q->data, q->length, texture_buffer + 7);
            else if (q->kind == 0)
                copy_word_block(texture_buffer + 8, &q->length, ((p->size >> 1) + 2) >> 2);
            crom_bank(3);
        }
        if (lzss_retry == 1)
            return;
        n = frame_time_us();
        if (n <= 0x3DA7) {
            if (n <= 0x100E) {
                dma_vwait++;
                wait_frame_part();
            }
        } else {
            lzss_retry = 2;
            dma_miss++;
            return;
        }
    } else {
        crom_bank(p->bank);
        if (q->kind == 2)
            lzss_unpack(q->data, q->length, texture_buffer + 7);
        else if (q->kind == 0)
            copy_word_block(texture_buffer + 8, &q->length, ((p->size >> 1) + 2) >> 2);
        crom_bank(3);
    }
    texture_send(p->kind, p->place, p->size);
}

/* Sends n bytes of unpacked texture. */
void texture_send(int a, int b, unsigned int n)
{
    int t0, d;
    unsigned int *p;

    t0 = frame_time_us();
    p = texture_buffer;
    if (a == 2)
        p += 0x8000;
    STORE_LE32(p, n);
    b |= a;
    STORE_LE32(p + 1, b);
    dma_copy_and_wait(0x94000000, p, ((n >> 1) + 2) >> 2);
    real3d_flush(2);
    lzss_retry = 0;
    d = frame_time_us() - t0;
    if (d > dma_time)
        dma_time = d;
}

/* Sends a list of words, ended by -1, to the address in front of it. The words go to dma_buffer
   in the other byte order first, dma_copy_and_wait sends them. */
void texture_send_list(int *p)
{
    int n, i, v;
    unsigned int *q;

    wait_frame_part();
    n = *p++;
    q = dma_buffer;
    for (i = 0; (v = *p++) != -1; i++)
        STORE_LE32(q++, v);
    dma_copy_and_wait(n, dma_buffer, i);
    real3d_flush(2);
}

/* Has the board copy a texture from its own ROM: set i, entry j, or page k instead of the one in
   the list. */
void texture_send_vrom(int i, int j, int k)
{
    int idx, index, a, b, c;
    unsigned int *q;

    idx = CROM_TEXTURE_SETS[i * 2];
    if (CROM_TEXTURES[idx] != 0x90000000)
        return;
    wait_frame_part();
    q = dma_buffer;
    index = j * 3 + idx;
    b = CROM_TEXTURES[index + 2];
    a = CROM_TEXTURES[index + 1];
    c = CROM_TEXTURES[index + 3];
    if (k != -1)
        b = texture_page_word(k, b);
    STORE_LE32(q++, a);
    STORE_LE32(q++, b);
    STORE_LE32(q++, c);
    dma_copy_and_wait(0x90000000, dma_buffer, 3);
    real3d_flush(2);
}

/* The header word that puts a texture on page a of the texture memory. b keeps its upper part and
   the two fields for the size (w at bits 14-16, h at 17-19); half of a is split into two
   coordinates whose width depends on that size, and bit 20 says whether a is even. `one` is a
   variable: as a literal it is loaded after the first shift count. */
unsigned int texture_page_word(int a, unsigned int b)
{
    int x, w, h, one, m, k, t, m2, k2, t2;
    unsigned int r;

    r = b & 0xFFEFC000;
    w = (b >> 14) & 7;
    h = (b >> 17) & 7;
    x = a / 2;
    one = 1;
    m = ((one << (4 - h)) - 1) << (5 - h);
    k = one << ((4 - h) * 2 + 2);
    t = ((x & m) >> (5 - h)) | ((x & k) >> (6 - h));
    r |= ((t << w) | 0x60) << 7;
    m2 = (one << (5 - w)) - 1;
    k2 = one << ((4 - w) * 2 + 1);
    t2 = (x & m2) | ((x & k2) >> (4 - w));
    r |= 0x40 | (t2 << h);
    return r | ((~a & 1) << 20);
}

/* Notes for the debug window which queues still have something in them. */
void texture_note_queues(void)
{
    int i;

    tex_send_flag = 0;
    for (i = 0; i <= 4; i++)
        if (texture_queues[i].head != texture_queues[i].tail)
            tex_send_flag |= 1 << i;
    if (first_queue_write != first_queue_read)
        tex_send_flag |= 0x80000000;
}

/* The decoder of Okumura's LZSS.C, made to stop after a time slice and go on
   in the next call; after it a small function for the RAM objects. */

/* Unpacks LZSS data. It stops when the frame is over and goes on in the next call. */
void lzss_unpack(unsigned char *src, int n, unsigned char *dst)
{
    unsigned int i, flags;
    int r;

    lzss_running = 1;
    if (lzss_retry == 0) {
        n++;
        src++;
        dst++;
        for (i = 0; i < 0xFEE; i++)
            lzss_window[i] = 0;
        r = 0xFEE;
        flags = 0;
    } else {
        src = lzss_src;
        n = lzss_left;
        dst = lzss_dst;
        flags = lzss_flags;
        r = lzss_ring_pos;
    }
    for (;;) {
        unsigned int j, k;
        int c;

        if (((flags >>= 1) & 0x100) == 0) {
            GETC(c);
            flags = c | 0xFF00;
        }
        if (flags & 1) {
            GETC(c);
            *dst++ = c;
            lzss_window[r++] = c;
            r &= 0xFFF;
        } else {
            GETC(i);
            GETC(j);
            i |= (j & 0xF0) << 4;
            j = (j & 0xF) + 2;
            for (k = 0; k <= j; k++) {
                c = lzss_window[(i + k) & 0xFFF];
                *dst++ = c;
                lzss_window[r++] = c;
                r &= 0xFFF;
            }
        }
        if (load_in_spare_time == 0 || (frame_time_us(), frame_time_us() <= 0x40C8))
            continue;
        lzss_src = src;
        lzss_left = n;
        lzss_dst = dst;
        lzss_flags = flags;
        lzss_ring_pos = r;
        lzss_running = 0;
        lzss_retry = 1;
        lzss_miss++;
        return;
    }
    lzss_running = 0;
    lzss_retry = 0;
}

/* Empties the list of RAM objects for the DMA. Nothing calls it: ramobj and ramobj_step (src/asm/parts.s)
   do it themselves. */
void ramobj_clear_dma_list(void)
{
    ramobj_dma_end = ramobj_dma_list;
}

/* Sends the models of a list, ended by a negative number, to the graphics board, behind the first
   0x10000 words. The loaded value is the call's argument (it is loaded into r3), which is why the
   pointer steps apart from the load instead of with lhau. */
void send_models(short *p)
{
    short v;

    crom_bank(1);
    polygon_ram_next = 0x10000;
    while ((v = *p++) >= 0)
        send_model(v);
    crom_bank(3);
}

/* Sends model n to the graphics board: its nodes, then its polygons. The place of the polygons is
   read from the first record's by the number doubled, not as a part of record n. */
void send_model(int n)
{
    int cnt, src, dst, pos, k;

    cnt = (CROM_MODEL_DATA + n)->size;
    if (cnt != 0) {
        pos = polygon_ram_next;
        dst = ((model_addresses[n] & 0xFFFFFF) << 2) | 0x8C000000;
        src = CROM_MODEL_NODES[n] + (int)CROM_MODEL_FILES;
        next_node = src;
        k = count_nodes(0, 0);
        relocate_nodes(src, dma_buffer, pos, k);
        dma_copy_and_wait(dst, dma_buffer, k * 10);
        polygon_ram_next += cnt;
        send_words(((pos & 0xFFFFFF) << 2) | 0x98000000, (&CROM_MODEL_DATA->polygons)[n * 2], cnt);
    }
}

/* Counts the nodes of a model. They are 0x28 bytes each and stored in order at next_node: each call
   takes the next one. Bit 0x1000000 says in the first of its little-endian words that no node hangs
   on it, in the second that it is the last on its level.
   The count is the return value: each call's result goes straight back in as the next call's first
   argument, which is why r3 is not set again for the second call. */
int count_nodes(int n, int d)
{
    ModelNode *p = next_node;
    unsigned int a = LOAD_LE32(&p->polygons);
    unsigned int b = LOAD_LE32(&p->next);

    next_node = p + 1;
    n++;
    if (!(a & 0x1000000))
        n = count_nodes(n, d + 1);
    if (!(b & 0x1000000))
        n = count_nodes(n, d);
    return n;
}

/* Copies the nodes of a model and sets the addresses of its polygons to where they go. */
void relocate_nodes(ModelNode *a3, ModelNode *a4, int a5, int n)
{
    int i;
    unsigned int acc, x, res;

    acc = 0;
    for (i = 0; i < n; i++, a4++, a3++) {
        copy_word_block(a4, a3, 10);
        x = LOAD_LE32(&a4->polygons);
        relocated_from = x;
        if (x & 0x1000000) {
            if (acc == 0)
                acc = x & 0xFFFFFF;
            res = x - acc + a5;
            relocated_to = res;
            STORE_LE32(&a4->polygons, res);
        }
    }
}

/* Sends n words to the graphics board, 0x8000 in a frame. */
void send_words(int *a, int *b, int n)
{
    int i;
    int m;
    int r;

    m = n / 0x8000;
    r = n % 0x8000;
    for (i = 0; i < m; i++) {
        wait_vblank();
        dma_copy_and_wait(a, b, 0x8000);
        real3d_flush(2);
        b += 0x8000;
        a += 0x8000;
    }
    wait_vblank();
    dma_copy_and_wait(a, b, r);
    real3d_flush(2);
}

/* Sends all models of the program to the graphics board, behind the first 0x10000 words. Nothing
   calls it. The count is read into a local before end_frame because the code loads it there and
   keeps it across the calls. */
void send_all_models(void)
{
    int i, n;

    crom_bank(1);
    polygon_ram_next = 0x10000;
    n = CROM_MODEL_COUNT;
    end_frame();
    for (i = 0; i < n; i++)
        if (CROM_MODEL_DATA[i].size)
            send_model(i);
    crom_bank(3);
}

/* Draws the model of the window POLYGON_TEST. */
void polygon_test_step(void)
{
    /* The frame (0x40C0) has room for 0x40A0 bytes below s that the code
       never touches: an unused local buffer, kept for the layout. */
    char buf[0x40A0];
    struct { short a; short b; } s;
    short *p = (short *)&loc_or_pol_num;

    if (CROM_MODEL_DATA[loc_or_pol_num].size != 0) {
        s.a = p[1];
        s.b = -1;
        send_test_models(&s);
    }
    pmg_push_state();
    mtx_push();
    mtx_identity();
    view_set_matrix();
    view_set_priority(3);
    pmg_open_node();
    mtx_translate(test_model_x, test_model_y, test_model_z);
    mtx_rot_z_back((unsigned short)vol2 << 8);
    mtx_rot_y_back((unsigned short)vol1 << 8);
    mtx_rot_x_back((unsigned short)vol0 << 8);
    pmg_draw_model(loc_or_pol_num);
    mtx_pop();
    pmg_pop_state();
}

/* The same as send_models for the window POLYGON_TEST, to the beginning of the polygon memory. */
void send_test_models(short *p)
{
    short v;

    crom_bank(1);
    polygon_ram_next = 0;
    while ((v = *p++) >= 0)
        send_model(v);
    crom_bank(3);
}
