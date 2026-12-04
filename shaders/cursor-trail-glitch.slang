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
static const float BOX_PAD_X    = 7.0;  // ancho extra alrededor del cursor (util para beam)
static const float BOX_PAD_Y    = 2.0;  // alto extra arriba/abajo
static const float TRAIL_RADIUS = 5.0;  // grosor del rastro en saltos largos
static const float BAND_HEIGHT  = 8.0;   // alto de cada banda horizontal
static const float SLICE_SHIFT  = 11.0;  // desplazamiento lateral de las bandas
static const float RGB_SPLIT_PX = 4.5;   // desfase de bordes cyan / magenta
static const float DARK_OPACITY = 0.90;  // solidez del cuerpo oscuro
static const float BAR_HEIGHT   = 2.5;   // alto de tiras horizontales salientes
static const float BAR_REACH    = 24.0;  // alcance maximo de tiras salientes
static const float PARTICLE_SIZE = 3.0;  // tamano en px de micro-particulas
static const float IDLE_RADIUS = 10.0; // radio de particulas en reposo 
static const float IDLE_SIZE = 2.5; // tamaño de las particulas en reposo
static const float BLINK_PERIOD = 1.0; // ciclo de parpadeo en segundos 

static float
hash11(float p) {
    p = frac(p * 0.1031);
    p *= p + 33.33;
    p *= p + p;
    return frac(p);
}

static float
hash21(float2 p) {
    float3 p3 = frac(float3(p.xyx) * float3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yzx + 33.33);
    return frac((p3.x + p3.y) * p3.z);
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
    if (dot(d.cursor_trail_edge, d.cursor_trail_edge) <= 1e-6) return color;

    float age = clamp((d.timestamp - d.cursor_trail_change_time) / DURATION, 0.0, 1.0);

    float moving = d.cursor_trail_state;
    float fade = (1.0 - age) * moving;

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

    float3 outRgb = color.rgb;

    // la madre del desplazamiento horizontal 

    if (fade > 0.0) {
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

        // Tiras horizontales salientes (cyan / magenta)
        float barRow  = floor(px.y / BAR_HEIGHT);
        float barRnd  = hash11(barRow * 13.37 + seed);
        float isBar   = step(0.86, barRnd);
        float barLen  = hash11(barRow * 7.91 + seed) * BAR_REACH * (1.0 - age * 0.5);
        float barMask = isBar * (1.0 - smoothstep(0.0, 1.5, distDark - barLen)) * step(0.0, distDark);
        float3 barCol = lerp(COL_CYAN.rgb, COL_MAGENTA.rgb, step(0.5, hash11(barRow * 3.17 + seed)));
        // Micro-particulas pixeladas en los bordes del rastro
        float2 cell    = floor(px / PARTICLE_SIZE);
        float pRnd     = hash21(cell + seed);
        float nearEdge = (1.0 - smoothstep(3.0, 22.0, distDark)) * step(0.0, distDark);
        float pMask    = step(0.92, pRnd) * nearEdge;
        float pPick    = hash21(cell * 1.9 + seed);
        float3 pCol    = lerp(COL_CYAN.rgb, COL_MAGENTA.rgb, step(0.5, pPick));
        pCol           = lerp(pCol, float3(1.0, 1.0, 1.0), step(0.88, pPick));

        // Componer todas las capas primero y aplicar fade al final
        float3 glitchRgb = color.rgb;
        glitchRgb = lerp(glitchRgb, barCol,          barMask);
        glitchRgb = lerp(glitchRgb, COL_CYAN.rgb,    cyanMask);
        glitchRgb = lerp(glitchRgb, COL_MAGENTA.rgb, magMask);
        glitchRgb = lerp(glitchRgb, COL_DARK.rgb,    darkMask * DARK_OPACITY);
        glitchRgb = lerp(glitchRgb, pCol,            pMask);

        outRgb = lerp(color.rgb, glitchRgb, fade);
    } else {
        // Modo reposo: particulas minimas pulsando con el blink del cursor
        float idleBox   = sdBox(px, curCenter, curHext + float2(IDLE_RADIUS, IDLE_RADIUS));
        float idleZone  = (1.0 - smoothstep(0.0, 4.0, idleBox)) * step(0.0, sdBox(px, curCenter, curHext));
        float idleSeed  = floor(d.timestamp * 8.0) * 0.37;
        float2 idleCell = floor(px / IDLE_SIZE);
        float idleRnd   = hash21(idleCell + idleSeed);
        float blinkPulse = 0.5 + 0.5 * sin(d.timestamp * 6.2831853 / BLINK_PERIOD);
        float idleMask  = step(0.955, idleRnd) * idleZone * blinkPulse;
        float3 idleCol  = lerp(COL_CYAN.rgb, COL_MAGENTA.rgb, step(0.5, hash21(idleCell * 2.3 + idleSeed)));
        outRgb = lerp(outRgb, idleCol, idleMask * 0.85);
    } 
 
    // coso que Protege el cursor real encima del efecto
    float insideCursor = step(d.cursor_trail_edge.x, t.pos.x) * step(t.pos.x, d.cursor_trail_edge.y)
                       * step(d.cursor_trail_edge.w, t.pos.y) * step(t.pos.y, d.cursor_trail_edge.z);
    outRgb = lerp(outRgb, color.rgb, insideCursor);

    return float4(outRgb, color.a);
}
