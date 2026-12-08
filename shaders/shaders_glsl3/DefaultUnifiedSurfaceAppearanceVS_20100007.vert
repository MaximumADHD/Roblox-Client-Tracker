#version 150

#extension GL_ARB_shading_language_include : require
#include <Globals.h>
#include <InstanceData.h>
uniform vec4 CB0[62];
uniform vec4 CB10[216];
uniform vec4 CB1[511];
in vec4 POSITION;
in vec4 TEXCOORD1;
in vec2 TEXCOORD0;
in vec4 TEXCOORD2;
in vec4 COLOR0;
in vec4 TEXCOORD5;
in vec4 TEXCOORD6;
out vec2 VARYING0;
out vec3 VARYING1;
out vec4 VARYING2;
out vec4 VARYING3;
out vec4 VARYING4;
out vec4 VARYING5;
out vec4 VARYING6;
out vec4 VARYING7;
out vec3 VARYING8;

void main()
{
    vec3 v0 = (TEXCOORD2.xyz * 0.0078740157186985015869140625) - vec3(1.0);
    vec3 v1 = normalize(((vec3(TEXCOORD1.xy, COLOR0.w) * 0.0078740157186985015869140625) - vec3(1.0)) / (CB1[gl_InstanceID * 7 + 3].xyz + vec3(0.001000000047497451305389404296875)));
    vec3 v2 = POSITION.xyz * CB1[gl_InstanceID * 7 + 3].xyz;
    vec4 v3 = POSITION;
    v3.x = v2.x;
    vec4 v4 = v3;
    v4.y = v2.y;
    vec4 v5 = v4;
    v5.z = v2.z;
    vec4 v6 = TEXCOORD6 * vec4(0.0039215688593685626983642578125);
    ivec4 v7 = ivec4(TEXCOORD5);
    int v8 = 3 * v7.x;
    float v9 = v6.x;
    int v10 = 3 * v7.y;
    float v11 = v6.y;
    int v12 = 3 * v7.z;
    float v13 = v6.z;
    int v14 = 3 * v7.w;
    float v15 = v6.w;
    vec4 v16 = (((CB10[v8 * 1 + 0] * v9) + (CB10[v10 * 1 + 0] * v11)) + (CB10[v12 * 1 + 0] * v13)) + (CB10[v14 * 1 + 0] * v15);
    vec4 v17 = (((CB10[(v8 + 1) * 1 + 0] * v9) + (CB10[(v10 + 1) * 1 + 0] * v11)) + (CB10[(v12 + 1) * 1 + 0] * v13)) + (CB10[(v14 + 1) * 1 + 0] * v15);
    vec4 v18 = (((CB10[(v8 + 2) * 1 + 0] * v9) + (CB10[(v10 + 2) * 1 + 0] * v11)) + (CB10[(v12 + 2) * 1 + 0] * v13)) + (CB10[(v14 + 2) * 1 + 0] * v15);
    vec4 v19 = vec4(dot(v16, v5), dot(v17, v5), dot(v18, v5), 1.0);
    vec3 v20 = v16.xyz;
    vec3 v21 = v17.xyz;
    vec3 v22 = v18.xyz;
    vec3 v23 = vec3(dot(v20, v1), dot(v21, v1), dot(v22, v1));
    vec3 v24 = vec3(dot(v20, v0), dot(v21, v0), dot(v22, v0));
    float v25 = dot(CB1[gl_InstanceID * 7 + 0], v19);
    float v26 = dot(CB1[gl_InstanceID * 7 + 1], v19);
    float v27 = dot(CB1[gl_InstanceID * 7 + 2], v19);
    vec3 v28 = vec3(v25, v26, v27);
    float v29 = dot(CB1[gl_InstanceID * 7 + 0].xyz, v23);
    float v30 = dot(CB1[gl_InstanceID * 7 + 1].xyz, v23);
    float v31 = dot(CB1[gl_InstanceID * 7 + 2].xyz, v23);
    vec4 v32 = vec4(0.0);
    v32.w = sign(TEXCOORD2.w - 0.5);
    vec2 v33 = vec2(TEXCOORD0.x * 4.0, TEXCOORD0.y);
    bvec2 v34 = bvec2(abs(TEXCOORD2.w - 3.5) > 2.0);
    vec2 v35 = vec2(v34.x ? vec2(0.0).x : v33.x, v34.y ? vec2(0.0).y : v33.y);
    vec3 v36 = vec3(0.0);
    v36.z = TEXCOORD2.w - 2.0;
    vec4 v37 = vec4(v25, v26, v27, 1.0);
    vec4 v38 = v37 * mat4(CB0[0], CB0[1], CB0[2], CB0[3]);
    vec3 v39 = v36;
    v39.x = v35.x;
    vec3 v40 = v39;
    v40.y = v35.y;
    vec3 v41 = ((v28 + (vec3(v29, v30, v31) * 6.0)).yxz * CB0[21].xyz) + CB0[22].xyz;
    vec4 v42 = vec4(0.0);
    v42.x = v41.x;
    vec4 v43 = v42;
    v43.y = v41.y;
    vec4 v44 = v43;
    v44.z = v41.z;
    vec4 v45 = v44;
    v45.w = abs(CB1[gl_InstanceID * 7 + 3].w);
    vec4 v46 = vec4(dot(CB0[25], v37), dot(CB0[26], v37), dot(CB0[27], v37), 0.0);
    v46.w = 0.0;
    vec4 v47 = v32;
    v47.x = dot(CB1[gl_InstanceID * 7 + 0].xyz, v24);
    vec4 v48 = v47;
    v48.y = dot(CB1[gl_InstanceID * 7 + 1].xyz, v24);
    vec4 v49 = v48;
    v49.z = dot(CB1[gl_InstanceID * 7 + 2].xyz, v24);
    vec4 v50 = vec4(v29, v30, v31, 0.0);
    v50.w = 0.0;
    gl_Position = v38;
    VARYING0 = TEXCOORD0;
    VARYING1 = v40;
    VARYING2 = CB1[gl_InstanceID * 7 + 4] * mix(vec4(COLOR0.xyz, TEXCOORD1.w) * 0.0039215688593685626983642578125, vec4(1.0), vec4(max(sign(CB1[gl_InstanceID * 7 + 3].w), 0.0)));
    VARYING3 = v45;
    VARYING4 = vec4(CB0[11].xyz - v28, v38.w);
    VARYING5 = v50;
    VARYING6 = v49;
    VARYING7 = v46;
    VARYING8 = vec3(CB1[gl_InstanceID * 7 + 6].xy, CB1[gl_InstanceID * 7 + 5].w);
}

