/* FUNC 0x587C8 0xBC */
extern float rsqrt_fast(float);

/* Moves a point towards another until they are at most r apart. */
float keep_within(float *out, float x, float y, float z,
              float cx, float cy, float cz, float r)
{
    float dx = x - cx;
    float dy = y - cy;
    float dz = z - cz;
    float d = dx * dx + dy * dy + dz * dz;

    if (d > r * r) {
        d = r * rsqrt_fast(d);
        x = d * dx + cx;
        y = d * dy + cy;
        z = d * dz + cz;
    }
    out[0] = x;
    out[1] = y;
    out[2] = z;
    return d;
}
