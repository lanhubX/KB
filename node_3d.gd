extends Node3D

# ==============================================================================
# КОНСТАНТЫ КАРТЫ И ГЕОГРАФИЧЕСКОЙ ПРОЕКЦИИ
# ==============================================================================
const MAP_W: float = 180.0
const MAP_H: float = 90.0
const LAT_MIN: float = 39.17
const LAT_MAX: float = 43.24
const LON_MIN: float = 69.25
const LON_MAX: float = 80.28

const PLAYER_HEIGHT: float = 2.0
const SPAWN_POS: Vector3 = Vector3(0.0, 4.0, 67.0)

const OBLAST_POLYGONS := {
	"Таласская": {
		"color": Color(0.70, 0.82, 0.64),
		"points": [
			Vector2(42.82, 70.95), Vector2(42.88, 71.75), Vector2(42.72, 73.05),
			Vector2(42.32, 73.15), Vector2(42.18, 72.10), Vector2(42.28, 71.10),
			Vector2(42.55, 70.85)
		]
	},
	"Чуйская": {
		"color": Color(0.88, 0.80, 0.60),
		"points": [
			Vector2(43.22, 73.30), Vector2(43.18, 74.55), Vector2(42.90, 75.85),
			Vector2(42.55, 76.15), Vector2(42.35, 75.75), Vector2(42.28, 74.60),
			Vector2(42.32, 73.15), Vector2(42.72, 73.05), Vector2(42.95, 73.10)
		]
	},
	"Иссык-Кульская": {
		"color": Color(0.68, 0.81, 0.90),
		"points": [
			Vector2(42.90, 75.85), Vector2(42.92, 77.60), Vector2(42.75, 79.35),
			Vector2(42.20, 80.25), Vector2(41.55, 78.90), Vector2(41.45, 77.30),
			Vector2(41.80, 76.25), Vector2(42.35, 75.75), Vector2(42.55, 76.15)
		]
	},
	"Нарынская": {
		"color": Color(0.84, 0.74, 0.64),
		"points": [
			Vector2(42.35, 75.75), Vector2(41.80, 76.25), Vector2(41.45, 77.30),
			Vector2(40.75, 76.70), Vector2(40.38, 75.40), Vector2(40.55, 74.20),
			Vector2(41.15, 73.85), Vector2(41.78, 73.95), Vector2(42.28, 74.60)
		]
	},
	"Джалал-Абадская": {
		"color": Color(0.73, 0.86, 0.74),
		"points": [
			Vector2(42.18, 72.10), Vector2(42.32, 73.15), Vector2(42.28, 74.60),
			Vector2(41.78, 73.95), Vector2(41.15, 73.85), Vector2(40.85, 73.15),
			Vector2(41.05, 72.45), Vector2(41.25, 71.50), Vector2(41.65, 70.60),
			Vector2(42.05, 71.15)
		]
	},
	"Ошская": {
		"color": Color(0.88, 0.70, 0.68),
		"points": [
			Vector2(41.15, 73.85), Vector2(40.55, 74.20), Vector2(40.15, 74.65),
			Vector2(39.42, 73.90), Vector2(39.32, 72.30), Vector2(39.68, 71.65),
			Vector2(40.28, 72.15), Vector2(40.60, 72.55), Vector2(40.85, 73.15)
		]
	},
	"Баткенская": {
		"color": Color(0.80, 0.74, 0.88),
		"points": [
			Vector2(40.28, 72.15), Vector2(39.68, 71.65), Vector2(39.32, 70.20),
			Vector2(39.65, 69.30), Vector2(40.15, 69.55), Vector2(40.25, 70.75),
			Vector2(40.18, 71.55)
		]
	}
}

const LANDMARKS := [
	{"id": "burana", "name": "Башня Бурана", "lat": 42.7469, "lon": 75.2486, "type": "building", "height": 6.4, "color": Color(0.72, 0.49, 0.30)},
	{"id": "ala_archa", "name": "Ущелье Ала-Арча", "lat": 42.5833, "lon": 74.4833, "type": "mountain", "height": 6.0, "color": Color(0.42, 0.46, 0.50)},
	{"id": "dungan", "name": "Дунганская мечеть", "lat": 42.4974, "lon": 78.3909, "type": "building", "height": 5.0, "color": Color(0.14, 0.58, 0.72)},
	{"id": "skazka", "name": "Каньон «Сказка»", "lat": 42.1580, "lon": 77.3600, "type": "mountain", "height": 5.4, "color": Color(0.84, 0.40, 0.20)},
	{"id": "tash_rabat", "name": "Таш-Рабат", "lat": 40.8228, "lon": 75.2891, "type": "building", "height": 4.9, "color": Color(0.52, 0.48, 0.42)},
	{"id": "son_kul", "name": "Озеро Сон-Куль", "lat": 41.8333, "lon": 75.1667, "type": "lake", "height": 4.5, "color": Color(0.14, 0.54, 0.86)},
	{"id": "manas", "name": "Гумбез Манаса", "lat": 42.5317, "lon": 72.3853, "type": "building", "height": 5.5, "color": Color(0.76, 0.52, 0.32)},
	{"id": "sary_chelek", "name": "Озеро Сары-Челек", "lat": 41.8974, "lon": 71.9569, "type": "lake", "height": 4.5, "color": Color(0.10, 0.62, 0.78)},
	{"id": "arstanbap", "name": "Водопад Арстанбап", "lat": 41.3350, "lon": 72.9280, "type": "waterfall", "height": 6.2, "color": Color(0.30, 0.78, 0.96)},
	{"id": "shah_fazil", "name": "Мавзолей Шах-Фазиль", "lat": 41.4656, "lon": 71.6189, "type": "building", "height": 5.2, "color": Color(0.85, 0.77, 0.60)},
	{"id": "sulaiman", "name": "Гора Сулайман-Тоо", "lat": 40.5311, "lon": 72.7828, "type": "mountain", "height": 5.9, "color": Color(0.62, 0.47, 0.34)},
	{"id": "uzgen", "name": "Узгенский минарет", "lat": 40.7667, "lon": 73.3000, "type": "building", "height": 6.2, "color": Color(0.70, 0.44, 0.27)},
	{"id": "kan_i_gut", "name": "Пещера Кан-и-Гут", "lat": 40.0127, "lon": 70.3464, "type": "mountain", "height": 4.9, "color": Color(0.36, 0.32, 0.30)},
	{"id": "aigul", "name": "Гора Айгуль-Таш", "lat": 40.0300, "lon": 70.8500, "type": "mountain", "height": 5.1, "color": Color(0.72, 0.42, 0.35)}
]

# ==============================================================================
# СОСТОЯНИЕ ИГРЫ И ПРОЦЕДУРНЫЕ ТЕКСТУРЫ
# ==============================================================================
var timelapse_speed: float = 1.0
var elapsed_time: float = 0.0

var tex_brick_bump: NoiseTexture2D
var tex_stone_bump: NoiseTexture2D
var tex_ground_bump: NoiseTexture2D
var tex_water_bump: NoiseTexture2D

var player: CharacterBody3D
var cam_pivot: Node3D
var cam_yaw: float = 0.0
var cam_pitch: float = -0.35

var held_landmark_data: Dictionary = {}
var held_visual_node: Node3D = null

var spawn_items: Array[Dictionary] = []
var landmark_beacons: Array[Dictionary] = []
var active_animations: Array[Dictionary] = []
var idle_effects: Array[Dictionary] = []

var lbl_hand: Label
var lbl_progress: Label
var lbl_prompt: Label
var lbl_message: Label
var btn_check: Button
var speed_buttons: Dictionary = {}
var result_panel: PanelContainer
var lbl_result: Label

# ==============================================================================
# ИНИЦИАЛИЗАЦИЯ
# ==============================================================================
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_generate_procedural_textures()
	_build_environment()
	_build_ground_and_map()
	_build_player()
	_build_hud()
	_setup_landmarks_and_beacons()

func _make_noise_tex(seed_val: int, freq: float, as_normal: bool, bump_strength: float = 5.0) -> NoiseTexture2D:
	var n := FastNoiseLite.new()
	n.seed = seed_val
	n.frequency = freq
	n.fractal_octaves = 4
	var nt := NoiseTexture2D.new()
	nt.width = 256
	nt.height = 256
	nt.seamless = true
	nt.as_normal_map = as_normal
	nt.bump_strength = bump_strength
	nt.noise = n
	return nt

func _generate_procedural_textures() -> void:
	tex_brick_bump = _make_noise_tex(11, 0.09, true, 6.0)
	tex_stone_bump = _make_noise_tex(23, 0.045, true, 8.5)
	tex_ground_bump = _make_noise_tex(37, 0.03, true, 3.0)
	tex_water_bump = _make_noise_tex(59, 0.06, true, 2.5)

func lat_lon_to_map_pos(lat: float, lon: float) -> Vector3:
	var x: float = remap(lon, LON_MIN, LON_MAX, -MAP_W * 0.5, MAP_W * 0.5)
	var z: float = remap(lat, LAT_MAX, LAT_MIN, -MAP_H * 0.5, MAP_H * 0.5)
	return Vector3(x, 0.0, z)

func _build_environment() -> void:
	var env := WorldEnvironment.new()
	var e := Environment.new()
	var sky := Sky.new()
	var mat := ProceduralSkyMaterial.new()
	mat.sky_top_color = Color(0.24, 0.50, 0.86)
	mat.sky_horizon_color = Color(0.84, 0.88, 0.94)
	mat.ground_bottom_color = Color(0.32, 0.36, 0.38)
	mat.ground_horizon_color = Color(0.76, 0.80, 0.84)
	sky.sky_material = mat

	e.background_mode = Environment.BG_SKY
	e.sky = sky
	e.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	e.ambient_light_energy = 0.35
	e.tonemap_mode = Environment.TONE_MAPPER_ACES
	e.glow_enabled = false
	e.glow_intensity = 0.45
	e.glow_bloom = 0.12
	e.fog_enabled = true
	e.fog_light_color = Color(0.82, 0.88, 0.94)
	e.fog_density = 0.0005
	env.environment = e
	add_child(env)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-42.0, 38.0, 0.0)
	sun.light_color = Color(1.0, 1.00, 1.00)
	sun.light_energy = 0.85
	sun.shadow_enabled = true
	add_child(sun)

