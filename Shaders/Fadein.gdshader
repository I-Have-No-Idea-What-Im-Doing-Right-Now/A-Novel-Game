shader_type canvas_item;

uniform float fadeinTime;
uniform float startTime;

void fragment() {
	COLOR = vec4(COLOR.xyz, fadeinTime - (TIME - startTime));
}
