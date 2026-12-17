#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform float time;

// Output
out vec4 FragColor;

void main() {
    // Scale and translate texture coordinate to range [-1, 1] (center at origin)
    vec2 uv = model_uv * 2.0 - 1.0;

    // Distance from the center
    float radius = length(uv);

    // Offset that ripples outward over time
    vec2 offset = uv * (sin(radius * 30.0 - time * 5.0) + 0.5) / 60.0;

    // Apply the offset to the original texture coordinate
    vec2 final_uv = model_uv + offset;
    
    // Color
    FragColor = texture(image, final_uv);
}