func _build_ground_and_map() -> void:
	var floor_body := StaticBody3D.new()
	var col := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(320.0, 4.0, 220.0)
	col.shape = box
	col.position = Vector3(0.0, -2.0, 0.0)
	floor_body.add_child(col)

	var floor_mesh := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = Vector2(320.0, 220.0)
	floor_mesh.mesh = plane
	var fmat := StandardMaterial3D.new()
	fmat.albedo_color = Color(0.82, 0.86, 0.89)
	fmat.normal_enabled = true
	fmat.normal_texture = tex_ground_bump
	fmat.roughness = 0.92
	floor_mesh.material_override = fmat
	floor_body.add_child(floor_mesh)
	add_child(floor_body)

	var plat_body := StaticBody3D.new()
	plat_body.position = Vector3(0.0, 0.15, 58.0)
	var plat_col := CollisionShape3D.new()
	var pbox := BoxShape3D.new()
	pbox.size = Vector3(72.0, 0.3, 24.0)
	plat_col.shape = pbox
	plat_body.add_child(plat_col)

	var plat := MeshInstance3D.new()
	var pmesh := BoxMesh.new()
	pmesh.size = Vector3(72.0, 0.3, 24.0)
	plat.mesh = pmesh
	var pmat := StandardMaterial3D.new()
	pmat.albedo_color = Color(0.68, 0.71, 0.75)
	pmat.normal_enabled = true
	pmat.normal_texture = tex_stone_bump
	pmat.roughness = 0.88
	plat.material_override = pmat
	plat_body.add_child(plat)
	add_child(plat_body)

	var plat_lbl: Label3D = Label3D.new()
	plat_lbl.text = "ДОСТОПРИМЕЧАТЕЛЬНОСТИ КЫРГЫЗСТАНА"
	plat_lbl.position = Vector3(0.0, 0.36, 67.8)
	plat_lbl.rotation_degrees = Vector3(-90.0, 0.0, 0.0)
	plat_lbl.font_size = 64
	plat_lbl.pixel_size = 0.012
	plat_lbl.modulate = Color(0.08, 0.12, 0.18)
	plat_lbl.outline_modulate = Color(1.0, 1.0, 1.0)
	plat_lbl.outline_size = 10
	plat_lbl.shaded = false
	add_child(plat_lbl)

	for oblast_name in OBLAST_POLYGONS.keys():
		var data: Dictionary = OBLAST_POLYGONS[oblast_name]
		var pts_latlon: Array = data["points"]
		var pts_2d := PackedVector2Array()
		var pts_3d: Array[Vector3] = []

		for ll in pts_latlon:
			var p3: Vector3 = lat_lon_to_map_pos(float(ll.x), float(ll.y))
			pts_3d.append(p3)
			pts_2d.append(Vector2(p3.x, p3.z))

		var indices: PackedInt32Array = Geometry2D.triangulate_polygon(pts_2d)
		if indices.size() >= 3:
			var st := SurfaceTool.new()
			st.begin(Mesh.PRIMITIVE_TRIANGLES)
			for idx in indices:
				var p: Vector3 = pts_3d[idx]
				st.set_normal(Vector3.UP)
				st.add_vertex(Vector3(p.x, 0.04, p.z))
			var mesh_inst := MeshInstance3D.new()
			mesh_inst.mesh = st.commit()
			var omat := StandardMaterial3D.new()
			omat.albedo_color = data["color"]
			omat.normal_enabled = true
			omat.normal_texture = tex_ground_bump
			omat.roughness = 0.90
			omat.cull_mode = BaseMaterial3D.CULL_DISABLED
			mesh_inst.material_override = omat
			add_child(mesh_inst)

		var border_im := ImmediateMesh.new()
		border_im.surface_begin(Mesh.PRIMITIVE_LINES)
		for i in range(pts_3d.size()):
			var a: Vector3 = pts_3d[i]
			var b: Vector3 = pts_3d[(i + 1) % pts_3d.size()]
			border_im.surface_add_vertex(Vector3(a.x, 0.08, a.z))
			border_im.surface_add_vertex(Vector3(b.x, 0.08, b.z))
		border_im.surface_end()

		var border_inst := MeshInstance3D.new()
		border_inst.mesh = border_im
		var bmat := StandardMaterial3D.new()
		bmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		bmat.albedo_color = Color(0.16, 0.20, 0.24)
		border_inst.material_override = bmat
		add_child(border_inst)

	# Озеро Иссык-Куль с отражающей поверхностью
	var ik_pos: Vector3 = lat_lon_to_map_pos(42.45, 77.25)
	var ik := MeshInstance3D.new()
	var ik_mesh := CylinderMesh.new()
	ik_mesh.top_radius = 1.0
	ik_mesh.bottom_radius = 0.96
	ik_mesh.height = 0.08
	ik.mesh = ik_mesh
	ik.position = Vector3(ik_pos.x, 0.07, ik_pos.z)
	ik.scale = Vector3(13.5, 1.0, 5.2)
	var ik_mat := StandardMaterial3D.new()
	ik_mat.albedo_color = Color(0.11, 0.48, 0.80, 0.90)
	ik_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	ik_mat.normal_enabled = true
	ik_mat.normal_texture = tex_water_bump
	ik_mat.roughness = 0.12
	ik_mat.metallic = 0.25
	ik.material_override = ik_mat
	add_child(ik)

var stick_left_leg: Node3D
var stick_right_leg: Node3D
var stick_left_arm: Node3D
var stick_right_arm: Node3D
var walk_phase: float = 0.0

func _build_player() -> void:
	player = CharacterBody3D.new()
	player.position = SPAWN_POS

	var col := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.40
	cap.height = PLAYER_HEIGHT
	col.shape = cap
	col.position = Vector3(0.0, PLAYER_HEIGHT * 0.5, 0.0)
	player.add_child(col)

	var stick_col := Color(1.0, 0.608, 0.02, 1.0)
	var eye_col := Color(0.0, 0.0, 0.0, 1.0)

	# Голова стикмана
	var head := SphereMesh.new()
	head.radius = 0.28
	head.height = 0.56
	_add_pbr(player, head, Vector3(0.0, 1.72, 0.0), stick_col, null, 0.65)
	

	# Белые глаза
	for ex in [-0.09, 0.09]:
		var eye := SphereMesh.new()
		eye.radius = 0.045
		eye.height = 0.09
		_add_pbr(player, eye, Vector3(float(ex), 1.75, -0.24), eye_col, null, 0.3)

	# Туловище
	var torso := CylinderMesh.new()
	torso.top_radius = 0.055
	torso.bottom_radius = 0.055
	torso.height = 0.72
	_add_pbr(player, torso, Vector3(0.0, 1.12, 0.0), stick_col, null, 0.65)

	# Руки
	stick_left_arm = Node3D.new()
	stick_left_arm.position = Vector3(-0.08, 1.42, 0.0)
	player.add_child(stick_left_arm)
	var arm_l := CylinderMesh.new()
	arm_l.top_radius = 0.04
	arm_l.bottom_radius = 0.04
	arm_l.height = 0.62
	var arm_l_m := _add_pbr(stick_left_arm, arm_l, Vector3(-0.18, -0.24, 0.0), stick_col, null, 0.65)
	arm_l_m.rotation_degrees = Vector3(0.0, 0.0, -32.0)

	stick_right_arm = Node3D.new()
	stick_right_arm.position = Vector3(0.08, 1.42, 0.0)
	player.add_child(stick_right_arm)
	var arm_r := CylinderMesh.new()
	arm_r.top_radius = 0.04
	arm_r.bottom_radius = 0.04
	arm_r.height = 0.62
	var arm_r_m := _add_pbr(stick_right_arm, arm_r, Vector3(0.18, -0.24, 0.0), stick_col, null, 0.65)
	arm_r_m.rotation_degrees = Vector3(0.0, 0.0, 32.0)

	# Ноги
	stick_left_leg = Node3D.new()
	stick_left_leg.position = Vector3(-0.06, 0.76, 0.0)
	player.add_child(stick_left_leg)
	var leg_l := CylinderMesh.new()
	leg_l.top_radius = 0.045
	leg_l.bottom_radius = 0.045
	leg_l.height = 0.78
	var leg_l_m := _add_pbr(stick_left_leg, leg_l, Vector3(-0.12, -0.37, 0.0), stick_col, null, 0.65)
	leg_l_m.rotation_degrees = Vector3(0.0, 0.0, -16.0)

	stick_right_leg = Node3D.new()
	stick_right_leg.position = Vector3(0.06, 0.76, 0.0)
	player.add_child(stick_right_leg)
	var leg_r := CylinderMesh.new()
	leg_r.top_radius = 0.045
	leg_r.bottom_radius = 0.045
	leg_r.height = 0.78
	var leg_r_m := _add_pbr(stick_right_leg, leg_r, Vector3(0.12, -0.37, 0.0), stick_col, null, 0.65)
	leg_r_m.rotation_degrees = Vector3(0.0, 0.0, 16.0)

	cam_pivot = Node3D.new()
	cam_pivot.position = Vector3(0.0, 1.6, 0.0)
	cam_pivot.rotation = Vector3(cam_pitch, 0.0, 0.0)
	player.add_child(cam_pivot)

	var arm := SpringArm3D.new()
	arm.spring_length = 10.5
	arm.collision_mask = 0
	cam_pivot.add_child(arm)

	var cam := Camera3D.new()
	cam.current = true
	arm.add_child(cam)
	

	add_child(player)
	

