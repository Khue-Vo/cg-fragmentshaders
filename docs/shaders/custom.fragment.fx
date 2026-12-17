#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

// Custom effect: Chromatic Aberration
// The red, green, and blue color components are looked up at slightly
// different texture coordinates, so the colors separate. The separation is
// zero at the center of the image and grows toward the edges.
void main() {
    // Scale and translate texture coordinate in the range [-1.0, 1.0]
    vec2 texture_coordinate = model_uv * 2.0 - 1.0;

    // Calculate radius = magnitude of texture coordinate
    float radius = length(texture_coordinate);

    // Calculate texture coordinate offset 
    float strength = 0.015;
    vec2 offset = texture_coordinate * radius * strength;

    // red shifted outward, green unchanged, blue shifted inward.
    float red   = texture(image, clamp(model_uv + offset, 0.0, 1.0)).r;
    float green = texture(image, model_uv).g;
    float blue  = texture(image, clamp(model_uv - offset, 0.0, 1.0)).b;

    // Color
    FragColor = vec4(red, green, blue, 1.0);
}
