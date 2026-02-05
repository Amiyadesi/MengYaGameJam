shader_type canvas_item;

uniform sampler2D gradient_tex;
uniform vec2 tiling = vec2(1);
uniform float alpha:hint_range(0.0, 1.0, 0.01) = 1;
uniform float speed = .03;
uniform vec2 direction = vec2(0,-1.);

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 move_direction = normalize(direction);
	vec2 uv = UV * tiling + TIME * speed * move_direction;
	vec4 origin_color = texture(TEXTURE,fract(uv));
	vec4 gradient_color = texture(gradient_tex,UV);
	COLOR = gradient_color*origin_color;
	COLOR.a *= alpha;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
