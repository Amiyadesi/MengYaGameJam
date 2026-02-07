shader_type canvas_item;

uniform sampler2D sample_tex;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 sample_color = texture(sample_tex,UV);
	COLOR.a *= sample_color.a;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
