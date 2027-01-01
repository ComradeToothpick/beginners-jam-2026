
extends Control

@onready var button: Button = $generate
@onready var sprite: Sprite2D = $sprite
@onready var pattern_selector: HSlider = $paper_pattern
@onready var ribbon_top_selector: HSlider = $ribbon_top
@onready var ribbon_side_selector: HSlider = $ribbon_side
@onready var width_slider: HSlider = $width
@onready var height_slider: HSlider = $height
@onready var depth_slider: HSlider = $depth
@onready var paper_color_slider: HSlider = $paper_color
@onready var ribbon_color_slider: HSlider = $ribbon_color
@onready var wrapping_paper_colorpicker: ColorPickerButton = $color_offset_paper
@onready var ribbon_colorpicker: ColorPickerButton = $color_offset_ribbon
@onready var bow_colorpicker: ColorPickerButton = $color_offset_bow
@onready var rib_x_slider: HSlider = $ribbon_x
@onready var rib_y_slider: HSlider = $ribbon_y
@onready var rib_z_slider: HSlider = $ribbon_z
@onready var rib_v_w_slider: HSlider = $ribbon_v_wid
@onready var rib_h_w_slider: HSlider = $ribbon_h_wid
@onready var rib_s_w_slider: HSlider = $ribbon_s_wid

const gift_sprite_generation = preload("res://gift_sprite_generation.gd")

func _ready() -> void:
	button.pressed.connect(button_press)
	pattern_selector.value_changed.connect(demo_generate)
	ribbon_top_selector.value_changed.connect(demo_generate)
	ribbon_side_selector.value_changed.connect(demo_generate)
	width_slider.value_changed.connect(demo_generate)
	height_slider.value_changed.connect(demo_generate)
	depth_slider.value_changed.connect(demo_generate)
	paper_color_slider.value_changed.connect(demo_generate)
	ribbon_color_slider.value_changed.connect(demo_generate)
	rib_x_slider.value_changed.connect(demo_generate)
	rib_y_slider.value_changed.connect(demo_generate)
	rib_z_slider.value_changed.connect(demo_generate)
	rib_v_w_slider.value_changed.connect(demo_generate)
	rib_h_w_slider.value_changed.connect(demo_generate)
	rib_s_w_slider.value_changed.connect(demo_generate)
	wrapping_paper_colorpicker.color_changed.connect(demo_generate)
	ribbon_colorpicker.color_changed.connect(demo_generate)
	bow_colorpicker.color_changed.connect(demo_generate)
	
	var viewport_size = get_viewport_rect().size
	sprite.position = viewport_size / 2
	
	pattern_selector.max_value = len(gift_sprite_generation.wrapping_paper_textures) - 1
	ribbon_top_selector.max_value = len(gift_sprite_generation.ribbon_top_textures)
	ribbon_side_selector.max_value = len(gift_sprite_generation.ribbon_side_textures)

func button_press() -> void:
	sprite.texture = ImageTexture.create_from_image(
		gift_sprite_generation.gift_sprite_generate_randomstyle(
			int(width_slider.value),
			int(height_slider.value),
			int(depth_slider.value),
		)
	)
	sprite.scale = Vector2(3,3)

func demo_generate(arg) -> void:
	var pattern_index := int(pattern_selector.value)
	var ribbon_top_index := int(ribbon_top_selector.value)
	var ribbon_side_index := int(ribbon_side_selector.value)
	var paper_color = "img_red" if paper_color_slider.value == 0 else "img_green"
	var ribbon_color = "img_red" if ribbon_color_slider.value == 0 else "img_green"

	var image: Image = gift_sprite_generation.gift_sprite_generate(
		int(width_slider.value),
		int(height_slider.value),
		int(depth_slider.value),
		gift_sprite_generation.wrapping_paper_textures[pattern_index][paper_color],
		randi_range(0, gift_sprite_generation.wrapping_paper_textures[pattern_index][paper_color].get_width() - 1),
		randi_range(0, gift_sprite_generation.wrapping_paper_textures[pattern_index][paper_color].get_height() - 1),
		bool(randi() & 1),
		wrapping_paper_colorpicker.color,
		0.2,
		0.6 + 0.2*randf(),
		ribbon_colorpicker.color,
		rib_x_slider.value,
		rib_y_slider.value,
		rib_z_slider.value,
		int(rib_v_w_slider.value),
		int(rib_h_w_slider.value),
		int(rib_s_w_slider.value),
		gift_sprite_generation.ribbon_top_textures[ribbon_top_index - 1][ribbon_color] if ribbon_top_index != 0 else null,
		gift_sprite_generation.ribbon_side_textures[ribbon_side_index - 1][ribbon_color] if ribbon_side_index != 0 else null,
		bow_colorpicker.color,
		0.2,
	)

	sprite.texture = ImageTexture.create_from_image(image)
	sprite.scale = Vector2(3,3)
