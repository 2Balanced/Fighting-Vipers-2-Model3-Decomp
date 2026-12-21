/* FUNC 0x56814 0x114 */
extern int CROM_MODEL_DATA[];
extern int CROM_MODEL_NODES[], model_addresses[];
extern char CROM_MODEL_FILES[];
extern int next_node, polygon_ram_next;
extern int dma_buffer[];
extern int count_nodes();
extern void relocate_nodes(int, int *, int, int);
extern void dma_copy_and_wait(int, int *, int);
extern void send_words(int, int *, int);

/* Sends model n to the graphics board: its nodes, then its polygons. */
void send_model(int n)
{
    int cnt, src, dst, pos, k;

    cnt = CROM_MODEL_DATA[n * 2];
    if (cnt != 0) {
        pos = polygon_ram_next;
        dst = ((model_addresses[n] & 0xFFFFFF) << 2) | 0x8C000000;
        src = CROM_MODEL_NODES[n] + (int)CROM_MODEL_FILES;
        next_node = src;
        k = count_nodes(0, 0);
        relocate_nodes(src, dma_buffer, pos, k);
        dma_copy_and_wait(dst, dma_buffer, k * 10);
        polygon_ram_next += cnt;
        send_words(((pos & 0xFFFFFF) << 2) | 0x98000000, (int *)CROM_MODEL_DATA[n * 2 + 1], cnt);
    }
}