func _build_hud() -> void:
	var canvas := CanvasLayer.new()
	add_child(canvas)

	var top_left := PanelContainer.new()
	top_left.position = Vector2(16.0, 16.0)
	canvas.add_child(top_left)

	var vb := VBoxContainer.new()
	top_left.add_child(vb)

	var lbl_title := Label.new()
	lbl_title.text = "Карта Кыргызстана: 14 достопримечательностей"
	lbl_title.add_theme_font_size_override("font_size", 18)
	vb.add_child(lbl_title)

	lbl_hand = Label.new()
	vb.add_child(lbl_hand)

	var lbl_help := Label.new()
	lbl_help.text = "WASD — ходьба | Стрелки/Мышь — камера | Space — прыжок | E — взять/поставить | Tab — курсор"
	lbl_help.modulate = Color(0.84, 0.87, 0.92)
	vb.add_child(lbl_help)

	var top_right := PanelContainer.new()
	top_right.anchor_left = 1.0
	top_right.anchor_right = 1.0
	top_right.offset_left = -290.0
	top_right.offset_right = -16.0
	top_right.offset_top = 16.0
	top_right.offset_bottom = 145.0
	canvas.add_child(top_right)

	var vb_r := VBoxContainer.new()
	top_right.add_child(vb_r)

	lbl_progress = Label.new()
	lbl_progress.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vb_r.add_child(lbl_progress)

	var hb_speed := HBoxContainer.new()
	hb_speed.alignment = BoxContainer.ALIGNMENT_CENTER
	vb_r.add_child(hb_speed)

	var spd_title := Label.new()
	spd_title.text = "Скорость: "
	hb_speed.add_child(spd_title)

	for s in [1.0, 3.0, 10.0]:
		var b := Button.new()
		b.text = "%dx" % int(s)
		var spd: float = float(s)
		b.pressed.connect(func(): _set_speed(spd))
		hb_speed.add_child(b)
		speed_buttons[spd] = b

	btn_check = Button.new()
	btn_check.text = "Закончить"
	btn_check.pressed.connect(_on_finish_pressed)
	vb_r.add_child(btn_check)

	lbl_prompt = Label.new()
	lbl_prompt.anchor_left = 0.5
	lbl_prompt.anchor_right = 0.5
	lbl_prompt.anchor_top = 1.0
	lbl_prompt.anchor_bottom = 1.0
	lbl_prompt.offset_left = -280.0
	lbl_prompt.offset_right = 280.0
	lbl_prompt.offset_top = -56.0
	lbl_prompt.offset_bottom = -20.0
	lbl_prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_prompt.add_theme_font_size_override("font_size", 18)
	canvas.add_child(lbl_prompt)

	lbl_message = Label.new()
	lbl_message.anchor_left = 0.5
	lbl_message.anchor_right = 0.5
	lbl_message.offset_left = -360.0
	lbl_message.offset_right = 360.0
	lbl_message.offset_top = 100.0
	lbl_message.offset_bottom = 140.0
	lbl_message.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_message.add_theme_font_size_override("font_size", 20)
	canvas.add_child(lbl_message)

	result_panel = PanelContainer.new()
	result_panel.visible = false
	result_panel.anchor_left = 0.5
	result_panel.anchor_right = 0.5
	result_panel.anchor_top = 0.5
	result_panel.anchor_bottom = 0.5
	result_panel.offset_left = -220.0
	result_panel.offset_right = 220.0
	result_panel.offset_top = -120.0
	result_panel.offset_bottom = 120.0
	canvas.add_child(result_panel)

	var rv := VBoxContainer.new()
	rv.alignment = BoxContainer.ALIGNMENT_CENTER
	result_panel.add_child(rv)

	lbl_result = Label.new()
	lbl_result.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_result.add_theme_font_size_override("font_size", 19)
	rv.add_child(lbl_result)

	var btn_restart := Button.new()
	btn_restart.text = "Начать заново"
	btn_restart.pressed.connect(func(): get_tree().reload_current_scene())
	rv.add_child(btn_restart)

	_set_speed(1.0)

func _set_speed(s: float) -> void:
	timelapse_speed = s
	for k in speed_buttons.keys():
		var b: Button = speed_buttons[k]
		b.modulate = Color(0.55, 1.0, 0.55) if is_equal_approx(float(k), s) else Color.WHITE

# ==============================================================================
# СПАВН ВСЕХ 14 ДОСТОПРИМЕЧАТЕЛЬНОСТЕЙ (СЕТКА 2x7) И МАЯЧКОВ
# ==============================================================================
func _setup_landmarks_and_beacons() -> void:
	for i in range(LANDMARKS.size()):
		var lm: Dictionary = LANDMARKS[i]
		var row: int = int(i / 7)
		var col: int = i % 7
		var n := Node3D.new()
		n.position = Vector3(-27.0 + float(col) * 9.0, 0.3, 52.0 + float(row) * 8.5)
		var mesh: Node3D = _create_landmark_mesh(lm, 1.65)
		n.add_child(mesh)
		_add_label_above(n, String(lm["name"]), 2.35)
		add_child(n)
		spawn_items.append({"data": lm, "node": n})

	for lm in LANDMARKS:
		var bnode: MeshInstance3D = _create_beacon_ring(Color(1.0, 0.80, 0.22), 2.3)
		bnode.position = lat_lon_to_map_pos(float(lm["lat"]), float(lm["lon"])) + Vector3(0.0, 0.12, 0.0)
		add_child(bnode)
		landmark_beacons.append({
			"expected_id": String(lm["id"]),
			"node": bnode,
			"placed_data": {},
			"placed_node": null
		})

	_update_hud()
	_show_msg("Возьми мини-модельку на [E] и установи её на нужный маячок!")

# ==============================================================================
# УПРАВЛЕНИЕ И ВЗАИМОДЕЙСТВИЕ
# ==============================================================================
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) or Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
			cam_yaw -= event.relative.x * 0.004
			cam_pitch = clampf(cam_pitch - event.relative.y * 0.004, -1.2, 0.35)
			cam_pivot.rotation = Vector3(cam_pitch, 0.0, 0.0)
			player.rotation.y = cam_yaw

	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_ESCAPE or event.keycode == KEY_TAB:
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			else:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		elif event.keycode == KEY_E:
			_handle_interact()

	if event is InputEventMouseButton and event.pressed and Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		if not result_panel.visible:
			var mouse_pos: Vector2 = get_viewport().get_mouse_position()
			if mouse_pos.y > 160.0:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	var dir := Vector3.ZERO
	var forward: Vector3 = -player.transform.basis.z
	var right: Vector3 = player.transform.basis.x
	if Input.is_key_pressed(KEY_W): dir += forward
	if Input.is_key_pressed(KEY_S): dir -= forward
	if Input.is_key_pressed(KEY_A): dir -= right
	if Input.is_key_pressed(KEY_D): dir += right

	if dir.length() > 0.01:
		dir = dir.normalized()
	player.velocity.x = dir.x * 16.0
	player.velocity.z = dir.z * 16.0

	if not player.is_on_floor():
		player.velocity.y -= 24.0 * delta
	elif Input.is_key_pressed(KEY_SPACE):
		player.velocity.y = 9.0

	player.move_and_slide()

	if player.position.y < -1.0:
		player.position = SPAWN_POS
		player.velocity = Vector3.ZERO

	if dir.length() > 0.01:
		walk_phase += delta * 12.0
		var swing: float = sin(walk_phase) * 0.65
		stick_left_leg.rotation.x = swing
		stick_right_leg.rotation.x = -swing
		if held_landmark_data.is_empty():
			stick_left_arm.rotation = Vector3(-swing * 0.8, 0.0, 0.0)
			stick_right_arm.rotation = Vector3(swing * 0.8, 0.0, 0.0)
	else:
		stick_left_leg.rotation.x = lerpf(stick_left_leg.rotation.x, 0.0, 10.0 * delta)
		stick_right_leg.rotation.x = lerpf(stick_right_leg.rotation.x, 0.0, 10.0 * delta)
		if held_landmark_data.is_empty():
			stick_left_arm.rotation = stick_left_arm.rotation.lerp(Vector3.ZERO, 10.0 * delta)
			stick_right_arm.rotation = stick_right_arm.rotation.lerp(Vector3.ZERO, 10.0 * delta)

	# Когда стикман держит монумент — руки обнимают его спереди
	if not held_landmark_data.is_empty():
		stick_left_arm.rotation = stick_left_arm.rotation.lerp(Vector3(1.25, 0.0, 0.38), 12.0 * delta)
		stick_right_arm.rotation = stick_right_arm.rotation.lerp(Vector3(1.25, 0.0, -0.38), 12.0 * delta)

func _process(delta: float) -> void:
	elapsed_time += delta * timelapse_speed
	if Input.is_key_pressed(KEY_LEFT): cam_yaw += 2.2 * delta
	if Input.is_key_pressed(KEY_RIGHT): cam_yaw -= 2.2 * delta
	if Input.is_key_pressed(KEY_UP): cam_pitch = clampf(cam_pitch + 1.5 * delta, -1.2, 0.35)
	if Input.is_key_pressed(KEY_DOWN): cam_pitch = clampf(cam_pitch - 1.5 * delta, -1.2, 0.35)
	cam_pivot.rotation = Vector3(cam_pitch, 0.0, 0.0)
	player.rotation.y = cam_yaw

	_update_context_prompt()
	_process_animations(delta * timelapse_speed)
	_process_idle_effects()

func _update_context_prompt() -> void:
	var ppos: Vector3 = player.global_position
	var best_text: String = ""
	var min_d: float = 4.6

	for item in spawn_items:
		var node: Node3D = item["node"]
		if not is_instance_valid(node) or not node.visible:
			continue
		var d: float = ppos.distance_to(node.global_position)
		if d < min_d:
			min_d = d
			best_text = "[E] Взять: " + String(item["data"]["name"])

	for b in landmark_beacons:
		var bnode: Node3D = b["node"]
		var d: float = ppos.distance_to(bnode.global_position)
		if d < 4.6:
			if not held_landmark_data.is_empty():
				best_text = "[E] Установить: " + String(held_landmark_data["name"])
			elif not b["placed_data"].is_empty():
				best_text = "[E] Забрать: " + String(b["placed_data"]["name"])

	lbl_prompt.text = best_text

func _handle_interact() -> void:
	var ppos: Vector3 = player.global_position

	for item in spawn_items:
		var node: Node3D = item["node"]
		if not is_instance_valid(node) or not node.visible:
			continue
		if ppos.distance_to(node.global_position) < 4.6:
			if not held_landmark_data.is_empty():
				_set_spawn_item_visible(String(held_landmark_data["id"]), true)
			held_landmark_data = item["data"]
			node.visible = false
			_attach_held_visual(_create_landmark_mesh(held_landmark_data, 0.85))
			_update_hud()
			return

	for b in landmark_beacons:
		var bnode: MeshInstance3D = b["node"]
		if ppos.distance_to(bnode.global_position) < 4.6:
			if not held_landmark_data.is_empty():
				if not b["placed_data"].is_empty():
					_set_spawn_item_visible(String(b["placed_data"]["id"]), true)
				if is_instance_valid(b["placed_node"]):
					b["placed_node"].queue_free()

				var placed_lm: Dictionary = held_landmark_data
				b["placed_data"] = placed_lm
				held_landmark_data = {}
				if is_instance_valid(held_visual_node):
					held_visual_node.queue_free()
					held_visual_node = null

				_set_beacon_glow(bnode, false, Color(0.38, 0.40, 0.42))
				_start_landmark_timelapse(b, placed_lm)
				_update_hud()
				return
			elif not b["placed_data"].is_empty():
				held_landmark_data = b["placed_data"]
				b["placed_data"] = {}
				if is_instance_valid(b["placed_node"]):
					b["placed_node"].queue_free()
					b["placed_node"] = null

				_set_beacon_glow(bnode, true, Color(1.0, 0.80, 0.22))
				_attach_held_visual(_create_landmark_mesh(held_landmark_data, 0.85))
				_update_hud()
				return

func _set_spawn_item_visible(id: String, vis: bool) -> void:
	for item in spawn_items:
		if String(item["data"]["id"]) == id and is_instance_valid(item["node"]):
			item["node"].visible = vis

