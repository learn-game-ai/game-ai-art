@tool
class_name SceneElement
extends Node3D
## 场景元素模版
##
## 用法：把 scene_element.tscn 实例化到场景中，在检查器里设置：
## - 模型(glb) 或 贴图(png)：二选一，模型优先。贴图会按「像素/米」自动换算成实际尺寸的平面。
## - 缩放 / 中心点(15 个位置) / 水平、垂直镜像。
## - 碰撞：根据模型包围盒或贴图尺寸自动生成，并随缩放、镜像、中心点同步更新。
##
## 约定：模型正面朝 +Z，左侧为 -X。水平镜像翻转 X（左右），垂直镜像翻转 Z（前后，
## 即俯视画面中的上下）。节点原点就是所选中心点，因此旋转/缩放本节点时也绕中心点进行。

enum CollisionMode { NONE, BOX, CONVEX, TRIMESH }
enum TextureOrientation { FLOOR, UPRIGHT }

@export_group("资源导入")
## glb / gltf / tscn 模型
@export var model: PackedScene:
	set(v):
		model = v
		_queue_rebuild(true)
		notify_property_list_changed()
## 贴图（未设置模型时生效），自动生成与贴图比例一致的平面
@export var texture: Texture2D:
	set(v):
		texture = v
		_queue_rebuild(true)
		notify_property_list_changed()
## 贴图的像素密度：多少像素对应 1 米
@export_range(1.0, 4096.0, 1.0, "or_greater") var pixels_per_meter: float = 100.0:
	set(v):
		pixels_per_meter = maxf(v, 0.001)
		_queue_rebuild(true)
## 贴图朝向：地面（水平铺开）或 立牌（竖直站立）
@export_enum("地面", "立牌") var texture_orientation: int = TextureOrientation.FLOOR:
	set(v):
		texture_orientation = v
		_queue_rebuild(true)

@export_group("渲染")
## 启用晚霞场景的平滑过滤与薄叶透光；关闭时保留模型原始材质。
@export var soften_materials: bool = false:
	set(v):
		soften_materials = v
		_queue_rebuild(true)

## 窗户与室内发光强度倍率；白天场景调低，晚霞场景保持 1。
@export_range(0.0, 2.0, 0.01) var window_glow: float = 1.0:
	set(v):
		window_glow = v
		_queue_rebuild(true)

## 贴图平面的颜色倍率：立牌用于让手绘远景配合时段光色，地面用于控制路面明度。
@export var plate_tint: Color = Color.WHITE:
	set(v):
		plate_tint = v
		_queue_rebuild(true)

## 外墙（灰泥、混凝土、石材）颜色倍率；白色保持原贴图颜色。
@export var facade_tint: Color = Color.WHITE:
	set(v):
		facade_tint = v
		_queue_rebuild(true)

## 0 为哑光黏土；调高后粗糙度降低、镜面增强，倒角棱边更容易出现高光。
@export_range(0.0, 1.0, 0.01) var clay_sheen: float = 0.0:
	set(v):
		clay_sheen = v
		_queue_rebuild(true)

## 背景楼群可关闭投影，避免画外高楼遮蔽主街的美术主光。
@export var cast_model_shadows: bool = true:
	set(v):
		cast_model_shadows = v
		_queue_rebuild(true)

@export_group("变换")
## 整体等比缩放
@export_range(0.01, 100.0, 0.01, "or_greater") var uniform_scale: float = 1.0:
	set(v):
		uniform_scale = v
		_queue_rebuild(false)
## 分轴缩放（与整体缩放相乘）
@export var axis_scale: Vector3 = Vector3.ONE:
	set(v):
		axis_scale = v
		_queue_rebuild(false)
## 缩放与位移的中心点
@export_enum(
	"底部-中心", "底部-左前", "底部-右前", "底部-左后", "底部-右后",
	"中部-中心", "中部-左前", "中部-右前", "中部-左后", "中部-右后",
	"顶部-中心", "顶部-左前", "顶部-右前", "顶部-左后", "顶部-右后"
) var pivot: int = 0:
	set(v):
		pivot = v
		_queue_rebuild(false)
## 水平镜像（左右翻转，X 轴）
@export var mirror_horizontal: bool = false:
	set(v):
		mirror_horizontal = v
		_queue_rebuild(false)
## 垂直镜像（前后翻转，Z 轴）
@export var mirror_vertical: bool = false:
	set(v):
		mirror_vertical = v
		_queue_rebuild(false)

