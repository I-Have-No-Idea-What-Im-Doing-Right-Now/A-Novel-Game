shader_type canvas_item;

uniform float timeLeft = 1000.0;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	float distSquared = dot(UV - vec2(0.5, 0.5), UV - vec2(0.5, 0.5));
	
	if (timeLeft < 0.0) {
		COLOR = vec4(0, 0, 0, abs(timeLeft * 3.0));
	}
	else if (timeLeft <= 2.0){
		COLOR = vec4(COLOR.rgb, distSquared * sin(5.0 * timeLeft * PI) - 0.1);
	}
	else if (timeLeft <= 5.0) {
		COLOR = vec4(COLOR.rgb, distSquared * sin(3.0 * timeLeft * PI) - 0.15);
	}
	else if (timeLeft > 5.0) {
		COLOR = vec4(0, 0, 0, 0);
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
