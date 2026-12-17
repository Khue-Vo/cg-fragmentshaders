#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Get the original color
    vec4 color = texture(image, model_uv);

    // Quantize each channel to a small number of levels
    float levels = 4.0;
    vec3 toon = round(color.rgb * levels) / levels;

    // Color
    FragColor = vec4(toon, color.a);
}
