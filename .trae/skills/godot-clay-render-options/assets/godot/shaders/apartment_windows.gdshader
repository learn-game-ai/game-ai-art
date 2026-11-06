shader_type spatial;
render_mode blend_mix, depth_prepass_alpha, cull_disabled;
uniform mat4 building_from_mesh;
uniform float glow = 1.0;
varying vec3 building_position;
void vertex() {
	building_position = (building_from_mesh * vec4(VERTEX, 1.0)).xyz;
}
void fragment() {
	// Match the room lights: two first-floor rooms, one room on each upper floor.
	float floor_number = floor((building_position.y - 0.3) / 3.1);
	bool left_room = building_position.x < 0.0;
	bool occupied = floor_number == 1.0 || (floor_number == 2.0 && left_room) || (floor_number == 3.0 && !left_room) || (floor_number == 0.0 && left_room);
	// In daylight (low glow) lit rooms read as dark glass like the rest of the facade.
	vec3 lit_room = mix(vec3(0.28, 0.37, 0.51), vec3(0.76, 0.60, 0.40), clamp(glow, 0.0, 1.0));
	ALBEDO = occupied ? lit_room : vec3(0.28, 0.37, 0.51);
	ROUGHNESS = 0.22;
	SPECULAR = 0.55;
	ALPHA = occupied ? 0.28 : 0.17;
	EMISSION = occupied ? vec3(1.0, 0.48, 0.14) * 1.6 * glow : vec3(0.0);
}
