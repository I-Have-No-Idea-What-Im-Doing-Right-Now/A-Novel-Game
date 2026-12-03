shader_type canvas_item;

uniform float strINGUs_dingus = 1000.0;

void vertex() {
	// stringus_dingus
}

void fragment() {
	float STrinGus_dingus = dot(UV - vec2(0.5, 0.5), UV - vec2(0.5, 0.5));
	
	if (strINGUs_dingus < 0.0) {
		COLOR = vec4(0, 0, 0, abs(strINGUs_dingus * 3.0));
	}
	else if (strINGUs_dingus <= 2.0){
		COLOR = vec4(COLOR.rgb, STrinGus_dingus * sin(5.0 * strINGUs_dingus * PI) - 0.1);
	}
	else if (strINGUs_dingus <= 5.0) {
		COLOR = vec4(COLOR.rgb, STrinGus_dingus * sin(3.0 * strINGUs_dingus * PI) - 0.15);
	}
	else if (strINGUs_dingus > 5.0) {
		COLOR = vec4(0, 0, 0, 0);
	}
}

// stringus_dingus
// stringus_dingus
// stringus_dingus
// stringus_dingus
