shader_type canvas_item;

uniform sampler2D SCREEN_TEX : hint_screen_texture, filter_linear_mipmap;
uniform float DistortionCoeff = 0.2;
uniform float timeLeft = 1000.0;

void vertex() {
	// Called for every vertex the material is visible on.
}

float random (vec2 uv) {
    return fract(sin(dot(uv.xy,
        vec2(12.9898,78.233))) * 43758.5453123);
}

vec2 crt_distort(vec2 value) {
	/*
	ALGORITHM FOR DISTORTION TAKEN FROM:
	https://godotshaders.com/shader/crt-lite-scanlines-curved-glass-and-vignette/
	*/
	
	// Center uv on 0, 0 going from -1, -1 to 1, 1
	vec2 centered = value * 2.0 - 1.0;
	
	// Points pulled out from center along one axis using the square of oposite axis
	vec2 distorted = centered + centered * centered.yx * centered.yx * DistortionCoeff;
	
	// Map values back to regular UV coords
	vec2 final = distorted * 0.5 + 0.5;
	return final;
}

void fragment() {
	// Called for every pixel the material is visible on.
	const float aspect = SCREEN_PIXEL_SIZE.y / SCREEN_PIXEL_SIZE.x;
	
	vec2 distortedUv = crt_distort(SCREEN_UV);
	vec2 clampedUv = clamp(distortedUv, 0.0, 1.0);
	vec3 col = textureLod(SCREEN_TEX, clampedUv, 0.5).rgb;
	vec3 borderCol = vec3(0.10, 0.07, 0.05);
	
	// Screen border code modified from https://godotshaders.com/shader/crt-lite-scanlines-curved-glass-and-vignette/
	vec2 half_size = vec2(aspect, 1.0);
	vec2 p = (distortedUv * 2.0 - 1.0) * half_size;
	float rad = 0.06;
	vec2 q = abs(p) - (half_size - rad);
	float d = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - rad;
	float inside = clamp(0.5 - d / max(fwidth(d) * 5.0, 1e-5), 0.0, 1.0);
	
	// Scanline code modified from https://godotshaders.com/shader/crt-lite-scanlines-curved-glass-and-vignette/
	// scanlines are laid on the screen's own pixel rows: every line has the same
	// height and a soft cosine profile, so they never beat into moire bands
	float line = (UV.y + TIME * -0.02 + random(UV) * 0.0) * 80.0;
	float s = 0.5 + 0.2 * cos(line * TAU);
	// bright pixels bloom across the gap, like a real beam
	float lum = dot(col, vec3(0.3, 0.59, 0.11));
	col *= mix(1.0, mix(1.0 - 0.2, 1.0, s), 1.0 - lum * 0.4);
	
	COLOR = vec4(mix(borderCol, col, inside), 1.0);
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
