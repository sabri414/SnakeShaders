#version 330 compatibility

uniform float uPigD;   // bulge center along X
uniform float uPigH;   // bulge height
uniform float uTime;

out vec3 vN;
out vec3 vL;
out vec3 vE;

const vec3 LIGHTPOS = vec3(10.0, 10.0, 5.0);

void main()
{
    vec3 vert = gl_Vertex.xyz;

    // distance from bulge center
    float dist = abs(vert.x - uPigD);

    // smooth Gaussian-like falloff
    float width = 3.0;
    float influence = exp(-pow(dist / width, 2.0));

    // apply the bulge by scaling y/z
    vert.yz *= (1.0 + uPigH * influence);

    // compute lighting vectors
    vec4 ECposition = gl_ModelViewMatrix * vec4(vert, 1.0);
    vN = normalize(gl_NormalMatrix * gl_Normal);
    vL = LIGHTPOS - ECposition.xyz;
    vE = -ECposition.xyz;

    gl_Position = gl_ModelViewProjectionMatrix * vec4(vert, 1.0);
}