func _attach_held_visual(node: Node3D) -> void:
	if is_instance_valid(held_visual_node):
		held_visual_node.queue_free()
	held_visual_node = node
	held_visual_node.position = Vector3(0.0, 0.88, -0.52)
	player.add_child(held_visual_node)

# ==============================================================================
# АНИМАЦИИ ПОЯВЛЕНИЯ И ЖИВЫЕ ЭФФЕКТЫ
# ==============================================================================
func _start_landmark_timelapse(beacon: Dictionary, lm: Dictionary) -> void:
	var bnode: Node3D = beacon["node"]
	var root := Node3D.new()
	root.position = bnode.position - Vector3(0.0, 0.12, 0.0)
	add_child(root)
	beacon["placed_node"] = root

	var target_h: float = float(lm["height"])
	var model: Node3D = _create_landmark_mesh(lm, target_h)
	root.add_child(model)
	# Делаем установленную достопримечательность твёрдой (кроме плоских озёр)
	var ltype_col: String = String(lm["type"])
	if ltype_col != "lake":
		var solid := StaticBody3D.new()
		var col_shape := CollisionShape3D.new()
		var cyl := CylinderShape3D.new()
		cyl.radius = target_h * (0.42 if ltype_col == "building" else 0.50)
		cyl.height = target_h
		col_shape.shape = cyl
		col_shape.position = Vector3(0.0, target_h * 0.5, 0.0)
		solid.add_child(col_shape)
		root.add_child(solid)

		# Чтобы игрок не застрял внутри, чуть отодвигаем его наружу
		var diff: Vector3 = player.global_position - root.global_position
		diff.y = 0.0
		if diff.length() < cyl.radius + 0.7:
			var push_dir: Vector3 = diff.normalized() if diff.length() > 0.05 else Vector3(0.0, 0.0, 1.0)
			player.global_position = root.global_position + push_dir * (cyl.radius + 0.9) + Vector3(0.0, player.global_position.y, 0.0)
	_add_label_above(root, String(lm["name"]), target_h + 1.15)

	var photo_card: Node3D = _try_create_photo_card(String(lm["id"]), target_h)
	if photo_card != null:
		photo_card.position = Vector3(0.0, target_h * 0.56, -target_h * 0.72)
		root.add_child(photo_card)

	var ltype: String = String(lm["type"])
	var id: String = String(lm["id"])

	if ltype == "building":
		model.scale = Vector3(1.0, 0.02, 1.0)
		var workers := Node3D.new()
		for i in range(6):
			var w := MeshInstance3D.new()
			var wm := CapsuleMesh.new()
			wm.radius = 0.18
			wm.height = 0.72
			w.mesh = wm
			var ang: float = (TAU / 6.0) * float(i)
			w.position = Vector3(cos(ang) * 2.9, 0.36, sin(ang) * 2.9)
			var wmat := StandardMaterial3D.new()
			wmat.albedo_color = Color(0.86, 0.54, 0.24)
			w.material_override = wmat
			workers.add_child(w)

		var scaffold := MeshInstance3D.new()
		var scm := BoxMesh.new()
		scm.size = Vector3(3.8, target_h * 0.92, 3.8)
		scaffold.mesh = scm
		scaffold.position = Vector3(0.0, target_h * 0.46, 0.0)
		var scmat := StandardMaterial3D.new()
		scmat.albedo_color = Color(0.56, 0.38, 0.20, 0.22)
		scmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		scaffold.material_override = scmat
		workers.add_child(scaffold)
		root.add_child(workers)

		var dust: CPUParticles3D = _create_particles(Color(0.76, 0.70, 0.62), Vector3(0.0, 1.0, 0.0), 2.2)
		root.add_child(dust)

		active_animations.append({"kind": "lm_building", "root": root, "model": model, "workers": workers, "dust": dust, "t": 0.0, "duration": 4.8})

	elif ltype == "lake":
		model.scale = Vector3(0.05, 1.0, 0.05)
		var water_node: Node3D = model.get_node_or_null("WaterSurface")
		active_animations.append({"kind": "lm_lake", "root": root, "model": model, "t": 0.0, "duration": 4.0})
		if water_node != null:
			idle_effects.append({"kind": "lake_wave", "root": root, "node": water_node, "base_y": water_node.position.y, "phase": randf() * TAU})

	elif ltype == "waterfall":
		model.scale = Vector3(1.0, 0.02, 1.0)
		var stream := MeshInstance3D.new()
		var stm := BoxMesh.new()
		stm.size = Vector3(0.88, target_h * 0.86, 0.22)
		stream.mesh = stm
		stream.position = Vector3(0.0, target_h * 0.44, target_h * 0.14)
		stream.scale = Vector3(0.12, 0.01, 1.0)
		var stmat := StandardMaterial3D.new()
		stmat.albedo_color = Color(0.55, 0.90, 1.0, 0.90)
		stmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		stmat.emission_enabled = true
		stmat.emission = Color(0.35, 0.72, 0.95)
		stmat.emission_energy_multiplier = 0.35
		stmat.normal_enabled = true
		stmat.normal_texture = tex_water_bump
		stream.material_override = stmat
		root.add_child(stream)

		var splash: CPUParticles3D = _create_particles(Color(0.90, 0.98, 1.0), Vector3(0.0, 1.0, 0.65), 3.6)
		splash.position = Vector3(0.0, 0.22, target_h * 0.24)
		splash.emitting = false
		root.add_child(splash)

		active_animations.append({"kind": "lm_waterfall", "root": root, "model": model, "stream": stream, "splash": splash, "t": 0.0, "duration": 5.0})
		idle_effects.append({"kind": "waterfall_pulse", "root": root, "node": stream, "phase": randf() * TAU})

	else:
		model.scale = Vector3(1.0, 0.02, 1.0)
		var dust: CPUParticles3D = _create_particles(Color(0.65, 0.58, 0.52), Vector3(0.0, 1.0, 0.0), 2.5)
		root.add_child(dust)
		active_animations.append({"kind": "lm_mountain", "root": root, "model": model, "dust": dust, "t": 0.0, "duration": 4.2})

		if id == "ala_archa":
			var snow: CPUParticles3D = _create_particles(Color(0.96, 0.99, 1.0), Vector3(0.2, -1.0, 0.1), 1.4)
			snow.amount = 32
			snow.lifetime = 2.6
			snow.position = Vector3(0.0, target_h + 0.8, 0.0)
			snow.emitting = true
			root.add_child(snow)

func _process_animations(dt: float) -> void:
	for i in range(active_animations.size() - 1, -1, -1):
		var a: Dictionary = active_animations[i]
		var root: Node3D = a["root"]
		if not is_instance_valid(root):
			active_animations.remove_at(i)
			continue

		a["t"] = float(a["t"]) + dt
		var p: float = clampf(float(a["t"]) / float(a["duration"]), 0.0, 1.0)

		match String(a["kind"]):
			"lm_building":
				var model: Node3D = a["model"]
				var workers: Node3D = a["workers"]
				var dust: CPUParticles3D = a["dust"]
				model.scale = Vector3(1.0, clampf(p / 0.86, 0.02, 1.0), 1.0)
				workers.rotation.y += dt * 4.5
				dust.emitting = p < 0.86
				if p >= 0.94:
					workers.visible = false
			"lm_lake":
				var model: Node3D = a["model"]
				var lp: float = clampf(p, 0.05, 1.0)
				model.scale = Vector3(lp, 1.0, lp)
			"lm_waterfall":
				var model: Node3D = a["model"]
				var stream: MeshInstance3D = a["stream"]
				var splash: CPUParticles3D = a["splash"]
				if p < 0.44:
					model.scale = Vector3(1.0, clampf(p / 0.44, 0.02, 1.0), 1.0)
				else:
					model.scale = Vector3.ONE
					var wp: float = (p - 0.44) / 0.56
					stream.scale = Vector3(lerpf(0.15, 1.0, wp), wp, 1.0)
					splash.emitting = wp > 0.25
			"lm_mountain":
				var model: Node3D = a["model"]
				var dust: CPUParticles3D = a["dust"]
				model.scale = Vector3(1.0, clampf(p, 0.02, 1.0), 1.0)
				dust.emitting = p < 0.82
				model.position.x = sin(p * 42.0) * (1.0 - p) * 0.08

		if p >= 1.0:
			if String(a["kind"]) == "lm_mountain":
				var m: Node3D = a["model"]
				m.position.x = 0.0
			active_animations.remove_at(i)

func _process_idle_effects() -> void:
	for i in range(idle_effects.size() - 1, -1, -1):
		var fx: Dictionary = idle_effects[i]
		var root: Node3D = fx["root"]
		var node: Node3D = fx["node"]
		if not is_instance_valid(root) or not is_instance_valid(node):
			idle_effects.remove_at(i)
			continue
		var phase: float = float(fx["phase"])
		if String(fx["kind"]) == "lake_wave":
			node.position.y = float(fx["base_y"]) + sin(elapsed_time * 2.4 + phase) * 0.04
		elif String(fx["kind"]) == "waterfall_pulse":
			if node.scale.y > 0.9:
				node.scale.x = 0.92 + sin(elapsed_time * 7.5 + phase) * 0.14

# ==============================================================================
# ПРОВЕРКА РЕЗУЛЬТАТА
# ==============================================================================
func _on_finish_pressed() -> void:
	var correct: int = 0
	for b in landmark_beacons:
		var bnode: MeshInstance3D = b["node"]
		if not b["placed_data"].is_empty() and String(b["placed_data"]["id"]) == String(b["expected_id"]):
			correct += 1
			_set_beacon_glow(bnode, true, Color(0.20, 0.95, 0.30))
		else:
			_set_beacon_glow(bnode, true, Color(0.95, 0.20, 0.20))

	var percent: float = (float(correct) / float(landmark_beacons.size())) * 100.0
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	lbl_result.text = "РЕЗУЛЬТАТ:\n\nВерно: %d из %d\nТочность: %.0f%%" % [correct, landmark_beacons.size(), percent]
	result_panel.visible = true

