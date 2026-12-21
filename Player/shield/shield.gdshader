shader_type spatial;

render_mode blend_mix, depth_draw_never, cull_disabled, unshaded;

uniform vec4 shield_color : source_color = vec4(.35,.12, 1., 1.);

uniform float opacity :hint_range (.0, 1.) = .12;
uniform float edge_intensity :hint_range(.0, 2.) = .8;
uniform float wave_speed = 8.;
uniform float wave_scale = 8.0;

void fragment() {
	vec3 view_dir = normalize(VIEW);
	
	vec3 normal_dir = normalize(NORMAL);
	
	float fresnel = pow(
		1. - abs(dot(normal_dir, view_dir)), 2.
	);
	
	float wave = sin(
		UV.y * wave_scale + TIME * wave_speed
	);
	
	float energy = smoothstep(
		.0, 1. , wave * .5 + .5
	);
	
	float alpha = opacity + fresnel * edge_intensity * .35 + energy * .05;
	
	ALBEDO = shield_color.rgb;
	
	EMISSION = shield_color.rgb * (fresnel * 1.5 + energy * .15);
	
	ALPHA = clamp(alpha , .0, .65);
}