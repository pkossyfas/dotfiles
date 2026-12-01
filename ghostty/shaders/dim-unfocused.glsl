// Grays out the terminal when it is not focused (like iTerm2's "Dim Background Windows").
// Blends every pixel toward mid-gray: #282a36 background -> ~#3a3b45, text slightly dimmed.
// Tune DIM_AMOUNT: 0.0 = no effect, higher = grayer/lighter.
const float DIM_AMOUNT = 0.20;

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec4 color = texture(iChannel0, fragCoord / iResolution.xy);
    if (iFocus > 0) {
        fragColor = color;
    } else {
        fragColor = vec4(mix(color.rgb, vec3(0.5), DIM_AMOUNT), color.a);
    }
}