# ==============================================================================
# АВТОЗАГРУЗКА .GLB / ФОТО + ВЫСОКОДЕТАЛИЗИРОВАННЫЕ PBR-МОДЕЛИ
# ==============================================================================
func _try_load_glb_model(id: String, target_h: float) -> Node3D:
	for ext in ["glb", "gltf"]:
		var path: String = "res://models/%s.%s" % [id, ext]
		if ResourceLoader.exists(path):
			var scene := load(path) as PackedScene
			if scene != null:
				var wrapper := Node3D.new()
				var inst := scene.instantiate() as Node3D
				wrapper.add_child(inst)
				var aabb := AABB()
				var has_aabb: bool = false
				for child in inst.find_children("*", "MeshInstance3D", true, false):
					var mi := child as MeshInstance3D
					if mi.mesh != null:
						var m_aabb: AABB = mi.global_transform * mi.mesh.get_aabb()
						if not has_aabb:
							aabb = m_aabb
							has_aabb = true
						else:
							aabb = aabb.merge(m_aabb)
				if has_aabb and aabb.size.y > 0.001:
					var s: float = target_h / aabb.size.y
					inst.scale = Vector3(s, s, s)
					inst.position = Vector3(
						-(aabb.position.x + aabb.size.x * 0.5) * s,
						-aabb.position.y * s,
						-(aabb.position.z + aabb.size.z * 0.5) * s
					)
				return wrapper
	return null

func _try_create_photo_card(id: String, target_h: float) -> Node3D:
	for ext in ["jpg", "jpeg", "png"]:
		var path: String = "res://photos/%s.%s" % [id, ext]
		if FileAccess.file_exists(path):
			var img := Image.load_from_file(ProjectSettings.globalize_path(path))
			if img != null and not img.is_empty():
				var tex := ImageTexture.create_from_image(img)
				var spr := Sprite3D.new()
				spr.texture = tex
				spr.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
				spr.pixel_size = (target_h * 0.72) / maxf(1.0, float(img.get_height()))
				return spr
	return null

func _add_pbr(parent: Node3D, mesh: Mesh, pos: Vector3, col: Color, bump: NoiseTexture2D = null, rough: float = 0.85, metal: float = 0.0, alpha: float = 1.0, node_name: String = "") -> MeshInstance3D:
	var m := MeshInstance3D.new()
	if node_name != "":
		m.name = node_name
	m.mesh = mesh
	m.position = pos
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(col.r, col.g, col.b, alpha)
	mat.roughness = rough
	mat.metallic = metal
	if bump != null:
		mat.normal_enabled = true
		mat.normal_texture = bump
	if alpha < 1.0:
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.material_override = mat
	parent.add_child(m)
	return m

func _add_pine(parent: Node3D, pos: Vector3, tree_h: float) -> void:
	var tr := CylinderMesh.new()
	tr.top_radius = tree_h * 0.05
	tr.bottom_radius = tree_h * 0.08
	tr.height = tree_h * 0.35
	_add_pbr(parent, tr, pos + Vector3(0.0, tree_h * 0.17, 0.0), Color(0.32, 0.22, 0.14), tex_stone_bump, 0.95)
	for tier in range(3):
		var c := CylinderMesh.new()
		c.top_radius = 0.02
		c.bottom_radius = tree_h * (0.28 - float(tier) * 0.06)
		c.height = tree_h * 0.36
		_add_pbr(parent, c, pos + Vector3(0.0, tree_h * (0.42 + float(tier) * 0.22), 0.0), Color(0.12, 0.34 + float(tier) * 0.04, 0.18), tex_ground_bump, 0.92)

