shader_type canvas_item;

uniform sampler2D screen_texture: hint_screen_texture, repeat_disable, filter_nearest;
uniform float pixel_size: hint_range(0.0, 10.0, 0.1);
uniform float bar_count: hint_range(50.0, 1000.0, 10);
uniform float bar_opacity: hint_range(0.0, 1.0, 0.05);
uniform float saturation: hint_range(0.0, 4.0, 0.05);
uniform float lightness: hint_range(0.0, 4.0, 0.05);

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 screen_size = vec2(textureSize(screen_texture,1));
	vec2 pixel_count = screen_size/pixel_size * 2.0;
	vec2 uv = floor(SCREEN_UV*pixel_count)/pixel_count;
	uv = mix(uv,vec2(0.0),0.0);
	//uv -= mod(uv,vec2(pixel_size/1000.0,pixel_size/1000.0));
	vec4 color = textureLod(screen_texture,uv,0.0);
	color.rgb = mix(color.rgb,color.rgb*vec3(pow(pow(sin(SCREEN_UV.y*bar_count),2.0),0.5)),bar_opacity);
	float luminance = dot(color.rgb, vec3(0.299, 0.587, 0.114));
	color.rgb = vec3(luminance) * (1.0 - saturation) + color.rgb * saturation;
	color.rgb *= lightness;
	COLOR = color;
}

//void light() {
	// Called for every pixel for every light affecting the CanvasItem.
	// Uncomment to replace the default light processing function with this one.
//}
