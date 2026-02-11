shader_type canvas_item;

uniform vec4 alpha_color:source_color;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 origin_color = texture(TEXTURE,UV);
	if (origin_color.r == alpha_color.r){
		origin_color.a = 0.;
	}
	COLOR = origin_color;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