@export_group("碰撞")
@export_enum("无", "包围盒", "凸包(每个网格)", "精确网格") var collision_mode: int = CollisionMode.BOX:
	set(v):
		collision_mode = v
		_shape_cache.clear()
		_queue_rebuild(false)
@export_flags_3d_physics var collision_layer: int = 1:
	set(v):
		collision_layer = v
		if _body:
			_body.collision_layer = v
## 贴图平面的碰撞厚度（地面向下延伸，立牌前后对称）
@export_range(0.01, 10.0, 0.01, "or_greater") var texture_collision_thickness: float = 0.2:
	set(v):
		texture_collision_thickness = v
		_queue_rebuild(false)

@export_group("信息")
## 自动识别的原始尺寸（米）
@export var detected_size: Vector3:
	get:
		return _source_aabb.size
	set(v):
		pass
## 缩放后的最终尺寸（米）
@export var final_size: Vector3:
	get:
		return _final_aabb.size
	set(v):
		pass

var _visual: Node3D
var _content: Node3D
var _body: StaticBody3D
var _source_aabb := AABB()
var _final_aabb := AABB()
var _is_texture_mode := false
var _queued := false
var _need_content := false
## 网格碰撞的原始数据缓存（内容空间），布局变化时只做变换，不再从网格重新生成
var _shape_cache: Array[Dictionary] = []
## 编辑器中拖动参数时，碰撞延迟到停止调节后再重建
var _collision_due_msec := -1
const COLLISION_DEBOUNCE_MSEC := 200
static var _alpha_cache := {}
const APARTMENT_WINDOWS_SHADER = preload("res://shaders/apartment_windows.gdshader")
const FOLIAGE_VOLUME_SHADER = preload("res://shaders/foliage_volume.gdshader")
# Exterior wall materials affected by facade_tint (matched against lowercase material names).
const FACADE_KEYWORDS: Array[String] = ["plaster", "stucco", "concrete", "limestone", "ivory", "m_wall", "m01_wallconcrete", "m04_coping", "m_trim", "porcelain trim", "warm_coping"]


func _validate_property(property: Dictionary) -> void:
	if property.name in ["detected_size", "final_size"]:
		property.usage = PROPERTY_USAGE_EDITOR | PROPERTY_USAGE_READ_ONLY
	elif property.name in ["pixels_per_meter", "texture_orientation", "texture_collision_thickness"]:
		# 贴图相关参数只在贴图模式下显示
		if model != null or texture == null:
			property.usage = PROPERTY_USAGE_NO_EDITOR


func _ready() -> void:
	set_process(false)
	_rebuild_content()
	_update_layout()
	_rebuild_collision()


func _process(_delta: float) -> void:
	if _collision_due_msec >= 0 and Time.get_ticks_msec() >= _collision_due_msec:
		_rebuild_collision()


## 获取碰撞体，便于游戏逻辑访问
func get_body() -> StaticBody3D:
	return _body


## 以当前变换计算的包围盒（本节点局部空间，原点即中心点）
func get_local_aabb() -> AABB:
	return _final_aabb


func _queue_rebuild(content_changed: bool) -> void:
	_need_content = _need_content or content_changed
	if not is_node_ready() or _queued:
		return
	_queued = true
	_apply_queued.call_deferred()


func _apply_queued() -> void:
	_queued = false
	if _need_content:
		_rebuild_content()
	_update_layout()
	if Engine.is_editor_hint():
		_collision_due_msec = Time.get_ticks_msec() + COLLISION_DEBOUNCE_MSEC
		set_process(true)
	else:
		_rebuild_collision()


# ---------------------------------------------------------------- 内容构建

func _rebuild_content() -> void:
	_need_content = false
	if _visual == null:
		# 内部节点：不设置 owner，不会被保存进场景文件，也不会出现在场景树面板中
		_visual = Node3D.new()
		_visual.name = "Visual"
		add_child(_visual, false, INTERNAL_MODE_BACK)
	if _body == null:
		_body = StaticBody3D.new()
		_body.name = "Collision"
		_body.collision_layer = collision_layer
		add_child(_body, false, INTERNAL_MODE_BACK)

	if _content:
		_content.queue_free()
		_visual.remove_child(_content)
		_content = null
	_is_texture_mode = false
	_source_aabb = AABB()
	_shape_cache.clear()

	if model:
		var inst := model.instantiate()
		if inst is Node3D:
			_content = inst
			_refine_materials(_content)
		else:
			push_warning("SceneElement: 模型根节点不是 Node3D，已忽略")
			inst.free()
	elif texture:
		_content = _build_texture_plane()
		_is_texture_mode = true

	if _content:
		_visual.add_child(_content)
		_source_aabb = _compute_source_aabb()


