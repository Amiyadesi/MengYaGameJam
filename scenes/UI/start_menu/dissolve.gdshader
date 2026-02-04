shader_type canvas_item;

uniform sampler2D dissolve_tex;
uniform float dissolve_percent:hint_range(0.0, 1.0, 0.01);
uniform bool reversed;


void fragment() {
	vec4 disslove_color = texture(dissolve_tex,UV);
	if (reversed){
		if (disslove_color.r > dissolve_percent){
			COLOR = vec4(0);
		}
	}
	else{
		if (disslove_color.r < dissolve_percent){
			COLOR = vec4(0);
		}
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
