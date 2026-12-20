#version 300 es
// Digital-vibrance style boost: raises saturation more on dull colors than on already saturated ones.
precision highp float;
in vec2 v_texcoord;
uniform sampler2D tex;
out vec4 fragColor;

const float VIBRANCE = 0.35;
const vec3 LUMA = vec3(0.2126, 0.7152, 0.0722);

void main() {
    vec4 pixel = texture(tex, v_texcoord);
    float luma = dot(pixel.rgb, LUMA);
    float saturation = max(pixel.r, max(pixel.g, pixel.b)) - min(pixel.r, min(pixel.g, pixel.b));
    float boost = 1.0 + VIBRANCE * (1.0 - saturation);
    fragColor = vec4(clamp(mix(vec3(luma), pixel.rgb, boost), 0.0, 1.0), pixel.a);
}