func _build_texture_plane() -> MeshInstance3D:
	# 按贴图像素尺寸换算成米
	var size_m := Vector2(texture.get_size()) / pixels_per_meter
	var plane := PlaneMesh.new()
	plane.size = size_m
	var mat := StandardMaterial3D.new()
	mat.albedo_texture = texture
	mat.roughness = 0.9
	mat.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
	# CompressedTexture2D.has_alpha() 恒为 false，需从图像数据检测透明度
	match _detect_alpha(texture):
		Image.ALPHA_BLEND:
			# 半透明边缘：深度预通道让不透明部分正常遮挡，边缘平滑混合
			mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_DEPTH_PRE_PASS
		Image.ALPHA_BIT:
			mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	if texture_orientation == TextureOrientation.UPRIGHT:
		plane.orientation = PlaneMesh.FACE_Z
		plane.center_offset = Vector3(0.0, size_m.y * 0.5, 0.0)
		mat.cull_mode = BaseMaterial3D.CULL_DISABLED
		# Painted skyline plates already contain their lighting.
		if soften_materials:
			mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mat.albedo_color = plate_tint
	plane.material = mat

	var mi := MeshInstance3D.new()
	mi.name = "TexturePlane"
	mi.mesh = plane
	if soften_materials and texture_orientation == TextureOrientation.FLOOR:
		mi.gi_mode = GeometryInstance3D.GI_MODE_STATIC
		# Warm, slightly darker paving so it doesn't burn out next to the facades.
		mat.albedo_color = Color(0.88, 0.84, 0.79) * plate_tint
		mat.metallic_specular = 0.25
	if texture_orientation == TextureOrientation.UPRIGHT:
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi


static func _detect_alpha(tex: Texture2D) -> Image.AlphaMode:
	var key := tex.resource_path if not tex.resource_path.is_empty() else str(tex.get_instance_id())
	if _alpha_cache.has(key):
		return _alpha_cache[key]
	var mode := Image.ALPHA_NONE
	var img := tex.get_image()
	if img:
		if img.is_compressed():
			img.decompress()
		mode = img.detect_alpha()
	_alpha_cache[key] = mode
	return mode


func _compute_source_aabb() -> AABB:
	var result := AABB()
	var first := true
	for gi in _geometry_instances():
		var box := _relative_transform(gi) * gi.get_aabb()
		if first:
			result = box
			first = false
		else:
			result = result.merge(box)
	return result


func _geometry_instances() -> Array[GeometryInstance3D]:
	var list: Array[GeometryInstance3D] = []
	if _content is GeometryInstance3D:
		list.append(_content)
	for n in _content.find_children("*", "GeometryInstance3D", true, false):
		list.append(n)
	return list


## 节点相对于内容根节点的变换（不依赖是否在场景树中）
func _relative_transform(node: Node3D) -> Transform3D:
	var xf := Transform3D.IDENTITY
	var n: Node = node
	while n != null and n != _content:
		if n is Node3D:
			xf = (n as Node3D).transform * xf
		n = n.get_parent()
	return xf


# ---------------------------------------------------------------- 布局与碰撞

func _update_layout() -> void:
	if _visual == null:
		return
	var s := axis_scale * uniform_scale
	if mirror_horizontal:
		s.x = -s.x
	if mirror_vertical:
		s.z = -s.z
	var basis := Basis.from_scale(s)

	# 先在缩放/镜像后的空间里取中心点，再把视觉节点平移过去，使中心点落在原点
	var scaled_aabb := Transform3D(basis, Vector3.ZERO) * _source_aabb
	var p := _pivot_point(scaled_aabb)
	var layout := Transform3D(basis, -p)
	_visual.transform = layout
	_final_aabb = AABB(scaled_aabb.position - p, scaled_aabb.size)
	update_gizmos()


func _pivot_point(box: AABB) -> Vector3:
	var lo := box.position
	var hi := box.end
	var c := box.get_center()
	var p := c
	match pivot / 5:
		0: p.y = lo.y
		1: p.y = c.y
		2: p.y = hi.y
	# 前 = +Z，左 = -X
	match pivot % 5:
		1: p.x = lo.x; p.z = hi.z  # 左前
		2: p.x = hi.x; p.z = hi.z  # 右前
		3: p.x = lo.x; p.z = lo.z  # 左后
		4: p.x = hi.x; p.z = lo.z  # 右后
	return p