func _create_landmark_mesh(lm: Dictionary, h: float) -> Node3D:
	var id: String = String(lm["id"])
	var glb: Node3D = _try_load_glb_model(id, h)
	if glb != null:
		return glb

	var n := Node3D.new()
	var col: Color = lm["color"]

	match id:
		"burana":
			# Широкая, приземистая терракотовая башня со срезанной вершиной + лестница + балбалы
			var b_terracotta: Color = Color(0.60, 0.26, 0.14)
			var b_dark: Color = Color(0.38, 0.15, 0.09)

			var b_grass: BoxMesh = BoxMesh.new()
			b_grass.size = Vector3(h * 0.80, h * 0.04, h * 0.80)
			_add_pbr(n, b_grass, Vector3(0.0, h * 0.02, 0.0), Color(0.30, 0.44, 0.22), tex_stone_bump, 0.95)

			var b_plinth: CylinderMesh = CylinderMesh.new()
			b_plinth.radial_segments = 8
			b_plinth.top_radius = h * 0.26
			b_plinth.bottom_radius = h * 0.29
			b_plinth.height = h * 0.20
			_add_pbr(n, b_plinth, Vector3(0.0, h * 0.14, 0.0), b_dark, tex_brick_bump, 0.90)

			var b_shaft: CylinderMesh = CylinderMesh.new()
			b_shaft.radial_segments = 24
			b_shaft.top_radius = h * 0.175
			b_shaft.bottom_radius = h * 0.25
			b_shaft.height = h * 0.62
			_add_pbr(n, b_shaft, Vector3(0.0, h * 0.54, 0.0), b_terracotta, tex_brick_bump, 0.88)

			for b_band_t: float in [0.38, 0.56, 0.74]:
				var b_band: CylinderMesh = CylinderMesh.new()
				var b_r: float = lerpf(h * 0.25, h * 0.175, (b_band_t - 0.23) / 0.62) + h * 0.008
				b_band.radial_segments = 24
				b_band.top_radius = b_r
				b_band.bottom_radius = b_r
				b_band.height = h * 0.04
				_add_pbr(n, b_band, Vector3(0.0, h * b_band_t, 0.0), b_dark, tex_brick_bump, 0.92)

			# Плоская срезанная верхушка (без купола)
			var b_cap: CylinderMesh = CylinderMesh.new()
			b_cap.radial_segments = 24
			b_cap.top_radius = h * 0.185
			b_cap.bottom_radius = h * 0.185
			b_cap.height = h * 0.03
			_add_pbr(n, b_cap, Vector3(0.0, h * 0.86, 0.0), b_dark, tex_brick_bump, 0.92)

			# Металлическая лестница и мостик сбоку
			var b_pole: CylinderMesh = CylinderMesh.new()
			b_pole.top_radius = h * 0.02
			b_pole.bottom_radius = h * 0.02
			b_pole.height = h * 0.38
			_add_pbr(n, b_pole, Vector3(-h * 0.34, h * 0.19, 0.0), Color(0.22, 0.25, 0.30), null, 0.45, 0.7)
			var b_bridge: BoxMesh = BoxMesh.new()
			b_bridge.size = Vector3(h * 0.16, h * 0.03, h * 0.10)
			_add_pbr(n, b_bridge, Vector3(-h * 0.26, h * 0.35, 0.0), Color(0.32, 0.36, 0.42), null, 0.45, 0.7)

			# Серые балбалы перед башней
			for bi: int in range(4):
				var bal: CapsuleMesh = CapsuleMesh.new()
				bal.radius = h * 0.035
				bal.height = h * 0.14
				_add_pbr(n, bal, Vector3(-h * 0.24 + float(bi) * h * 0.16, h * 0.09, h * 0.32), Color(0.50, 0.48, 0.44), tex_stone_bump, 0.95)

		"uzgen":
			# Высокий тонкий золотистый минарет с бирюзовыми поясами, куполом и мавзолеем сбоку
			var u_sand: Color = Color(0.88, 0.73, 0.44)
			var u_ochre: Color = Color(0.70, 0.52, 0.28)
			var u_turq: Color = Color(0.12, 0.64, 0.68)

			var u_base: BoxMesh = BoxMesh.new()
			u_base.size = Vector3(h * 0.78, h * 0.04, h * 0.66)
			_add_pbr(n, u_base, Vector3(0.0, h * 0.02, 0.0), u_ochre, tex_stone_bump, 0.90)

			var u_plinth: CylinderMesh = CylinderMesh.new()
			u_plinth.radial_segments = 8
			u_plinth.top_radius = h * 0.15
			u_plinth.bottom_radius = h * 0.175
			u_plinth.height = h * 0.12
			_add_pbr(n, u_plinth, Vector3(-h * 0.12, h * 0.09, 0.0), u_ochre, tex_brick_bump, 0.86)

			var u_shaft: CylinderMesh = CylinderMesh.new()
			u_shaft.radial_segments = 24
			u_shaft.top_radius = h * 0.08
			u_shaft.bottom_radius = h * 0.145
			u_shaft.height = h * 0.78
			_add_pbr(n, u_shaft, Vector3(-h * 0.12, h * 0.54, 0.0), u_sand, tex_brick_bump, 0.82)

			for u_band_t: float in [0.32, 0.50, 0.68, 0.84]:
				var u_band: CylinderMesh = CylinderMesh.new()
				var u_r: float = lerpf(h * 0.145, h * 0.08, (u_band_t - 0.15) / 0.78) + h * 0.008
				u_band.radial_segments = 24
				u_band.top_radius = u_r
				u_band.bottom_radius = u_r
				u_band.height = h * 0.04
				_add_pbr(n, u_band, Vector3(-h * 0.12, h * u_band_t, 0.0), u_turq, null, 0.35)

			# Фонарь и бирюзовый купол сверху
			var u_crown: CylinderMesh = CylinderMesh.new()
			u_crown.radial_segments = 12
			u_crown.top_radius = h * 0.105
			u_crown.bottom_radius = h * 0.095
			u_crown.height = h * 0.10
			_add_pbr(n, u_crown, Vector3(-h * 0.12, h * 0.96, 0.0), u_sand, tex_brick_bump, 0.82)

			var u_dome: SphereMesh = SphereMesh.new()
			u_dome.radius = h * 0.105
			u_dome.height = h * 0.17
			_add_pbr(n, u_dome, Vector3(-h * 0.12, h * 1.03, 0.0), u_turq, null, 0.32)

			# Маленький мавзолей рядом с минаретом
			var u_maus: BoxMesh = BoxMesh.new()
			u_maus.size = Vector3(h * 0.28, h * 0.28, h * 0.28)
			_add_pbr(n, u_maus, Vector3(h * 0.19, h * 0.18, 0.04), u_sand, tex_brick_bump, 0.85)

			var u_mdome: SphereMesh = SphereMesh.new()
			u_mdome.radius = h * 0.115
			u_mdome.height = h * 0.14
			_add_pbr(n, u_mdome, Vector3(h * 0.19, h * 0.35, 0.04), u_ochre, tex_brick_bump, 0.86)

			var u_door: BoxMesh = BoxMesh.new()
			u_door.size = Vector3(h * 0.09, h * 0.15, h * 0.03)
			_add_pbr(n, u_door, Vector3(h * 0.19, h * 0.12, h * 0.18), Color(0.16, 0.12, 0.10), null, 0.92)

		"dungan":
			# Терраса, бирюзово-белый зал, красные колонны, ромбовидные фронтоны, пагода
			var base := BoxMesh.new()
			base.size = Vector3(h * 1.12, h * 0.12, h * 0.72)
			_add_pbr(n, base, Vector3(0.0, h * 0.06, 0.0), Color(0.74, 0.75, 0.76), tex_stone_bump, 0.90)

			var hall := BoxMesh.new()
			hall.size = Vector3(h * 0.88, h * 0.36, h * 0.50)
			_add_pbr(n, hall, Vector3(0.0, h * 0.30, 0.0), Color(0.92, 0.94, 0.95), tex_stone_bump, 0.82)

			var dado := BoxMesh.new()
			dado.size = Vector3(h * 0.90, h * 0.10, h * 0.52)
			_add_pbr(n, dado, Vector3(0.0, h * 0.17, 0.0), Color(0.12, 0.58, 0.74), null, 0.65)

			for px in [-0.42, -0.21, 0.0, 0.21, 0.42]:
				var pil := CylinderMesh.new()
				pil.top_radius = h * 0.028
				pil.bottom_radius = h * 0.030
				pil.height = h * 0.38
				_add_pbr(n, pil, Vector3(h * float(px), h * 0.30, h * 0.28), Color(0.86, 0.28, 0.10), null, 0.55)
				_add_pbr(n, pil, Vector3(h * float(px), h * 0.30, -h * 0.28), Color(0.86, 0.28, 0.10), null, 0.55)

			var frieze := BoxMesh.new()
			frieze.size = Vector3(h * 1.16, h * 0.09, h * 0.78)
			_add_pbr(n, frieze, Vector3(0.0, h * 0.52, 0.0), Color(0.08, 0.52, 0.68), null, 0.58)

			# Тройной цветной фронтон (зелёно-оранжевые ромбы)
			for gx in [-0.28, 0.0, 0.28]:
				var gable := CylinderMesh.new()
				gable.radial_segments = 4
				gable.top_radius = h * 0.02
				gable.bottom_radius = h * 0.19
				gable.height = h * 0.24
				var gc: Color = Color(0.12, 0.58, 0.34) if is_zero_approx(float(gx)) else Color(0.88, 0.50, 0.16)
				var gm := _add_pbr(n, gable, Vector3(h * float(gx), h * 0.68, h * 0.12), gc, null, 0.68)
				gm.rotation_degrees = Vector3(0.0, 45.0, 0.0)

			var roof := CylinderMesh.new()
			roof.radial_segments = 4
			roof.top_radius = h * 0.04
			roof.bottom_radius = h * 0.52
			roof.height = h * 0.30
			var rm := _add_pbr(n, roof, Vector3(0.0, h * 0.72, -h * 0.04), Color(0.14, 0.54, 0.40), tex_stone_bump, 0.72)
			rm.rotation_degrees = Vector3(0.0, 45.0, 0.0)

			var spire := CylinderMesh.new()
			spire.top_radius = h * 0.015
			spire.bottom_radius = h * 0.045
			spire.height = h * 0.14
			_add_pbr(n, spire, Vector3(0.0, h * 0.92, -h * 0.04), Color(0.95, 0.78, 0.24), null, 0.28, 0.85)

		"tash_rabat":
			var walls := BoxMesh.new()
			walls.size = Vector3(h * 1.28, h * 0.34, h * 0.96)
			_add_pbr(n, walls, Vector3(0.0, h * 0.17, 0.0), col, tex_stone_bump, 0.94)

			var portal := BoxMesh.new()
			portal.size = Vector3(h * 0.34, h * 0.48, h * 0.22)
			_add_pbr(n, portal, Vector3(0.0, h * 0.24, h * 0.42), col.lightened(0.06), tex_stone_bump, 0.92)

			var gate := BoxMesh.new()
			gate.size = Vector3(h * 0.15, h * 0.27, h * 0.08)
			_add_pbr(n, gate, Vector3(0.0, h * 0.135, h * 0.50), Color(0.09, 0.08, 0.07), null, 0.98)

			for cx in [-0.62, 0.62]:
				for cz in [-0.44, 0.44]:
					var tower := CylinderMesh.new()
					tower.top_radius = h * 0.105
					tower.bottom_radius = h * 0.125
					tower.height = h * 0.44
					_add_pbr(n, tower, Vector3(h * float(cx), h * 0.22, h * float(cz)), col.darkened(0.08), tex_stone_bump, 0.94)

			var drum := CylinderMesh.new()
			drum.top_radius = h * 0.29
			drum.bottom_radius = h * 0.30
			drum.height = h * 0.18
			_add_pbr(n, drum, Vector3(0.0, h * 0.40, -h * 0.05), col.darkened(0.06), tex_stone_bump, 0.94)

			var dome := SphereMesh.new()
			dome.radius = h * 0.285
			dome.height = h * 0.38
			_add_pbr(n, dome, Vector3(0.0, h * 0.50, -h * 0.05), col.darkened(0.14), tex_stone_bump, 0.92)

		"manas":
			var plinth := BoxMesh.new()
			plinth.size = Vector3(h * 0.78, h * 0.09, h * 0.78)
			_add_pbr(n, plinth, Vector3(0.0, h * 0.045, 0.0), col.darkened(0.18), tex_stone_bump, 0.92)

			var body := BoxMesh.new()
			body.size = Vector3(h * 0.58, h * 0.52, h * 0.58)
			_add_pbr(n, body, Vector3(0.0, h * 0.35, 0.0), col, tex_brick_bump, 0.86)

			var arch := BoxMesh.new()
			arch.size = Vector3(h * 0.22, h * 0.34, h * 0.06)
			_add_pbr(n, arch, Vector3(0.0, h * 0.24, h * 0.28), col.darkened(0.45), tex_brick_bump, 0.92)

			for cx in [-0.285, 0.285]:
				var corner := CylinderMesh.new()
				corner.top_radius = h * 0.036
				corner.bottom_radius = h * 0.036
				corner.height = h * 0.60
				_add_pbr(n, corner, Vector3(h * float(cx), h * 0.39, h * 0.28), col.lightened(0.08), tex_brick_bump, 0.84)

			var drum := CylinderMesh.new()
			drum.radial_segments = 14
			drum.top_radius = h * 0.275
			drum.bottom_radius = h * 0.285
			drum.height = h * 0.09
			_add_pbr(n, drum, Vector3(0.0, h * 0.64, 0.0), col.darkened(0.14), tex_brick_bump, 0.88)

			var cone := CylinderMesh.new()
			cone.radial_segments = 14
			cone.top_radius = h * 0.025
			cone.bottom_radius = h * 0.28
			cone.height = h * 0.42
			_add_pbr(n, cone, Vector3(0.0, h * 0.86, 0.0), col.lightened(0.06), tex_brick_bump, 0.84)

		"shah_fazil":
			var cube := BoxMesh.new()
			cube.size = Vector3(h * 0.64, h * 0.52, h * 0.64)
			_add_pbr(n, cube, Vector3(0.0, h * 0.26, 0.0), col, tex_stone_bump, 0.86)

			var door := BoxMesh.new()
			door.size = Vector3(h * 0.16, h * 0.28, h * 0.05)
			_add_pbr(n, door, Vector3(0.0, h * 0.14, h * 0.32), col.darkened(0.42), tex_stone_bump, 0.94)

			var cornice := BoxMesh.new()
			cornice.size = Vector3(h * 0.68, h * 0.06, h * 0.68)
			_add_pbr(n, cornice, Vector3(0.0, h * 0.53, 0.0), col.darkened(0.14), tex_stone_bump, 0.88)

			var dome := SphereMesh.new()
			dome.radius = h * 0.29
			dome.height = h * 0.48
			_add_pbr(n, dome, Vector3(0.0, h * 0.66, 0.0), Color(0.93, 0.90, 0.83), tex_stone_bump, 0.82)

		"sary_chelek":
			# Реальное очертание Сары-Челека: узкое извилистое ущельное озеро (С-Ю)
			var sc_pts: PackedVector2Array = PackedVector2Array([
				Vector2(-0.18, -0.95),
				Vector2(-0.04, -0.92),
				Vector2(0.06, -0.70),
				Vector2(0.02, -0.45),
				Vector2(0.18, -0.22),
				Vector2(0.24, 0.08),
				Vector2(0.14, 0.36),
				Vector2(0.22, 0.65),
				Vector2(0.12, 0.94),
				Vector2(-0.04, 0.96),
				Vector2(-0.08, 0.66),
				Vector2(-0.16, 0.36),
				Vector2(-0.06, 0.06),
				Vector2(-0.14, -0.24),
				Vector2(-0.24, -0.52),
				Vector2(-0.22, -0.78),
			])
			var sc_shore_mesh: ArrayMesh = _make_lake_poly_mesh(sc_pts, 0.16, h * 0.92)
			var sc_shore_mi: MeshInstance3D = _add_pbr(n, sc_shore_mesh, Vector3(0.0, 0.02, 0.0), Color(0.20, 0.36, 0.16), tex_ground_bump, 0.94)
			if sc_shore_mi.material_override is StandardMaterial3D:
				(sc_shore_mi.material_override as StandardMaterial3D).cull_mode = BaseMaterial3D.CULL_DISABLED

			var sc_water_mesh: ArrayMesh = _make_lake_poly_mesh(sc_pts, 0.14, h * 0.72)
			var sc_water_mi: MeshInstance3D = _add_pbr(n, sc_water_mesh, Vector3(0.0, 0.09, 0.0), Color(0.06, 0.42, 0.46), tex_water_bump, 0.10, 0.28, 0.88, "WaterSurface")
			if sc_water_mi.material_override is StandardMaterial3D:
				(sc_water_mi.material_override as StandardMaterial3D).cull_mode = BaseMaterial3D.CULL_DISABLED

			# Скалистые склоны ущелья с запада и востока
			for side: float in [-1.0, 1.0]:
				var cliff: CylinderMesh = CylinderMesh.new()
				cliff.radial_segments = 7
				cliff.top_radius = h * 0.12
				cliff.bottom_radius = h * 0.32
				cliff.height = h * 0.54
				_add_pbr(n, cliff, Vector3(side * h * 0.52, h * 0.30, -h * 0.08), Color(0.40, 0.38, 0.35), tex_ground_bump, 0.94)

			# Ели вдоль узкого берега
			var sc_pines: Array[Vector2] = [
				Vector2(-0.34, -0.58), Vector2(0.28, -0.52),
				Vector2(-0.30, -0.10), Vector2(0.36, 0.02),
				Vector2(-0.32, 0.38), Vector2(0.34, 0.42),
				Vector2(-0.24, 0.78), Vector2(0.26, 0.74),
			]
			for pi: int in range(sc_pines.size()):
				var pp: Vector2 = sc_pines[pi]
				_add_pine(n, Vector3(pp.x * h, 0.16, pp.y * h), h * (0.28 + float(pi % 2) * 0.09))

		"son_kul":
			# Реальное очертание Сон-Куля: широкая степная «фасоль» (З-В), без деревьев + юрты
			var sk_pts: PackedVector2Array = PackedVector2Array([
				Vector2(-0.96, 0.08),
				Vector2(-0.84, -0.28),
				Vector2(-0.56, -0.50),
				Vector2(-0.18, -0.54),
				Vector2(0.18, -0.44),
				Vector2(0.56, -0.42),
				Vector2(0.86, -0.22),
				Vector2(0.98, 0.02),
				Vector2(0.84, 0.24),
				Vector2(0.52, 0.34),
				Vector2(0.14, 0.42),
				Vector2(-0.24, 0.50),
				Vector2(-0.62, 0.46),
				Vector2(-0.88, 0.32),
			])
			var sk_shore_mesh: ArrayMesh = _make_lake_poly_mesh(sk_pts, 0.14, h * 0.96)
			var sk_shore_mi: MeshInstance3D = _add_pbr(n, sk_shore_mesh, Vector3(0.0, 0.02, 0.0), Color(0.62, 0.68, 0.30), tex_ground_bump, 0.92)
			if sk_shore_mi.material_override is StandardMaterial3D:
				(sk_shore_mi.material_override as StandardMaterial3D).cull_mode = BaseMaterial3D.CULL_DISABLED

			var sk_water_mesh: ArrayMesh = _make_lake_poly_mesh(sk_pts, 0.12, h * 0.78)
			var sk_water_mi: MeshInstance3D = _add_pbr(n, sk_water_mesh, Vector3(0.0, 0.08, 0.0), Color(0.18, 0.58, 0.88), tex_water_bump, 0.08, 0.32, 0.88, "WaterSurface")
			if sk_water_mi.material_override is StandardMaterial3D:
				(sk_water_mi.material_override as StandardMaterial3D).cull_mode = BaseMaterial3D.CULL_DISABLED

			# 3 белые юрты с красным узором на северном/восточном берегу джайлоо
			var yurt_spots: Array[Vector2] = [
				Vector2(-0.34, -0.60),
				Vector2(0.08, -0.56),
				Vector2(0.46, -0.52),
			]
			for yp: Vector2 in yurt_spots:
				var yx: float = yp.x * h
				var yz: float = yp.y * h

				var yb: CylinderMesh = CylinderMesh.new()
				yb.top_radius = h * 0.105
				yb.bottom_radius = h * 0.11
				yb.height = h * 0.11
				_add_pbr(n, yb, Vector3(yx, 0.22, yz), Color(0.95, 0.93, 0.88), tex_ground_bump, 0.90)

				var yband: CylinderMesh = CylinderMesh.new()
				yband.top_radius = h * 0.112
				yband.bottom_radius = h * 0.112
				yband.height = h * 0.025
				_add_pbr(n, yband, Vector3(yx, 0.26, yz), Color(0.76, 0.20, 0.16), null, 0.75)

				var yd: SphereMesh = SphereMesh.new()
				yd.radius = h * 0.11
				yd.height = h * 0.12
				_add_pbr(n, yd, Vector3(yx, 0.29, yz), Color(0.97, 0.96, 0.92), tex_ground_bump, 0.88)

				var tunduk: CylinderMesh = CylinderMesh.new()
				tunduk.top_radius = h * 0.03
				tunduk.bottom_radius = h * 0.03
				tunduk.height = h * 0.015
				_add_pbr(n, tunduk, Vector3(yx, 0.36, yz), Color(0.45, 0.24, 0.12), null, 0.85)

		"sulaiman":
			var peaks := [
				[Vector3(-h * 0.46, h * 0.26, 0.0), h * 0.24, h * 0.52],
				[Vector3(-h * 0.22, h * 0.38, -h * 0.04), h * 0.30, h * 0.76],
				[Vector3(0.04, h * 0.49, 0.0), h * 0.36, h * 0.98],
				[Vector3(h * 0.32, h * 0.36, 0.04), h * 0.28, h * 0.72],
				[Vector3(h * 0.52, h * 0.24, 0.0), h * 0.22, h * 0.48]
			]
			for pk in peaks:
				var pm := CylinderMesh.new()
				pm.top_radius = h * 0.07
				pm.bottom_radius = float(pk[1])
				pm.height = float(pk[2])
				_add_pbr(n, pm, pk[0], col, tex_stone_bump, 0.95)
			# Характерная арка музея в скале Сулайман-Тоо
			var museum := SphereMesh.new()
			museum.radius = h * 0.12
			museum.height = h * 0.22
			_add_pbr(n, museum, Vector3(h * 0.06, h * 0.48, h * 0.22), Color(0.82, 0.83, 0.85), tex_stone_bump, 0.78)

		"skazka":
			for si in range(11):
				var sm := CylinderMesh.new()
				var sh: float = h * (0.42 + float((si * 7) % 5) * 0.14)
				sm.top_radius = h * 0.03
				sm.bottom_radius = h * 0.14
				sm.height = sh
				var ox: float = (float(si) - 5.0) * h * 0.11
				var oz: float = sin(float(si) * 1.4) * h * 0.18
				var c_tint: Color = col.lightened(0.10) if si % 2 == 0 else col.darkened(0.12)
				_add_pbr(n, sm, Vector3(ox, sh * 0.5, oz), c_tint, tex_stone_bump, 0.92)

		"ala_archa":
			for ai in [-0.34, 0.0, 0.34]:
				var ah: float = h * (1.0 if is_zero_approx(float(ai)) else 0.74)
				var base := CylinderMesh.new()
				base.top_radius = h * 0.035
				base.bottom_radius = h * 0.30
				base.height = ah
				_add_pbr(n, base, Vector3(h * float(ai), ah * 0.5, 0.0), col, tex_stone_bump, 0.94)

				var snow := CylinderMesh.new()
				snow.top_radius = h * 0.035
				snow.bottom_radius = h * 0.13
				snow.height = ah * 0.40
				_add_pbr(n, snow, Vector3(h * float(ai), ah * 0.82, 0.0), Color(0.95, 0.98, 1.0), tex_ground_bump, 0.78)

			_add_pine(n, Vector3(-h * 0.44, 0.0, h * 0.24), h * 0.34)
			_add_pine(n, Vector3(h * 0.42, 0.0, h * 0.22), h * 0.30)

		"kan_i_gut":
			var rock := CylinderMesh.new()
			rock.top_radius = h * 0.24
			rock.bottom_radius = h * 0.56
			rock.height = h * 0.88
			_add_pbr(n, rock, Vector3(0.0, h * 0.44, 0.0), col, tex_stone_bump, 0.96)
			var cave := BoxMesh.new()
			cave.size = Vector3(h * 0.30, h * 0.36, h * 0.20)
			_add_pbr(n, cave, Vector3(0.0, h * 0.18, h * 0.36), Color(0.05, 0.04, 0.04), null, 1.0)

		"aigul":
			var hill := CylinderMesh.new()
			hill.top_radius = h * 0.14
			hill.bottom_radius = h * 0.54
			hill.height = h * 0.86
			_add_pbr(n, hill, Vector3(0.0, h * 0.43, 0.0), col, tex_stone_bump, 0.94)
			for fi in range(6):
				var ang: float = float(fi) * (TAU / 6.0)
				var fx: float = cos(ang) * h * 0.28
				var fz: float = sin(ang) * h * 0.28
				var stem := CylinderMesh.new()
				stem.top_radius = h * 0.015
				stem.bottom_radius = h * 0.02
				stem.height = h * 0.16
				_add_pbr(n, stem, Vector3(fx, h * 0.28, fz), Color(0.18, 0.48, 0.18), null, 0.85)
				var fl := SphereMesh.new()
				fl.radius = h * 0.055
				_add_pbr(n, fl, Vector3(fx, h * 0.37, fz), Color(0.96, 0.34, 0.10), null, 0.60)

	return n

