varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_time;        // seconds
uniform vec2  u_resolution;  // native game resolution in pixels

// ---- tweakables ----
const float DITHER_LEVELS = 20.0;  // colour steps per channel; lower = crunchier
const float DITHER_AMOUNT = 1.0;   // 0 = plain posterize, 1 = full Bayer dither
const float CHROMA_EDGE   = 2.0;   // px of permanent fringe in the screen corners
const float CHROMA_BURST  = 2.0;   // px of fringe during a burst
const float BURST_EVERY   = 6.0;   // seconds per burst window
const float BURST_CHANCE  = 0.6;   // chance a window actually fires
const float TEAR          = 1.0;   // px of row jitter inside a burst (0 = off)
const float GRAIN         = 0.002;
const float VIGNETTE      = 0.2;
const float DESATURATE    = 0.0;
const float CONTRAST      = 0.3;
const float FLICKER       = 0.0002;

float hash(vec2 p)
{
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

// 4x4 Bayer matrix without arrays
float bayer2(vec2 a) { a = floor(a); return fract(a.x * 0.5 + a.y * a.y * 0.75); }
float bayer4(vec2 a) { return bayer2(a * 0.5) * 0.25 + bayer2(a); }

void main()
{
    vec2 texel = 1.0 / u_resolution;
    vec2 px    = floor(v_vTexcoord * u_resolution);
    vec2 uv    = (px + 0.5) * texel;
    vec2 c     = uv - 0.5;
    float edge = dot(c, c) * 2.0;

    float id    = floor(u_time / BURST_EVERY);
    float t     = u_time - id * BURST_EVERY;
    float fires = step(1.0 - BURST_CHANCE, hash(vec2(id, 3.0)));
    float start = hash(vec2(id, 7.0)) * (BURST_EVERY - 0.5);
    float env   = smoothstep(0.0, 0.05, t - start) * (1.0 - smoothstep(0.2, 0.4, t - start));
    float bandY = hash(vec2(id, 11.0));
    float bandH = mix(0.06, 0.22, hash(vec2(id, 19.0)));
    float burst = fires * env * (1.0 - smoothstep(bandH * 0.5, bandH, abs(uv.y - bandY)));

    float row = hash(vec2(floor(px.y * 0.5), id)) - 0.5;
    uv.x += floor(row * 2.0 * TEAR * burst + 0.5) * texel.x;

    vec2 shift = c * edge * 2.0 * CHROMA_EDGE;
    shift.x   += burst * CHROMA_BURST;
    shift     *= texel;

    vec4 base = texture2D(gm_BaseTexture, uv);
    vec3 col  = vec3(texture2D(gm_BaseTexture, uv + shift).r,
                     base.g,
                     texture2D(gm_BaseTexture, uv - shift).b);

    float luma = dot(col, vec3(0.299, 0.587, 0.114));
    col  = mix(col, vec3(luma), DESATURATE);
    col *= mix(vec3(0.92, 1.0, 1.08), vec3(1.05, 1.0, 0.93), smoothstep(0.0, 0.7, luma));
    col  = mix(col, col * col * (3.0 - 2.0 * col), CONTRAST);

    col *= 1.0 - VIGNETTE * smoothstep(0.25, 1.0, edge);

    float frame = mod(floor(u_time * 12.0), 64.0);
    col += (hash(px + frame * vec2(17.0, 31.0)) - 0.5) * GRAIN;
    col *= 1.0 + (hash(vec2(frame, 1.0)) - 0.5) * FLICKER;

    float threshold = (bayer4(px) - 0.46875) * DITHER_AMOUNT;
    col = floor(col * DITHER_LEVELS + 0.5 + threshold) / DITHER_LEVELS;

    gl_FragColor = v_vColour * vec4(clamp(col, 0.0, 1.0), base.a);
}