func _rebuild_collision() -> void:
	_collision_due_msec = -1
	set_process(false)
	if _body == null:
		return
	if _content == null or collision_mode == CollisionMode.NONE:
		_clear_shapes()
		return

	# 贴图平面没有厚度，统一使用加厚后的包围盒
	if _is_texture_mode or collision_mode == CollisionMode.BOX:
		_set_box_shape(_collision_box())
		return

	if _shape_cache.is_empty():
		_build_shape_cache()
	_clear_shapes()
	var layout := _visual.transform
	var flip := layout.basis.determinant() < 0.0
	for entry in _shape_cache:
		var xf: Transform3D = layout * entry.xf
		var pts: PackedVector3Array = xf * (entry.points as PackedVector3Array)
		var shape: Shape3D
		if collision_mode == CollisionMode.CONVEX:
			var convex := ConvexPolygonShape3D.new()
			convex.points = pts
			shape = convex
		else:
			if flip:
				# 镜像会翻转三角形朝向，交换顶点顺序以保持法线向外
				for i in range(0, pts.size(), 3):
					var tmp := pts[i + 1]
					pts[i + 1] = pts[i + 2]
					pts[i + 2] = tmp
			var tri := ConcavePolygonShape3D.new()
			tri.set_faces(pts)
			shape = tri
		var cs := CollisionShape3D.new()
		cs.shape = shape
		_body.add_child(cs)


## 从网格生成一次碰撞点/面数据并缓存，后续缩放、镜像只需变换
func _build_shape_cache() -> void:
	for gi in _geometry_instances():
		var mi := gi as MeshInstance3D
		if mi == null or mi.mesh == null:
			continue
		var pts: PackedVector3Array
		if collision_mode == CollisionMode.CONVEX:
			var convex := mi.mesh.create_convex_shape(true, true)
			if convex == null:
				continue
			pts = convex.points
		else:
			var tri := mi.mesh.create_trimesh_shape()
			if tri == null:
				continue
			pts = tri.get_faces()
		_shape_cache.append({"xf": _relative_transform(mi), "points": pts})


func _clear_shapes() -> void:
	for c in _body.get_children():
		_body.remove_child(c)
		c.queue_free()


func _collision_box() -> AABB:
	var box := _final_aabb
	if not _is_texture_mode:
		return box
	var t := texture_collision_thickness
	if texture_orientation == TextureOrientation.FLOOR:
		# 顶面与贴图平面齐平，向下延伸
		box.position.y -= t
		box.size.y += t
	else:
		box.position.z -= t * 0.5
		box.size.z += t
	return box


## 包围盒模式复用已有的形状，只更新尺寸和位置
func _set_box_shape(box: AABB) -> void:
	var cs: CollisionShape3D
	if _body.get_child_count() == 1 and (_body.get_child(0) as CollisionShape3D).shape is BoxShape3D:
		cs = _body.get_child(0)
	else:
		_clear_shapes()
		cs = CollisionShape3D.new()
		cs.shape = BoxShape3D.new()
		_body.add_child(cs)
	(cs.shape as BoxShape3D).size = box.size.max(Vector3.ONE * 0.001)
	cs.position = box.get_center()


## Local overrides preserve the imported GLB assets. Shared within one element.
func _refine_materials(root_node: Node) -> void:
	var cache: Dictionary = {}
	_refine_mesh(root_node, cache)


