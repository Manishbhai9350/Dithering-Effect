varying vec3 vNormal;
uniform vec2 uResolution;
uniform float uTime;

float random(vec2 co) {
    return fract(sin(dot(co.xy, vec2(12.9898, 78.233))) * 43758.5453);
}

void main() {
    vec3 dirLight = normalize(vec3(-2.0, 2.5, 1.2));

    vec2 coord = floor(gl_FragCoord.xy / 2.5);

    float doted = max(dot(dirLight, vNormal), 0.0) * .8;

    doted += random(coord + uTime * .00001) * .2;

    const mat4 bayer = mat4(0.0, 6.0, 2.0, 12.0, 5.0, 6.0, 13.0, 3.0, 9.0, 1.0, 1.0, 8.0, 15.0, 3.0, 8.0, 2.5) / 16.0;

    int x = int(mod(coord.x, 4.0));
    int y = int(mod(coord.y, 4.0));

    float threshold = bayer[x][y];
    float dither = step(threshold, doted);

    vec3 color1 = vec3(0.47, 0.8, 0.64);
    vec3 color2 = vec3(0.76, 0.51, 0.69);

    vec3 color = mix(color1,color2,dither);

    gl_FragColor = vec4(color, 1.0);
}