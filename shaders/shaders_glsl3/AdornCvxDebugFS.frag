#version 150

#extension GL_ARB_shading_language_include : require
#include <Globals.h>
#include <AdornParams.h>
uniform vec4 CB0[62];
uniform vec4 CB1[6];
uniform samplerCube PrefilteredEnvTexture;

in vec2 VARYING0;
in vec4 VARYING1;
in vec3 VARYING2;
out vec4 _entryPointOutput;

void main()
{
    vec3 f0 = dFdx(VARYING2);
    vec3 f1 = dFdy(VARYING2);
    vec3 f2 = cross(f0, f1);
    vec3 f3 = f2 * inversesqrt(max(dot(f2, f2), 9.9999999392252902907785028219223e-09));
    vec3 f4;
    if (dot(f3, VARYING2) < 0.0)
    {
        f4 = -f3;
    }
    else
    {
        f4 = f3;
    }
    float f5 = fract((VARYING0.x * 7.309999942779541015625) + (VARYING0.y * 13.1700000762939453125));
    vec3 f6 = vec3(VARYING0, (max(VARYING0.x, VARYING0.y) < 0.4000000059604644775390625) ? ((f5 * 0.60000002384185791015625) + 0.4000000059604644775390625) : f5);
    bvec3 f7 = bvec3(CB1[5].x == 1.0);
    vec3 f8 = vec3(f7.x ? CB1[4].xyz.x : f6.x, f7.y ? CB1[4].xyz.y : f6.y, f7.z ? CB1[4].xyz.z : f6.z);
    vec3 f9 = mix(f8, vec3(dot(f8, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625))), vec3(0.300000011920928955078125));
    vec4 f10 = vec4(vec3(f7.x ? f8.x : f9.x, f7.y ? f8.y : f9.y, f7.z ? f8.z : f9.z) * (0.5 + (0.5 * clamp(dot(f4, normalize(VARYING2)), 0.0, 1.0))), VARYING1.w);
    vec3 f11 = f10.xyz;
    vec3 f12 = f11 * f11;
    vec4 f13 = f10;
    f13.x = f12.x;
    vec4 f14 = f13;
    f14.y = f12.y;
    vec4 f15 = f14;
    f15.z = f12.z;
    float f16 = clamp(exp2((CB0[18].z * length(VARYING2)) + CB0[18].x) - CB0[18].w, 0.0, 1.0);
    vec3 f17 = mat3(vec3(CB0[58].xyz), vec3(CB0[59].xyz), vec3(CB0[60].xyz)) * VARYING2;
    bvec3 f18 = bvec3((!(CB0[58].x == 2.0)) && (!(CB0[58].w == 0.0)));
    vec3 f19 = textureLod(PrefilteredEnvTexture, vec4(-vec3(f18.x ? f17.x : VARYING2.x, f18.y ? f17.y : VARYING2.y, f18.z ? f17.z : VARYING2.z), 0.0).xyz, max(CB0[18].y, f16) * 5.0).xyz;
    bvec3 f20 = bvec3(!(CB0[18].w == 0.0));
    vec3 f21 = mix(vec3(f20.x ? CB0[19].xyz.x : f19.x, f20.y ? CB0[19].xyz.y : f19.y, f20.z ? CB0[19].xyz.z : f19.z), f15.xyz, vec3(f16));
    vec4 f22 = f15;
    f22.x = f21.x;
    vec4 f23 = f22;
    f23.y = f21.y;
    vec4 f24 = f23;
    f24.z = f21.z;
    vec3 f25 = sqrt(clamp(f24.xyz * CB0[20].y, vec3(0.0), vec3(1.0)));
    vec4 f26 = f24;
    f26.x = f25.x;
    vec4 f27 = f26;
    f27.y = f25.y;
    vec4 f28 = f27;
    f28.z = f25.z;
    _entryPointOutput = f28;
    gl_FragDepth = min(1.0, gl_FragCoord.z + 9.9999997473787516355514526367188e-06);
}

//$$PrefilteredEnvTexture=s15
