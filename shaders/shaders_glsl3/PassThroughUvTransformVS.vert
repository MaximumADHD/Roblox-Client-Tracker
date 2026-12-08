#version 150

#extension GL_ARB_shading_language_include : require
#include <Params.h>
uniform vec4 CB1[18];
in vec4 POSITION;
out vec2 VARYING0;

void main()
{
    vec2 v0 = (POSITION.xy * vec2(0.5, -0.5)) + vec2(0.5);
    gl_Position = POSITION;
    VARYING0 = vec2(dot(CB1[10].xy, v0), dot(CB1[10].zw, v0)) + CB1[15].zw;
}

