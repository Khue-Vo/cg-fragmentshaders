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

    // Convert to luminance (perceptual weights for R, G, B)
    float luminance = 0.299 * color.r + 0.587 * color.g + 0.114 * color.b;

    // Color
    FragColor = vec4(vec3(luminance), color.a);
}
