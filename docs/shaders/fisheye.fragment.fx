#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Scale and translate texture coordinate to range [-1, 1] (center at origin)
    vec2 uv = model_uv * 2.0 - 1.0;

    // Convert to polar coordinates and distort the radius
    float theta = atan(uv.y, uv.x);
    float radius = pow(length(uv), 1.5);

    // Back to Cartesian coordinates
    vec2 fish_uv = vec2(radius * cos(theta), radius * sin(theta));

    // Scale and translate back to range [0, 1]
    vec2 final_uv = 0.5 * (fish_uv + 1.0);

    // Color
    FragColor = texture(image, final_uv);
}
