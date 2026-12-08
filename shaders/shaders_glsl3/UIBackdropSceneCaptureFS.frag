#version 150

#extension GL_ARB_shading_language_include : require
#include <BackdropBlurCB.h>
uniform vec4 CB2[2];
uniform sampler2D DiffuseMapTexture;

in vec2 VARYING0;
out vec4 _entryPointOutput;

void main()
{
    _entryPointOutput = vec4(texture(DiffuseMapTexture, clamp(VARYING0, CB2[0].xy, CB2[0].zw)).xyz, 1.0);
}

//$$DiffuseMapTexture=s0
