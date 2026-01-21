void MainImage ( out vec4 fragColor, in vec2 FragCoord ) {
    vec2 uv = fragCoord/iResolution.xy;
    uv = uv - 0.5;
    uv.x *= iResolution.x/iResolution.y;
    float dist = length(uv);
    float radius = 0.3 + 0.1 * sin(iTime * 2.0);
    float shape = 1.0 - step(radius, dist);
    vec3 col = vec3(1.0, 0.2, 0.3) * shape;
    fragColor = vec4(col, 1.0);
}