func _create_beacon_ring(col: Color, radius: float) -> MeshInstance3D:
	var m := MeshInstance3D.new()
	var tm := TorusMesh.new()
	tm.inner_radius = radius * 0.78
	tm.outer_radius = radius
	m.mesh = tm
	var mat := StandardMaterial3D.new()
	mat.albedo_color = col
	mat.emission_enabled = true
	mat.emission = col
	mat.emission_energy_multiplier = 0.85
	m.material_override = mat
	return m

func _set_beacon_glow(m: MeshInstance3D, glowing: bool, col: Color) -> void:
	var mat := m.material_override as StandardMaterial3D
	if mat:
		mat.albedo_color = col
		mat.emission_enabled = glowing
		mat.emission = col
		mat.emission_energy_multiplier = 0.85 if glowing else 0.0

func _create_particles(col: Color, dir: Vector3, vel: float) -> CPUParticles3D:
	var p := CPUParticles3D.new()
	p.amount = 24
	p.lifetime = 1.2
	p.direction = dir
	p.spread = 55.0
	p.initial_velocity_min = vel * 0.6
	p.initial_velocity_max = vel
	var bm := BoxMesh.new()
	bm.size = Vector3(0.22, 0.22, 0.22)
	p.mesh = bm
	var mat := StandardMaterial3D.new()
	mat.albedo_color = col
	p.material_override = mat
	return p

func _add_label_above(parent: Node3D, txt: String, y_offset: float) -> void:
	var l: Label3D = Label3D.new()
	l.text = txt
	l.position = Vector3(0.0, y_offset + 0.5, 0.0)
	l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	l.font_size = 58
	l.pixel_size = 0.011
	l.modulate = Color(1.0, 1.0, 1.0)
	l.outline_modulate = Color(0.06, 0.08, 0.12)
	l.outline_size = 20
	l.no_depth_test = true
	l.shaded = false
	parent.add_child(l)

func _update_hud() -> void:
	var done: int = 0
	for b in landmark_beacons:
		if not b["placed_data"].is_empty():
			done += 1
	lbl_progress.text = "Установлено: %d / %d" % [done, landmark_beacons.size()]
	lbl_hand.text = "В руках: " + (String(held_landmark_data["name"]) if not held_landmark_data.is_empty() else "ничего")

func _show_msg(txt: String) -> void:
	lbl_message.text = txt

