#language slang 2026
// cursor-trail-glitch - efecto Glitch + particulas
// licencia MIT - Djxs4n

import kitty_custom_shader_types;

// Paleta de color toad chula 
static const float4 COL_DARK    = float4(0.002843, 0.003937, 0.016807, 1.0);
static const float4 COL_MAGENTA = float4(0.930111, 0.001357, 0.376262, 1.0);
static const float4 COL_CYAN    = float4(0.0,      1.0,      1.0,      1.0);

// Parametros tuneables (en segundos / pixeles)
static const float DURATION     = 0.35;
static const float BOX_PAD_X    = 26.0;  // ancho extra alrededor del cursor (util para beam)
static const float BOX_PAD_Y    = 14.0;  // alto extra arriba/abajo
static const float TRAIL_RADIUS = 10.0;  // grosor del rastro en saltos largos
static const float BAND_HEIGHT  = 8.0;   // alto de cada banda horizontal
static const float SLICE_SHIFT  = 16.0;  // desplazamiento lateral de las bandas
static const float RGB_SPLIT_PX = 6.0;   // desfase de bordes cyan / magenta
static const float DARK_OPACITY = 0.90;  // solidez del cuerpo oscuro

static float
hash11(float p) {
    p = frac(p * 0.1031);
    p *= p + 33.33;
    p *= p + p;
    return frac(p);
}

static float
sdBox(float2 p, float2 center, float2 hext) {
    float2 d = abs(p - center) - hext;
    return length(max(d, float2(0.0))) + min(max(d.x, d.y), 0.0);
}

static float
segDist(float2 p, float2 a, float2 b) {
    float2 ab = b - a;
    float t = clamp(dot(p - a, ab) / max(dot(ab, ab), 1e-7), 0.0, 1.0);
    return length(p - (a + ab * t));
}

// chingadera de la distancia combinada al bloque del cursor y al segmento del rastro
static float
glitchAreaDist(float2 p, float2 curCenter, float2 prevCenter, float2 curHext) {
    float boxD   = sdBox(p, curCenter, curHext + float2(BOX_PAD_X, BOX_PAD_Y));
    float trailD = segDist(p, prevCenter, curCenter) - TRAIL_RADIUS;
    return min(boxD, trailD);
}

public float4
fragment_main(float4 color, KittyTextures t, KittyCustomShaderData d) {
    float age = clamp((d.timestamp - d.cursor_trail_change_time) / DURATION, 0.0, 1.0);
    if (age >= 1.0) return color;

    float moving = d.cursor_trail_state;
    float fade = (1.0 - age) * moving;
    if (fade <= 0.0) return color;

    float2 pixelDims = float2(d.viewport_size_pixels) * t.viewport.zw;
    float2 px = t.pos * pixelDims;
    float seed = floor(d.cursor_trail_change_time * 1000.0) * 0.013;

    // Geometria del cursor actual y anterior en pixeles
    float2 curCenter = float2(
        (d.cursor_trail_edge.x + d.cursor_trail_edge.y) * 0.5,
        (d.cursor_trail_edge.z + d.cursor_trail_edge.w) * 0.5
    ) * pixelDims;

    float2 curHext = float2(
        (d.cursor_trail_edge.y - d.cursor_trail_edge.x) * 0.5,
        (d.cursor_trail_edge.z - d.cursor_trail_edge.w) * 0.5
    ) * pixelDims;

    float hasPrev = step(1e-6, dot(d.cursor_trail_prev_edge, d.cursor_trail_prev_edge));
    float2 prevCenterRaw = float2(
        (d.cursor_trail_prev_edge.x + d.cursor_trail_prev_edge.y) * 0.5,
        (d.cursor_trail_prev_edge.z + d.cursor_trail_prev_edge.w) * 0.5
    ) * pixelDims;
    float2 prevCenter = lerp(curCenter, prevCenterRaw, hasPrev);

    // la madre del desplazamiento horizontal
    float band = floor(px.y / BAND_HEIGHT);
    float bRand = hash11(band + seed) * 2.0 - 1.0;
    float fineRand = hash11(floor(px.y / 3.0) + seed * 1.7) * 2.0 - 1.0;
    float bandShift = (bRand * 0.75 + fineRand * 0.25) * SLICE_SHIFT * (1.0 - age * 0.4);

    // coso del efecto que avalua las 3 capas desfasadas 
    float distDark    = glitchAreaDist(px + float2(bandShift, 0.0), curCenter, prevCenter, curHext);
    float distCyan    = glitchAreaDist(px + float2(bandShift + RGB_SPLIT_PX, -1.5), curCenter, prevCenter, curHext);
    float distMagenta = glitchAreaDist(px + float2(bandShift - RGB_SPLIT_PX,  1.5), curCenter, prevCenter, curHext);

    float darkMask = 1.0 - smoothstep(0.0, 1.5, distDark);
    float cyanMask = 1.0 - smoothstep(0.0, 1.5, distCyan);
    float magMask  = 1.0 - smoothstep(0.0, 1.5, distMagenta);

    float3 outRgb = color.rgb;
    outRgb = lerp(outRgb, COL_CYAN.rgb,    cyanMask * fade);
    outRgb = lerp(outRgb, COL_MAGENTA.rgb, magMask  * fade);
    outRgb = lerp(outRgb, COL_DARK.rgb,    darkMask * DARK_OPACITY * fade);

    // coso que Protege el cursor real encima del efecto
    float insideCursor = step(d.cursor_trail_edge.x, t.pos.x) * step(t.pos.x, d.cursor_trail_edge.y)
                       * step(d.cursor_trail_edge.w, t.pos.y) * step(t.pos.y, d.cursor_trail_edge.z);
    outRgb = lerp(outRgb, color.rgb, insideCursor);

    return float4(outRgb, color.a);
}