func _refine_mesh(node: Node, cache: Dictionary) -> void:
	if node is MeshInstance3D and node.mesh:
		node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON if cast_model_shadows else GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		if soften_materials and cast_model_shadows:
			node.gi_mode = GeometryInstance3D.GI_MODE_STATIC
		for surface in node.mesh.get_surface_count():
			var source: Material = node.get_active_material(surface)
			if not source is BaseMaterial3D or not soften_materials:
				continue
			if not cache.has(source):
				var mat := source.duplicate() as BaseMaterial3D
				mat.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
				var label := mat.resource_name.to_lower()
				# Matte clay finish: low-frequency surfaces, soft broad highlights.
				if mat.normal_enabled:
					mat.normal_scale = minf(mat.normal_scale, 1.0) * 0.35
				if mat.metallic < 0.5:
					mat.roughness = clampf(mat.roughness, 0.62, 0.82) - 0.15 * clay_sheen
					mat.metallic_specular = 0.32 + 0.2 * clay_sheen
				if facade_tint != Color.WHITE and mat.albedo_color.a >= 0.85 and FACADE_KEYWORDS.any(func(k: String) -> bool: return label.contains(k)) and not label.contains("interior"):
					mat.albedo_color *= facade_tint
				# Glass excluded from the opaque AO bake must not sample that atlas.
				if mat.albedo_color.a < 0.85:
					mat.ao_enabled = false
				# Baked cavity shading remains subtle under direct sunlight.
				if mat.ao_enabled:
					mat.ao_light_affect = 0.35
					mat.ao_on_uv2 = true
				# A small glass glow complements actual room lights; frames stay opaque.
				if label in ["window glass", "m_windowglass", "08_blue_glass", "06_opaque_blue_frosted_glass", "07 | blue reflected glass"]:
					mat.emission_enabled = true
					mat.emission = Color(1.0, 0.47, 0.13)
					mat.emission_energy_multiplier = 1.4 * window_glow
					if mat.albedo_texture:
						mat.emission_texture = mat.albedo_texture
					if mat.transparency != BaseMaterial3D.TRANSPARENCY_DISABLED:
						mat.albedo_color.a = maxf(mat.albedo_color.a, 0.28)
				if label == "curtain linen":
					mat.subsurf_scatter_transmittance_enabled = true
					mat.subsurf_scatter_transmittance_color = Color(1, 0.7, 0.4)
					mat.subsurf_scatter_transmittance_depth = 0.3
					mat.emission_enabled = true
					mat.emission = Color(1, 0.49, 0.18)
					mat.emission_energy_multiplier = 0.1 * window_glow
					mat.emission_texture = mat.albedo_texture
				if label.contains("lightpanel"):
					mat.emission = Color(1, 0.78, 0.48)
					mat.emission_energy_multiplier = 1.6 * window_glow
				var foliage := label.contains("leaf") or label.contains("leaves") or label.contains("blossom") or label.contains("jasmine")
				if foliage:
					# Thin petals/leaves transmit warm sun instead of looking like dark cards.
					mat.diffuse_mode = BaseMaterial3D.DIFFUSE_LAMBERT_WRAP
					mat.subsurf_scatter_transmittance_enabled = true
					mat.subsurf_scatter_transmittance_color = Color(1.0, 0.72, 0.67) if label.contains("blossom") else Color(0.65, 0.85, 0.35)
					mat.subsurf_scatter_transmittance_depth = 0.3
					mat.subsurf_scatter_transmittance_boost = 0.25
					mat.roughness = 0.85
					if mat.transparency == BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR:
						mat.alpha_antialiasing_mode = BaseMaterial3D.ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE
				cache[source] = mat
			node.set_surface_override_material(surface, cache[source])
			var source_name := source.resource_name.to_lower()
			if source_name == "window glass" and model.resource_path.get_file() == "B01_Apartment.glb":
				var windows := ShaderMaterial.new()
				windows.shader = APARTMENT_WINDOWS_SHADER
				windows.set_shader_parameter("building_from_mesh", _relative_transform(node))
				windows.set_shader_parameter("glow", window_glow)
				node.set_surface_override_material(surface, windows)
			if source.albedo_texture and source.transparency == BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR and (source_name.contains("blossom") or source_name.contains("leaves")):
				var volume := ShaderMaterial.new()
				volume.shader = FOLIAGE_VOLUME_SHADER
				volume.set_shader_parameter("canopy_texture", source.albedo_texture)
				volume.set_shader_parameter("canopy_color", source.albedo_color)
				volume.set_shader_parameter("canopy_center", node.mesh.get_aabb().get_center())
				volume.set_shader_parameter("canopy_extent", node.mesh.get_aabb().size * 0.5)
				if source_name.contains("blossom"):
					volume.set_shader_parameter("pastel_color", Color(1.0, 0.84, 0.9))
					volume.set_shader_parameter("pastel", 0.32)
				else:
					volume.set_shader_parameter("pastel_color", Color(0.62, 0.78, 0.3))
					volume.set_shader_parameter("pastel", 0.22)
				volume.set_shader_parameter("transmission_color", Color(1, 0.72, 0.65) if source_name.contains("blossom") else Color(0.75, 0.86, 0.35))
				node.set_surface_override_material(surface, volume)
	for child in node.get_children():
		_refine_mesh(child, cache)
