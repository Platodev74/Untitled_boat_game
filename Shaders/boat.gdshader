shader_type canvas_item;

//uniform sampler2D boat_texture: textu

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	COLOR = textureLod(TEXTURE,UV,0.0);
	COLOR.rgb = vec3(1,1,1);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