func _make_burana_distinct() -> Node3D:
	var root: Node3D = Node3D.new()

	var brick_mat: StandardMaterial3D = StandardMaterial3D.new()
	brick_mat.albedo_color = Color(0.58, 0.25, 0.14)
	brick_mat.roughness = 0.88

	var dark_mat: StandardMaterial3D = StandardMaterial3D.new()
	dark_mat.albedo_color = Color(0.36, 0.15, 0.09)
	dark_mat.roughness = 0.92

	var metal_mat: StandardMaterial3D = StandardMaterial3D.new()
	metal_mat.albedo_color = Color(0.18, 0.20, 0.24)
	metal_mat.metallic = 0.65
	metal_mat.roughness = 0.40

	var stone_mat: StandardMaterial3D = StandardMaterial3D.new()
	stone_mat.albedo_color = Color(0.52, 0.50, 0.47)
	stone_mat.roughness = 0.90

	var grass_mat: StandardMaterial3D = StandardMaterial3D.new()
	grass_mat.albedo_color = Color(0.32, 0.46, 0.24)
	grass_mat.roughness = 0.95

	# Зелёная площадка у основания
	var base: MeshInstance3D = MeshInstance3D.new()
	var base_m: BoxMesh = BoxMesh.new()
	base_m.size = Vector3(3.6, 0.14, 3.6)
	base.mesh = base_m
	base.position = Vector3(0.0, 0.07, 0.0)
	base.material_override = grass_mat
	root.add_child(base)

	# Широкий восьмигранный цоколь
	var plinth: MeshInstance3D = MeshInstance3D.new()
	var plinth_m: CylinderMesh = CylinderMesh.new()
	plinth_m.radial_segments = 8
	plinth_m.bottom_radius = 1.18
	plinth_m.top_radius = 1.05
	plinth_m.height = 0.65
	plinth.mesh = plinth_m
	plinth.position = Vector3(0.0, 0.45, 0.0)
	plinth.material_override = dark_mat
	root.add_child(plinth)

	# Толстый терракотовый ствол со срезанной вершиной
	var shaft: MeshInstance3D = MeshInstance3D.new()
	var shaft_m: CylinderMesh = CylinderMesh.new()
	shaft_m.radial_segments = 24
	shaft_m.bottom_radius = 0.98
	shaft_m.top_radius = 0.60
	shaft_m.height = 4.6
	shaft.mesh = shaft_m
	shaft.position = Vector3(0.0, 3.05, 0.0)
	shaft.material_override = brick_mat
	root.add_child(shaft)

	# Тёмные кирпичные кольца
	var ring_heights: Array[float] = [1.8, 3.2, 4.6]
	for rh: float in ring_heights:
		var t: float = (rh - 0.75) / 4.6
		var r: float = lerpf(0.98, 0.60, clampf(t, 0.0, 1.0)) + 0.05
		var ring: MeshInstance3D = MeshInstance3D.new()
		var rm: CylinderMesh = CylinderMesh.new()
		rm.radial_segments = 24
		rm.bottom_radius = r
		rm.top_radius = r
		rm.height = 0.22
		ring.mesh = rm
		ring.position = Vector3(0.0, rh, 0.0)
		ring.material_override = dark_mat
		root.add_child(ring)

	# Плоская верхушка (без купола!)
	var cap: MeshInstance3D = MeshInstance3D.new()
	var cap_m: CylinderMesh = CylinderMesh.new()
	cap_m.radial_segments = 24
	cap_m.bottom_radius = 0.63
	cap_m.top_radius = 0.63
	cap_m.height = 0.16
	cap.mesh = cap_m
	cap.position = Vector3(0.0, 5.42, 0.0)
	cap.material_override = dark_mat
	root.add_child(cap)

	# Боковая металлическая лестница
	var stair: MeshInstance3D = MeshInstance3D.new()
	var stair_m: BoxMesh = BoxMesh.new()
	stair_m.size = Vector3(0.32, 3.2, 0.42)
	stair.mesh = stair_m
	stair.position = Vector3(0.98, 1.75, 0.0)
	stair.rotation_degrees = Vector3(0.0, 0.0, 14.0)
	stair.material_override = metal_mat
	root.add_child(stair)

	# Балбалы (каменные фигуры) перед башней
	for i: int in range(4):
		var balbal: MeshInstance3D = MeshInstance3D.new()
		var bm: CylinderMesh = CylinderMesh.new()
		bm.bottom_radius = 0.12
		bm.top_radius = 0.09
		bm.height = 0.55 + float(i % 2) * 0.15
		balbal.mesh = bm
		balbal.position = Vector3(-1.05 + float(i) * 0.70, 0.35, 1.25)
		balbal.material_override = stone_mat
		root.add_child(balbal)

	return root


func _make_uzgen_distinct() -> Node3D:
	var root: Node3D = Node3D.new()

	var sand_mat: StandardMaterial3D = StandardMaterial3D.new()
	sand_mat.albedo_color = Color(0.86, 0.72, 0.44)
	sand_mat.roughness = 0.80

	var ochre_mat: StandardMaterial3D = StandardMaterial3D.new()
	ochre_mat.albedo_color = Color(0.70, 0.52, 0.28)
	ochre_mat.roughness = 0.84

	var turquoise_mat: StandardMaterial3D = StandardMaterial3D.new()
	turquoise_mat.albedo_color = Color(0.12, 0.64, 0.68)
	turquoise_mat.roughness = 0.35

	var door_mat: StandardMaterial3D = StandardMaterial3D.new()
	door_mat.albedo_color = Color(0.15, 0.12, 0.10)
	door_mat.roughness = 0.90

	# Светлая песчаная площадка
	var base: MeshInstance3D = MeshInstance3D.new()
	var base_m: BoxMesh = BoxMesh.new()
	base_m.size = Vector3(3.4, 0.14, 3.4)
	base.mesh = base_m
	base.position = Vector3(0.0, 0.07, 0.0)
	base.material_override = ochre_mat
	root.add_child(base)

	# Узкий восьмигранный цоколь
	var plinth: MeshInstance3D = MeshInstance3D.new()
	var plinth_m: CylinderMesh = CylinderMesh.new()
	plinth_m.radial_segments = 8
	plinth_m.bottom_radius = 0.76
	plinth_m.top_radius = 0.66
	plinth_m.height = 0.55
	plinth.mesh = plinth_m
	plinth.position = Vector3(-0.35, 0.40, 0.0)
	plinth.material_override = ochre_mat
	root.add_child(plinth)

	# Высокий тонкий золотистый ствол
	var shaft: MeshInstance3D = MeshInstance3D.new()
	var shaft_m: CylinderMesh = CylinderMesh.new()
	shaft_m.radial_segments = 24
	shaft_m.bottom_radius = 0.58
	shaft_m.top_radius = 0.32
	shaft_m.height = 5.0
	shaft.mesh = shaft_m
	shaft.position = Vector3(-0.35, 3.15, 0.0)
	shaft.material_override = sand_mat
	root.add_child(shaft)

	# Бирюзовые декоративные пояса
	var band_y: Array[float] = [1.85, 3.15, 4.45, 5.45]
	for by: float in band_y:
		var t: float = (by - 0.65) / 5.0
		var r: float = lerpf(0.58, 0.32, clampf(t, 0.0, 1.0)) + 0.05
		var band: MeshInstance3D = MeshInstance3D.new()
		var bm: CylinderMesh = CylinderMesh.new()
		bm.radial_segments = 24
		bm.bottom_radius = r
		bm.top_radius = r
		bm.height = 0.24
		band.mesh = bm
		band.position = Vector3(-0.35, by, 0.0)
		band.material_override = turquoise_mat
		root.add_child(band)

	# Расширяющийся «фонарь» наверху
	var lantern: MeshInstance3D = MeshInstance3D.new()
	var lm: CylinderMesh = CylinderMesh.new()
	lm.radial_segments = 12
	lm.bottom_radius = 0.38
	lm.top_radius = 0.42
	lm.height = 0.72
	lantern.mesh = lm
	lantern.position = Vector3(-0.35, 5.95, 0.0)
	lantern.material_override = sand_mat
	root.add_child(lantern)

	# Купол сверху минарета
	var dome: MeshInstance3D = MeshInstance3D.new()
	var dm: SphereMesh = SphereMesh.new()
	dm.radius = 0.42
	dm.height = 0.76
	dome.mesh = dm
	dome.position = Vector3(-0.35, 6.40, 0.0)
	dome.material_override = turquoise_mat
	root.add_child(dome)

	# Небольшой мавзолей рядом с минаретом
	var maus: MeshInstance3D = MeshInstance3D.new()
	var mm: BoxMesh = BoxMesh.new()
	mm.size = Vector3(1.15, 1.25, 1.15)
	maus.mesh = mm
	maus.position = Vector3(0.88, 0.74, 0.15)
	maus.material_override = sand_mat
	root.add_child(maus)

	var mdome: MeshInstance3D = MeshInstance3D.new()
	var mdm: SphereMesh = SphereMesh.new()
	mdm.radius = 0.48
	mdm.height = 0.62
	mdome.mesh = mdm
	mdome.position = Vector3(0.88, 1.48, 0.15)
	mdome.material_override = ochre_mat
	root.add_child(mdome)

	var door: MeshInstance3D = MeshInstance3D.new()
	var door_m: BoxMesh = BoxMesh.new()
	door_m.size = Vector3(0.36, 0.62, 0.08)
	door.mesh = door_m
	door.position = Vector3(0.88, 0.46, 0.72)
	door.material_override = door_mat
	root.add_child(door)

	return root
func _make_lake_poly_mesh(pts: PackedVector2Array, thickness: float, scale_xz: float) -> ArrayMesh:
	var st: SurfaceTool = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)

	var tris: PackedInt32Array = Geometry2D.triangulate_polygon(pts)
	var i: int = 0
	while i < tris.size():
		var p0: Vector2 = pts[tris[i]] * scale_xz
		var p1: Vector2 = pts[tris[i + 1]] * scale_xz
		var p2: Vector2 = pts[tris[i + 2]] * scale_xz
		st.set_normal(Vector3.UP)
		st.add_vertex(Vector3(p0.x, thickness, p0.y))
		st.set_normal(Vector3.UP)
		st.add_vertex(Vector3(p1.x, thickness, p1.y))
		st.set_normal(Vector3.UP)
		st.add_vertex(Vector3(p2.x, thickness, p2.y))
		i += 3

	var count: int = pts.size()
	for j: int in range(count):
		var a: Vector2 = pts[j] * scale_xz
		var b: Vector2 = pts[(j + 1) % count] * scale_xz
		var edge: Vector2 = (b - a).normalized()
		var nrm: Vector3 = Vector3(-edge.y, 0.0, edge.x)
		st.set_normal(nrm)
		st.add_vertex(Vector3(a.x, thickness, a.y))
		st.set_normal(nrm)
		st.add_vertex(Vector3(b.x, thickness, b.y))
		st.set_normal(nrm)
		st.add_vertex(Vector3(b.x, 0.0, b.y))
		st.set_normal(nrm)
		st.add_vertex(Vector3(a.x, thickness, a.y))
		st.set_normal(nrm)
		st.add_vertex(Vector3(b.x, 0.0, b.y))
		st.set_normal(nrm)
		st.add_vertex(Vector3(a.x, 0.0, a.y))

	return st.commit()
