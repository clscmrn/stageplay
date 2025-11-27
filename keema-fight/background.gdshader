shader_type canvas_item;

uniform float stripes = 6.0;
uniform float stripe_thickness = 0.2;
uniform vec3 stripe_color : source_color = vec3(0.59, 0.98, 0.69);
uniform vec3 background_color : source_color = vec3(0.0, 0.0, 0.0);
uniform float rotation = 0.0;
uniform float wobble_strength = 0.05;
uniform float osc_strength = 0.2;

vec2 rot(vec2 uv, float angle) {
    float s = sin(angle);
    float c = cos(angle);
    mat2 rotation_matrix = mat2(vec2(c, s), vec2(-s, c));
    return uv * rotation_matrix;
}

void fragment() {
    // Local UVs (tied to node geometry)
    vec2 uv = UV - 0.5;

    // Apply rotation with wobble
    uv = rot(uv, rotation + sin(TIME) * wobble_strength);

    // Vertical oscillation
    float osc = sin(uv.x * 10.0 + TIME) * osc_strength;
    uv.y += osc;

    // Stripe pattern
    float stripe_pos = fract(uv.y * stripes);
    float mask = smoothstep(0.0, stripe_thickness, stripe_pos);

    // Final color
    vec3 final_color = mix(background_color, stripe_color, mask);
    COLOR = vec4(final_color, 1.0);
}
