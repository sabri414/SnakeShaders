#version 330 compatibility

uniform float uKa = 0.2;
uniform float uKd = 0.6;
uniform float uKs = 0.4;
uniform float uShininess = 32.0;

in vec3 vN;
in vec3 vL;
in vec3 vE;

out vec4 fragColor;

const vec3 COLOR = vec3(0.4, 0.8, 0.3);
const vec3 SPEC = vec3(1.0, 1.0, 1.0);

void main() {
    vec3 N = normalize(vN);
    vec3 L = normalize(vL);
    vec3 E = normalize(vE);
    vec3 R = reflect(-L, N);

    // Phong lighting
    vec3 ambient = uKa * COLOR;
    float d = max(dot(N, L), 0.0);
    vec3 diffuse = uKd * d * COLOR;
    float s = (d > 0.0) ? pow(max(dot(R, E), 0.0), uShininess) : 0.0;
    vec3 specular = uKs * s * SPEC;

    fragColor = vec4(ambient + diffuse + specular, 1.0);
}
