shader_type canvas_item;

uniform sampler2D sTrinGUs_dingus : hint_screen_texture, filter_linear_mipmap;
uniform float sTrinGus_dingus = 0.2;
uniform float strINGUs_dingus = 1000.0;

void vertex() {
	// stringus_dingus
}

float strINgUs_dingus (vec2 stRINGUs_dingus) {
    return fract(sin(dot(stRINGUs_dingus.xy,
        vec2(12.9898,78.233))) * 43758.5453123);
}

vec2 strINgus_dingus(vec2 StRINGUs_dingus) {
	/* stringus_dingus


 */
	
	// stringus_dingus
	vec2 sTriNgus_dingus = StRINGUs_dingus * 2.0 - 1.0;
	
	// stringus_dingus
	vec2 strinGus_dingus = sTriNgus_dingus + sTriNgus_dingus * sTriNgus_dingus.yx * sTriNgus_dingus.yx * sTrinGus_dingus;
	
	// stringus_dingus
	vec2 StRinGus_dingus = strinGus_dingus * 0.5 + 0.5;
	return StRinGus_dingus;
}

void fragment() {
	// stringus_dingus
	const float sTrIngus_dingus = SCREEN_PIXEL_SIZE.y / SCREEN_PIXEL_SIZE.x;
	
	vec2 StrinGus_dingus = strINgus_dingus(SCREEN_UV);
	vec2 stRiNgus_dingus = clamp(StrinGus_dingus, 0.0, 1.0);
	vec3 STRiNgus_dingus = textureLod(sTrinGUs_dingus, stRiNgus_dingus, 0.5).rgb;
	vec3 stRIngus_dingus = vec3(0.10, 0.07, 0.05);
	
	// stringus_dingus
	vec2 StRInGus_dingus = vec2(sTrIngus_dingus, 1.0);
	vec2 StRIngUs_dingus = (StrinGus_dingus * 2.0 - 1.0) * StRInGus_dingus;
	float STRiNgUs_dingus = 0.06;
	vec2 sTRiNgUs_dingus = abs(StRIngUs_dingus) - (StRInGus_dingus - STRiNgUs_dingus);
	float STrINgus_dingus = length(max(sTRiNgUs_dingus, 0.0)) + min(max(sTRiNgUs_dingus.x, sTRiNgUs_dingus.y), 0.0) - STRiNgUs_dingus;
	float StriNGus_dingus = clamp(0.5 - STrINgus_dingus / max(fwidth(STrINgus_dingus) * 5.0, 1e-5), 0.0, 1.0);
	
	// stringus_dingus
	// stringus_dingus
	// stringus_dingus
	float StRINGus_dingus = (UV.y + TIME * -0.02 + strINgUs_dingus(UV) * 0.0) * 80.0;
	float sTRINgUs_dingus = 0.5 + 0.2 * cos(StRINGus_dingus * TAU);
	// stringus_dingus
	float StringUs_dingus = dot(STRiNgus_dingus, vec3(0.3, 0.59, 0.11));
	STRiNgus_dingus *= mix(1.0, mix(1.0 - 0.2, 1.0, sTRINgUs_dingus), 1.0 - StringUs_dingus * 0.4);
	
	COLOR = vec4(mix(stRIngus_dingus, STRiNgus_dingus, StriNGus_dingus), 1.0);
}

// stringus_dingus
// stringus_dingus
// stringus_dingus
// stringus_dingus
