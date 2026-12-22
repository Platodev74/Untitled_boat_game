shader_type canvas_item;

uniform sampler2D screen_texture: hint_screen_texture, repeat_disable, filter_nearest_mipmap;
uniform float pixel_size: hint_range(0.0, 10.0, 0.1);
uniform float bar_count: hint_range(50.0, 1000.0, 1);
uniform float bar_opacity: hint_range(0.0, 1.0, 0.05);
uniform float saturation: hint_range(0.0, 4.0, 0.05);
uniform float lightness: hint_range(0.0, 4.0, 0.05);
uniform float curvature = 0.9;
uniform float vignette: hint_range(2, 20, 1);
uniform sampler2D vignette_curve;

void vertex() {
	//
}

void fragment() {
	vec2 screen_size = vec2(textureSize(screen_texture,1));
	vec2 pixel_count = screen_size/pixel_size * 2.0;
	vec2 uv = floor(SCREEN_UV*pixel_count)/pixel_count;
	
	vec2 centered_uv = uv*2.0-1.0;
	vec2 center = vec2(0.5,0.5);
	vec2 warper_uv = centered_uv.yx / curvature;
	vec2 warped_uv = centered_uv + centered_uv * warper_uv * warper_uv;
	vec2 uncentered_uv = (warped_uv+1.0)/2.0;
	vec2 final_uv = mix(uv,uncentered_uv,distance(vec2(0.5),uv)/10.0);
	
	vec4 color = textureLod(screen_texture,final_uv,0.0);
	color.rgb = mix(color.rgb,color.rgb*vec3(pow(pow(sin(final_uv.y*bar_count),2.0),0.5)),bar_opacity);
	/*
	if (final_uv.x > 0.98){
		color.rgb = vec3(1.0);
	}
	if (final_uv.y > 0.98){
		color.rgb = vec3(1.0);
	}
	if (final_uv.x < 0.02){
		color.rgb = vec3(1.0);
	}
	if (final_uv.y < 0.02){
		color.rgb = vec3(1.0);
	}
	*/
	color.rgb = mix(color.rgb,vec3(0.0),pow(final_uv.x,vignette));
	color.rgb = mix(color.rgb,vec3(0.0),pow(final_uv.y,vignette));
	color.rgb = mix(color.rgb,vec3(0.0),pow(1.0-final_uv.x,vignette));
	color.rgb = mix(color.rgb,vec3(0.0),pow(1.0-final_uv.y,vignette));
	//color.rgb = mix(color.rgb,vec3(0.0),distance(vec2(0.5),final_uv) * vignette);
	
	COLOR = color;
	
	//COLOR.r = distance(vec2(0.5),uv);
	//COLOR.g = 0.0;
	//COLOR.b = 0.0;
}

//void light() {
	// Called for every pixel for every light affecting the CanvasItem.
	// Uncomment to replace the default light processing function with this one.
//}
