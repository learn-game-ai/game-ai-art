shader_type spatial;
render_mode cull_disabled, diffuse_lambert_wrap, alpha_to_coverage;

uniform sampler2D canopy_texture : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform vec4 canopy_color : source_color = vec4(1.0);
uniform vec3 canopy_center = vec3(0.0);
uniform vec3 canopy_extent = vec3(1.0);
uniform float rounded_normals : hint_range(0.0, 1.0) = 0.92;
uniform vec4 transmission_color : source_color = vec4(1.0, 0.72, 0.65, 1.0);
// Pastel lift toward a soft target color (pink-white for blossom, yellow-green for leaves).
uniform vec4 pastel_color : source_color = vec4(1.0, 0.86, 0.9, 1.0);
uniform float pastel : hint_range(0.0, 1.0) = 0.3;
// Top of the crown catches more sky; the underside stays a soft, never-black tone.
uniform float crown_gradient : hint_range(0.0, 1.0) = 0.35;

varying float crown_height;

void vertex() {
	// Cards keep their silhouettes, while the crown receives coherent sphere-like lighting.
	vec3 offset = VERTEX - canopy_center;
	vec3 radial = normalize(offset / max(canopy_extent, vec3(0.01)) + vec3(0.0, 0.001, 0.0));
	NORMAL = normalize(mix(NORMAL, radial, rounded_normals));
	crown_height = clamp(offset.y / max(canopy_extent.y, 0.01) * 0.5 + 0.5, 0.0, 1.0);
}

void fragment() {
	vec4 texel = texture(canopy_texture, UV) * canopy_color;
	vec3 base = mix(texel.rgb, pastel_color.rgb, pastel);
	base *= mix(1.0 - crown_gradient * 0.5, 1.0 + crown_gradient * 0.3, crown_height);
	ALBEDO = base;
	ALPHA = texel.a;
	ALPHA_SCISSOR_THRESHOLD = 0.42;
	ALPHA_ANTIALIASING_EDGE = 0.3;
	ALPHA_TEXTURE_COORDINATE = UV * vec2(textureSize(canopy_texture, 0));
	ROUGHNESS = 0.9;
	SPECULAR = 0.1;
	// Interior cards are lifted so the crown never shows black holes.
	AO = mix(0.75, 1.0, crown_height);
	AO_LIGHT_AFFECT = 0.0;
	BACKLIGHT = base * 0.55;
	EMISSION = base * 0.05;
	SSS_TRANSMITTANCE_COLOR = transmission_color;
	SSS_TRANSMITTANCE_DEPTH = 0.35;
	SSS_TRANSMITTANCE_BOOST = 0.2;
}
