#version 330 core

// positions/coordinates
layout (location = 0) in vec3 aPos;
// colors
layout(location = 1) in vec3 aColor;

layout(location = 2) in vec2 aTex;

// outputs the color for the fragment shader
out vec3 color;
// outputs the texture coordinates to the fragment shader
out vec2 textCoord;

uniform mat4 camMatrix;

void main()
{
   gl_Position = camMatrix * vec4(aPos, 1.0);
   color = aColor;
   textCoord = aTex;
}