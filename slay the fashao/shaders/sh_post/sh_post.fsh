//
// sh_post - the game's single post-process pass.
// Death tint + impact flash (taken over from sh_effects), chroma shift with
// occasional bursts, pattern dither and grain.
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec3  u_tint;        // death tint colour
uniform float u_amount;      // death tint strength, 0..1
uniform float u_impact;      // 1 on impact frames, otherwise 0
uniform float u_time;        // seconds
uniform vec2  u_resolution;  // application surface size in pixels

const float PIXEL_SIZE    = 1.0;   // size of effect pixels in game pixels (1, 2, 4)

const float DITHER_LEVELS = 24.0;  // pattern strength: lower = stronger
const float DITHER_HARD   = 1.0;   // 0 = soft pattern (never steps), 1 = hard colour steps

const float GRAIN         = 0.01;  // opacity of the noise (light specks on dark, dark on light)
const float GRAIN_FPS     = 3.0;  // how often the noise changes

const float CHROMA_EDGE   = 1.5;   // permanent fringe at the screen corners, in effect pixels
const float CHROMA_REACH  = 0.25;   // how far that fringe extends inward: 0 = none, 1 = to the centre
const float CHROMA_BURST  = 2.0;   // fringe during a burst, in effect pixels
const float BURST_EVERY   = 6.0;   // seconds per burst window
const float BURST_CHANCE  = 0.6;   // chance a window actually fires
const float TEAR          = 1.0;   // row jitter inside a burst, in effect pixels (0 = off)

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
    vec2  texel = 1.0 / u_resolution;
    vec2  cell  = floor(v_vTexcoord * u_resolution / PIXEL_SIZE);   // effect pixel
    vec2  c     = (cell + 0.5) * PIXEL_SIZE * texel - 0.5;          // its position, centre = 0
    float len   = length(c);

    // occasional burst: a short pulse in a random horizontal band ----
    float id    = floor(u_time / BURST_EVERY);
    float t     = u_time - id * BURST_EVERY;
    float fires = step(1.0 - BURST_CHANCE, hash(vec2(id, 3.0)));
    float start = hash(vec2(id, 7.0)) * (BURST_EVERY - 0.5);
    float env   = smoothstep(0.0, 0.05, t - start) * (1.0 - smoothstep(0.2, 0.4, t - start));
    float bandY = hash(vec2(id, 11.0));
    float bandH = mix(0.06, 0.22, hash(vec2(id, 19.0)));
    float burst = fires * env * (1.0 - smoothstep(bandH * 0.5, bandH, abs(c.y + 0.5 - bandY)));

    // The image itself is sampled exactly where the game would sample it without this shader.
    vec2  uv  = v_vTexcoord;
    float row = hash(vec2(floor(cell.y * 0.5), id)) - 0.5;
    uv.x += floor(row * 2.0 * TEAR * burst + 0.5) * PIXEL_SIZE * texel.x;

    // chroma shift: radial fringe from the corners inward, horizontal during a burst ----
    float reach = clamp((len / 0.7071 - (1.0 - CHROMA_REACH)) / max(CHROMA_REACH, 0.001), 0.0, 1.0);
    vec2  shift = c / max(len, 0.0001) * ceil(reach * CHROMA_EDGE);
    shift.x    += burst * CHROMA_BURST;
    shift       = floor(shift + 0.5) * PIXEL_SIZE * texel;          // whole effect pixels only

    vec3 col = vec3(texture2D(gm_BaseTexture, uv + shift).r,
                    texture2D(gm_BaseTexture, uv).g,
                    texture2D(gm_BaseTexture, uv - shift).b);

    // red death tint:
    float lum = dot(col, vec3(0.299, 0.587, 0.114));
    col = mix(col, u_tint * lum * 1.5, u_amount);
    col = mix(col, vec3(1.0 - lum), u_impact);
    col = clamp(col, 0.0, 1.0);

    // dither:
    // At DITHER_HARD = 0 this only ADDS a fixed Bayer pattern (up to half a level),
    // so a change in the image comes out exactly as large as it went in.
    // The pattern fades out at pure black and pure white so both stay clean.
    float threshold = bayer4(cell) - 0.46875;
    vec3  ends      = clamp(min(col, 1.0 - col) * DITHER_LEVELS, 0.0, 1.0);
    vec3  level     = col * DITHER_LEVELS + threshold * ends;
    float width     = max(1.0 - DITHER_HARD, 0.001);
    col = (floor(level) + clamp((fract(level) - 0.5) / width + 0.5, 0.0, 1.0)) / DITHER_LEVELS;

    // grain
    float frame = mod(floor(u_time * GRAIN_FPS), 64.0);
    col = mix(col, 1.0 - col, hash(cell + frame * vec2(17.0, 31.0)) * GRAIN);

    gl_FragColor = vec4(col, 1.0);
}