#version 150

#extension GL_ARB_shading_language_include : require
#include <Globals.h>
#include <FastClusterInstanceData.h>
uniform vec4 CB0[62];
uniform vec4 CB1[216];
uniform vec4 CB11[512];
in vec4 POSITION;
in vec4 NORMAL;
in vec2 TEXCOORD0;
in vec4 COLOR0;
in vec4 COLOR1;
in vec4 TEXCOORD4;
in vec4 TEXCOORD5;
in vec4 TEXCOORD2;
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
    vec3 v0 = (NORMAL.xyz * 0.0078740157186985015869140625) - vec3(1.0);
    vec3 v1 = (TEXCOORD2.xyz * 0.0078740157186985015869140625) - vec3(1.0);
    int v2 = int(COLOR1.x);
    vec4 v3 = TEXCOORD5 * vec4(0.0039215688593685626983642578125);
    ivec4 v4 = ivec4(TEXCOORD4);
    int v5 = 3 * v4.x;
    float v6 = v3.x;
    int v7 = 3 * v4.y;
    float v8 = v3.y;
    int v9 = 3 * v4.z;
    float v10 = v3.z;
    int v11 = 3 * v4.w;
    float v12 = v3.w;
    vec4 v13 = (((CB1[v5 * 1 + 0] * v6) + (CB1[v7 * 1 + 0] * v8)) + (CB1[v9 * 1 + 0] * v10)) + (CB1[v11 * 1 + 0] * v12);
    vec4 v14 = (((CB1[(v5 + 1) * 1 + 0] * v6) + (CB1[(v7 + 1) * 1 + 0] * v8)) + (CB1[(v9 + 1) * 1 + 0] * v10)) + (CB1[(v11 + 1) * 1 + 0] * v12);
    vec4 v15 = (((CB1[(v5 + 2) * 1 + 0] * v6) + (CB1[(v7 + 2) * 1 + 0] * v8)) + (CB1[(v9 + 2) * 1 + 0] * v10)) + (CB1[(v11 + 2) * 1 + 0] * v12);
    float v16 = dot(v13, POSITION);
    float v17 = dot(v14, POSITION);
    float v18 = dot(v15, POSITION);
    vec3 v19 = vec3(v16, v17, v18);
    vec3 v20 = v13.xyz;
    float v21 = dot(v20, v0);
    vec3 v22 = v14.xyz;
    float v23 = dot(v22, v0);
    vec3 v24 = v15.xyz;
    float v25 = dot(v24, v0);
    vec3 v26 = vec3(0.0);
    v26.z = -1.0;
    vec4 v27 = vec4(0.0);
    v27.w = (TEXCOORD2.w * 0.0078740157186985015869140625) - 1.0;
    vec4 v28 = vec4(v16, v17, v18, 1.0);
    vec4 v29 = v28 * mat4(CB0[0], CB0[1], CB0[2], CB0[3]);
    vec3 v30 = v26;
    v30.x = 0.0;
    vec3 v31 = v30;
    v31.y = 0.0;
    vec3 v32 = ((v19 + (vec3(v21, v23, v25) * 6.0)).yxz * CB0[21].xyz) + CB0[22].xyz;
    vec4 v33 = vec4(0.0);
    v33.x = v32.x;
    vec4 v34 = v33;
    v34.y = v32.y;
    vec4 v35 = v34;
    v35.z = v32.z;
    vec4 v36 = v35;
    v36.w = 0.0;
    vec4 v37 = vec4(dot(CB0[25], v28), dot(CB0[26], v28), dot(CB0[27], v28), 0.0);
    v37.w = 0.0;
    vec4 v38 = v27;
    v38.x = dot(v20, v1);
    vec4 v39 = v38;
    v39.y = dot(v22, v1);
    vec4 v40 = v39;
    v40.z = dot(v24, v1);
    vec4 v41 = vec4(v21, v23, v25, 0.0);
    v41.w = 0.0;
    gl_Position = v29;
    VARYING0 = TEXCOORD0;
    VARYING1 = v31;
    VARYING2 = COLOR0 * CB11[v2 * 2 + 0];
    VARYING3 = v36;
    VARYING4 = vec4(CB0[11].xyz - v19, v29.w);
    VARYING5 = v41;
    VARYING6 = v40;
    VARYING7 = v37;
    VARYING8 = CB11[v2 * 2 + 1].xyz;
}

