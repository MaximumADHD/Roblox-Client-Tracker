#version 150

#extension GL_ARB_shading_language_include : require
#include <Globals.h>
#include <Params.h>
uniform vec4 CB0[62];
uniform vec4 CB1[22];
in vec3 POSITION;
in vec2 TEXCOORD0;
out vec3 VARYING0;
out vec2 VARYING1;
out vec4 VARYING2;

void main()
{
    vec4 v0 = vec4(POSITION, 1.0) * mat4(CB1[0], CB1[1], CB1[2], CB1[3]);
    vec3 v1 = v0.xyz;
    vec3 v2 = v1 * mat3(vec3(CB0[58].xyz), vec3(CB0[59].xyz), vec3(CB0[60].xyz));
    bvec3 v3 = bvec3(!(CB0[58].x == 2.0));
    vec3 v4 = vec3(v3.x ? v2.x : v1.x, v3.y ? v2.y : v1.y, v3.z ? v2.z : v1.z);
    vec4 v5 = vec4(v0.xyz, 1.0) * mat4(CB1[4], CB1[5], CB1[6], CB1[7]);
    v5.z = 0.0;
    gl_Position = v5;
    VARYING0 = v4;
    VARYING1 = TEXCOORD0;
    VARYING2 = mix(CB1[13], CB1[12], vec4(clamp(v4.y * 0.0005882352706976234912872314453125, 0.0, 1.0)));
}

