vec4 open_color(vec3 coords_geo, vec3 size_geo) {
    float p = niri_clamped_progress;

    float slide_px = (1.0 - p) * 60.0;
    float slide_geo = slide_px / max(size_geo.x, 1.0);

    float scale = 0.985 + 0.015 * p;

    vec2 uv = coords_geo.xy;
    uv -= vec2(0.5, 0.5);
    uv /= scale;
    uv += vec2(0.5, 0.5);

    uv.y -= slide_geo;

    vec3 coords_tex = niri_geo_to_tex * vec3(uv, 1.0);
    vec4 color = texture2D(niri_tex, coords_tex.st);

    color *= p;

    return color;
}
