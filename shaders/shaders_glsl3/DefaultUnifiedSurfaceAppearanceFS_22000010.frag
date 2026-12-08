#version 150

#extension GL_ARB_shading_language_include : require
#include <Globals.h>
#include <SurfaceAppearanceConsts.h>
uniform vec4 CB0[61];
uniform vec4 CB3[3];
uniform sampler2D ShadowMapTexture;
uniform sampler3D LightMapTexture;
uniform sampler3D LightGridSkylightTexture;
uniform samplerCube PrefilteredEnvTexture;
uniform samplerCube PrefilteredEnvIndoorTexture;
uniform samplerCube PrefilteredEnvBlendTargetTexture;
uniform sampler2D PrecomputedBRDFTexture;
uniform sampler2D DiffuseMapTexture;
uniform sampler2D NormalMapTexture;
uniform sampler2D SpecularMapTexture;

in vec2 VARYING0;
in vec4 VARYING2;
in vec4 VARYING3;
in vec4 VARYING4;
in vec4 VARYING5;
in vec4 VARYING6;
in vec4 VARYING7;
in vec3 VARYING8;
out vec4 _entryPointOutput;

void main()
{
    vec4 f0 = texture(DiffuseMapTexture, VARYING0);
    vec3 f1 = f0.xyz;
    vec3 f2 = f1 * VARYING8;
    float f3 = f0.w;
    vec3 f4 = vec3(f3);
    vec4 f5 = mix(mix(vec4(f2, VARYING2.w * f3), vec4(mix(VARYING2.xyz, f2, f4), VARYING2.w), vec4(CB3[0].x)), vec4(mix(f1, f2, f4), VARYING2.w), vec4(CB3[0].y));
    vec4 f6 = texture(NormalMapTexture, VARYING0);
    vec2 f7 = f6.wy * 2.0;
    vec2 f8 = f7 - vec2(1.0);
    vec3 f9 = mix(vec3(0.0, 0.0, 1.0), vec3(f8, sqrt(clamp(1.0 + dot(vec2(1.0) - f7, f8), 0.0, 1.0))), vec3(clamp((vec2(0.0033333334140479564666748046875, CB0[28].y) * (-VARYING4.w)) + vec2(1.0), vec2(0.0), vec2(1.0)).y));
    vec4 f10 = texture(SpecularMapTexture, VARYING0);
    float f11 = gl_FrontFacing ? 1.0 : (-1.0);
    vec3 f12 = VARYING6.xyz * f11;
    vec3 f13 = VARYING5.xyz * f11;
    vec3 f14 = normalize(((f12 * f9.x) + ((cross(f13, f12) * VARYING6.w) * f9.y)) + (f13 * f9.z));
    vec3 f15 = f5.xyz;
    vec3 f16 = f15 * f15;
    vec4 f17 = f5;
    f17.x = f16.x;
    vec4 f18 = f17;
    f18.y = f16.y;
    vec4 f19 = f18;
    f19.z = f16.z;
    float f20 = length(VARYING4.xyz);
    vec3 f21 = VARYING4.xyz / vec3(f20);
    float f22 = CB0[31].w * clamp(1.0 - (VARYING4.w * CB0[28].y), 0.0, 1.0);
    float f23 = 0.08900000154972076416015625 + (f10.y * 0.9110000133514404296875);
    vec3 f24 = reflect(-f21, f14);
    float f25 = f10.x * f22;
    vec3 f26 = mix(vec3(0.039999999105930328369140625), f19.xyz, vec3(f25));
    vec3 f27 = VARYING7.xyz - (CB0[16].xyz * VARYING3.w);
    float f28 = clamp(dot(step(CB0[24].xyz, abs(VARYING3.xyz - CB0[23].xyz)), vec3(1.0)), 0.0, 1.0);
    vec3 f29 = VARYING3.yzx - (VARYING3.yzx * f28);
    vec4 f30 = texture(LightMapTexture, f29);
    vec4 f31 = texture(LightGridSkylightTexture, f29);
    vec4 f32 = vec4(clamp(f28, 0.0, 1.0));
    vec4 f33 = mix(f30, vec4(0.0), f32);
    vec4 f34 = mix(f31, vec4(1.0), f32);
    float f35 = f34.x;
    vec4 f36 = texture(ShadowMapTexture, f27.xy);
    float f37 = f27.z;
    float f38 = f23 * 5.0;
    bool f39 = !(CB0[58].x == 2.0);
    mat3 f40 = mat3(vec3(CB0[58].xyz), vec3(CB0[59].xyz), vec3(CB0[60].xyz));
    vec3 f41 = f40 * f24;
    bvec3 f42 = bvec3(f39);
    vec3 f43 = vec4(f24, f38).xyz;
    vec3 f44 = textureLod(PrefilteredEnvIndoorTexture, f43, f38).xyz;
    vec3 f45;
    if (CB0[32].w == 0.0)
    {
        f45 = f44;
    }
    else
    {
        f45 = mix(f44, textureLod(PrefilteredEnvBlendTargetTexture, f43, f38).xyz, vec3(CB0[32].w));
    }
    vec4 f46 = texture(PrecomputedBRDFTexture, vec2(f23, max(9.9999997473787516355514526367188e-05, dot(f14, f21))));
    float f47 = f46.x;
    float f48 = f46.y;
    vec3 f49 = ((f26 * f47) + vec3(f48)) / vec3(f47 + f48);
    float f50 = 1.0 - f25;
    float f51 = f22 * f50;
    vec3 f52 = vec3(f50);
    vec3 f53 = f14 * f14;
    bvec3 f54 = lessThan(f14, vec3(0.0));
    vec3 f55 = vec3(f54.x ? f53.x : vec3(0.0).x, f54.y ? f53.y : vec3(0.0).y, f54.z ? f53.z : vec3(0.0).z);
    vec3 f56 = f53 - f55;
    float f57 = f56.x;
    float f58 = f56.y;
    float f59 = f56.z;
    float f60 = f55.x;
    float f61 = f55.y;
    float f62 = f55.z;
    vec3 f63 = -CB0[16].xyz;
    float f64 = dot(f14, f63) * ((1.0 - ((step(f36.x, f37) * clamp(CB0[29].z + (CB0[29].w * abs(f37 - 0.5)), 0.0, 1.0)) * f36.y)) * f34.y);
    vec3 f65 = normalize(f21 + f63);
    float f66 = clamp(f64, 0.0, 1.0);
    float f67 = f23 * f23;
    float f68 = max(0.001000000047497451305389404296875, dot(f14, f65));
    float f69 = dot(f63, f65);
    float f70 = 1.0 - f69;
    float f71 = f70 * f70;
    float f72 = (f71 * f71) * f70;
    vec3 f73 = vec3(f72) + (f26 * (1.0 - f72));
    float f74 = f67 * f67;
    float f75 = (((f68 * f74) - f68) * f68) + 1.0;
    vec3 f76 = ((((((CB3[1].xyz * f10.z) + (((f52 - (f49 * f51)) * (((((((CB0[40].xyz * f57) + (CB0[42].xyz * f58)) + (CB0[44].xyz * f59)) + (CB0[41].xyz * f60)) + (CB0[43].xyz * f61)) + (CB0[45].xyz * f62)) + (((((((CB0[34].xyz * f57) + (CB0[36].xyz * f58)) + (CB0[38].xyz * f59)) + (CB0[35].xyz * f60)) + (CB0[37].xyz * f61)) + (CB0[39].xyz * f62)) * f35))) * 1.0)) + ((CB0[32].xyz + (CB0[33].xyz * f35)) * 1.0)) + ((((f52 - (f73 * f51)) * CB0[15].xyz) * f66) + (CB0[17].xyz * (f50 * clamp(-f64, 0.0, 1.0))))) + (f33.xyz * (f33.w * 120.0))) * f19.xyz) + (((mix(f45, textureLod(PrefilteredEnvTexture, vec4(vec3(f42.x ? f41.x : f24.x, f42.y ? f41.y : f24.y, f42.z ? f41.z : f24.z), f38).xyz, f38).xyz * mix(CB0[31].xyz, CB0[30].xyz, vec3(clamp(f24.y * 1.58823525905609130859375, 0.0, 1.0))), vec3(f35)) * f49) * f22) + (((f73 * (((f74 + (f74 * f74)) / (((f75 * f75) * ((f69 * 3.0) + 0.5)) * ((f68 * 0.75) + 0.25))) * f66)) * CB0[15].xyz) * 1.0));
    vec4 f77 = vec4(0.0);
    f77.x = f76.x;
    vec4 f78 = f77;
    f78.y = f76.y;
    vec4 f79 = f78;
    f79.z = f76.z;
    float f80 = f5.w;
    vec4 f81 = f79;
    f81.w = f80;
    float f82 = clamp(exp2((CB0[18].z * f20) + CB0[18].x) - CB0[18].w, 0.0, 1.0);
    vec3 f83 = f40 * f21;
    bvec3 f84 = bvec3(f39 && (!(CB0[58].w == 0.0)));
    vec3 f85 = textureLod(PrefilteredEnvTexture, vec4(-vec3(f84.x ? f83.x : f21.x, f84.y ? f83.y : f21.y, f84.z ? f83.z : f21.z), 0.0).xyz, max(CB0[18].y, f82) * 5.0).xyz;
    bvec3 f86 = bvec3(!(CB0[18].w == 0.0));
    vec3 f87 = mix(vec3(f86.x ? CB0[19].xyz.x : f85.x, f86.y ? CB0[19].xyz.y : f85.y, f86.z ? CB0[19].xyz.z : f85.z), f81.xyz, vec3(f82));
    vec4 f88 = f81;
    f88.x = f87.x;
    vec4 f89 = f88;
    f89.y = f87.y;
    vec4 f90 = f89;
    f90.z = f87.z;
    vec3 f91 = sqrt(clamp(f90.xyz * CB0[20].y, vec3(0.0), vec3(1.0))) + vec3((-0.00048828125) + (0.0009765625 * fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125))))));
    vec4 f92 = f90;
    f92.x = f91.x;
    vec4 f93 = f92;
    f93.y = f91.y;
    vec4 f94 = f93;
    f94.z = f91.z;
    vec4 f95 = f94;
    f95.w = f80;
    _entryPointOutput = f95;
}

//$$ShadowMapTexture=s1
//$$LightMapTexture=s6
//$$LightGridSkylightTexture=s7
//$$PrefilteredEnvTexture=s15
//$$PrefilteredEnvIndoorTexture=s14
//$$PrefilteredEnvBlendTargetTexture=s2
//$$PrecomputedBRDFTexture=s11
//$$DiffuseMapTexture=s3
//$$NormalMapTexture=s4
//$$SpecularMapTexture=s5
