extends RefCounted

const TEXTURE_PATH = "res://"

static var wrapping_paper_textures: Array[Dictionary] = [
	{
		"img_green": preload(TEXTURE_PATH + "texture_checkered_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "texture_checkered_red.png").get_image(),
	},
	{
		"img_green": preload(TEXTURE_PATH + "texture_diamonds_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "texture_diamonds_red.png").get_image(),
	},
	{
		"img_green": preload(TEXTURE_PATH + "texture_dots_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "texture_dots_red.png").get_image(),
	},
	{
		"img_green": preload(TEXTURE_PATH + "texture_flower_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "texture_flower_red.png").get_image(),
	},
	{
		"img_green": preload(TEXTURE_PATH + "texture_grid_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "texture_grid_red.png").get_image(),
	},
	{
		"img_green": preload(TEXTURE_PATH + "texture_plain_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "texture_plain_red.png").get_image(),
	},
	{
		"img_green": preload(TEXTURE_PATH + "texture_stripes_bordered_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "texture_stripes_bordered_red.png").get_image(),
	},
	{
		"img_green": preload(TEXTURE_PATH + "texture_stripes_medium_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "texture_stripes_medium_red.png").get_image(),
	},
	{
		"img_green": preload(TEXTURE_PATH + "texture_stripes_mixed_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "texture_stripes_mixed_red.png").get_image(),
	},
	{
		"img_green": preload(TEXTURE_PATH + "texture_stripes_small_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "texture_stripes_small_red.png").get_image(),
	},
	{
		"img_green": preload(TEXTURE_PATH + "texture_zigzag_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "texture_zigzag_red.png").get_image(),
	},
]

static var ribbon_top_textures: Array[Dictionary] =[
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_both_pompom_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_both_pompom_red.png").get_image(),
		"made_of_ribbon": false,
		"horizontal_width_mean": 10,
		"horizontal_width_deviation": 5,
		"vertical_width_mean": 12,
		"vertical_width_deviation": 7,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_both_string_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_both_string_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 1,
		"horizontal_width_deviation": 0,
		"vertical_width_mean": 1,
		"vertical_width_deviation": 0,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_both_tassles_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_both_tassles_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 5,
		"horizontal_width_deviation": 2,
		"vertical_width_mean": 7,
		"vertical_width_deviation": 2,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_top_big_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_top_big_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 5,
		"horizontal_width_deviation": 2,
		"vertical_width_mean": 7,
		"vertical_width_deviation": 2,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_top_flower_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_top_flower_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 5,
		"horizontal_width_deviation": 2,
		"vertical_width_mean": 5,
		"vertical_width_deviation": 2,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_top_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_top_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 2,
		"horizontal_width_deviation": 2,
		"vertical_width_mean": 3,
		"vertical_width_deviation": 2,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_top_star_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_top_star_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 5,
		"horizontal_width_deviation": 2,
		"vertical_width_mean": 5,
		"vertical_width_deviation": 2,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_top_string_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_top_string_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 1,
		"horizontal_width_deviation": 0,
		"vertical_width_mean": 1,
		"vertical_width_deviation": 0,
	},
]

static var ribbon_side_textures: Array[Dictionary] =[
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_both_pompom_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_both_pompom_red.png").get_image(),
		"made_of_ribbon": false,
		"horizontal_width_mean": 10,
		"horizontal_width_deviation": 5,
		"vertical_width_mean": 12,
		"vertical_width_deviation": 7,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_both_string_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_both_string_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 1,
		"horizontal_width_deviation": 0,
		"vertical_width_mean": 1,
		"vertical_width_deviation": 0,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_both_tassles_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_both_tassles_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 5,
		"horizontal_width_deviation": 2,
		"vertical_width_mean": 7,
		"vertical_width_deviation": 2,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_side_big_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_side_big_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 5,
		"horizontal_width_deviation": 2,
		"vertical_width_mean": 7,
		"vertical_width_deviation": 2,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_side_flower_green.png").get_image(),
	
		"img_red": preload(TEXTURE_PATH + "ribbon_side_flower_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 5,
		"horizontal_width_deviation": 2,
		"vertical_width_mean": 5,
		"vertical_width_deviation": 2,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_side_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_side_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 2,
		"horizontal_width_deviation": 2,
		"vertical_width_mean": 3,
		"vertical_width_deviation": 2,
	},
	{
		"img_green": preload(TEXTURE_PATH + "ribbon_side_star_green.png").get_image(),
		"img_red": preload(TEXTURE_PATH + "ribbon_side_star_red.png").get_image(),
		"made_of_ribbon": true,
		"horizontal_width_mean": 5,
		"horizontal_width_deviation": 2,
		"vertical_width_mean": 5,
		"vertical_width_deviation": 2,
	},
]

static func gift_sprite_generate_randomstyle(
	length: int,
	height: int,
	depth: int,
) -> Image:
	var wrapping_paper_index := randi_range(0, len(wrapping_paper_textures) - 1)
	var wrapping_paper_color := "RED" if randf() < 0.5 else "GREEN"
	var wrapping_paper_texture : Image = \
		wrapping_paper_textures[wrapping_paper_index]["img_red"] if wrapping_paper_color == "RED" else \
		wrapping_paper_textures[wrapping_paper_index]["img_green"]
	
	var ribbon_bowcolor := "RED" if randf() < 0.5 else "GREEN"
	var ribbon_color := "RED" if randf() < 0.5 else "GREEN"
	var ribbon_top_index := -1
	var ribbon_side_index := -1
	var ribbon_top_texture: Image = null
	var ribbon_side_texture: Image = null
	var ribbon_pos = randf()
	if ribbon_pos > 0.98: # no ribbon
		pass
	elif ribbon_pos > 0.49: # top ribbon
		ribbon_top_index = randi_range(0, len(ribbon_top_textures) - 1)
		ribbon_top_texture = \
			ribbon_top_textures[ribbon_top_index]["img_red"] if ribbon_bowcolor == "RED" else \
			ribbon_top_textures[ribbon_top_index]["img_green"]
		if ribbon_top_textures[ribbon_top_index]["made_of_ribbon"]:
			ribbon_color = ribbon_bowcolor
	else: # side ribbon
		ribbon_side_index = randi_range(0, len(ribbon_side_textures) - 1)
		ribbon_side_texture = \
			ribbon_side_textures[ribbon_side_index]["img_red"] if ribbon_bowcolor == "RED" else \
			ribbon_side_textures[ribbon_side_index]["img_green"]
		if ribbon_side_textures[ribbon_side_index]["made_of_ribbon"]:
			ribbon_color = ribbon_bowcolor
	
	var ribbon_vertical_width: int = 0
	var ribbon_horizontal_width: int = 0
	var ribbon_side_width: int = 0
	
	var wid_mean: int
	var wid_deviation: int
	if randf() > 0.4: # include vertical ribbon
		if ribbon_top_index != -1:
			wid_mean = ribbon_top_textures[ribbon_top_index]["vertical_width_mean"]
			wid_deviation = ribbon_top_textures[ribbon_top_index]["vertical_width_deviation"]
			ribbon_vertical_width = randi_range(wid_mean - wid_deviation, wid_mean + wid_deviation)
		elif ribbon_side_index != -1:
			wid_mean = ribbon_side_textures[ribbon_side_index]["vertical_width_mean"]
			wid_deviation = ribbon_side_textures[ribbon_side_index]["vertical_width_deviation"]
			ribbon_vertical_width = randi_range(wid_mean - wid_deviation, wid_mean + wid_deviation)
	
	if ribbon_top_index != -1 and \
		(
			randf() > 0.4 or \
			(ribbon_vertical_width == 0 and ribbon_top_textures[ribbon_top_index]["made_of_ribbon"])
		): # include top horizontal ribbon
		wid_mean = ribbon_top_textures[ribbon_top_index]["horizontal_width_mean"]
		wid_deviation = ribbon_top_textures[ribbon_top_index]["horizontal_width_deviation"]
		ribbon_horizontal_width = randi_range(wid_mean - wid_deviation, wid_mean + wid_deviation)

	if ribbon_side_index != -1 and \
		(
			randf() > 0.4 or \
			(ribbon_vertical_width == 0 and ribbon_side_textures[ribbon_side_index]["made_of_ribbon"])
		): # include side horizontal ribbon
		wid_mean = ribbon_side_textures[ribbon_side_index]["horizontal_width_mean"]
		wid_deviation = ribbon_side_textures[ribbon_side_index]["horizontal_width_deviation"]
		ribbon_side_width = randi_range(wid_mean - wid_deviation, wid_mean + wid_deviation)

	const INTERPOLATION_FACTOR = 0.2
	return gift_sprite_generate(
		length,
		height,
		depth,
		wrapping_paper_texture,
		randi_range(0, wrapping_paper_texture.get_width() - 1),
		randi_range(0, wrapping_paper_texture.get_height() - 1),
		bool(randi() & 1),
		Color(randf(), randf(), randf()),
		INTERPOLATION_FACTOR,
		0.6 + 0.2*randf(),
		Color(float(172)/255, float(39)/255, float(55)/255) if ribbon_color == "RED" else Color(float(90)/255, float(150)/255, float(83)/255),
		0.5 + randi_range(-2, 2) * 0.15,
		0.5 + randi_range(-2, 2) * 0.15,
		0.5 + randi_range(-2, 0) * 0.15,
		ribbon_vertical_width,
		ribbon_horizontal_width,
		ribbon_side_width,
		ribbon_top_texture,
		ribbon_side_texture,
		Color(randf(), randf(), randf()),
		INTERPOLATION_FACTOR,
	)

static func gift_sprite_generate(
	length: int,
	height: int,
	depth: int,
	wrapping_paper_texture: Image,
	wrapping_paper_xoffset: int,
	wrapping_paper_yoffset: int,
	wrapping_paper_rotate_global: bool,
	wrapping_paper_coloroffset: Color,
	wrapping_paper_coloroffset_interpolationfactor: float,
	shadow_multiplier: float,
	ribbon_color: Color,
	ribbon_x: float,
	ribbon_y: float,
	ribbon_z: float,
	ribbon_vertical_width: int,
	ribbon_horizontal_width: int,
	ribbon_side_width: int,
	ribbon_top_texture: Image,
	ribbon_side_texture: Image,
	ribbon_coloroffset: Color,
	ribbon_coloroffset_interpolationfactor: float,
) -> Image:
	assert(length >= 3, "Length too small, must be >= 3")
	assert(height >= 3, "Height too small, must be >= 3")
	assert(depth >= 1, "Depth too small, must be >= 1")
	assert(wrapping_paper_coloroffset_interpolationfactor >= 0.0 and wrapping_paper_coloroffset_interpolationfactor <= 1.0, \
		"Wrapping paper interpolation factor must be between 0 and 1")
	assert(shadow_multiplier >= 0.0 and shadow_multiplier <= 1.0, "Shadow multiplier must be between 0 and 1")
	assert(
		ribbon_x >= 0.0 and ribbon_x <= 1.0 and \
		ribbon_y >= 0.0 and ribbon_y <= 1.0 and \
		ribbon_z >= 0.0 and ribbon_z <= 1.0,
		"Ribbon coordinates must be floats between 0 and 1"
	)
	assert(
		ribbon_horizontal_width >= 0 and ribbon_vertical_width >= 0 and ribbon_side_width >= 0,
		"Ribbon widths must be non-negative"
	)
	assert(ribbon_coloroffset_interpolationfactor >= 0.0 and ribbon_coloroffset_interpolationfactor <= 1.0, \
		"Wrapping paper interpolation factor must be between 0 and 1")
	
	var image_box := Image.create(
		length + 2,
		height + depth + 2,
		false,
		Image.FORMAT_RGBA8
	)
	image_box.fill(Color.TRANSPARENT)
	
	var texture_width := wrapping_paper_texture.get_width()
	var texture_height := wrapping_paper_texture.get_height()

	for y in range(height + depth):
		for x in range(length):
			# add rounded corners
			if (x == 0 and y == 0) or (x == 0 and y == height + depth - 1) or \
				(x == length - 1 and y == 0) or (x == length - 1 and y == height + depth - 1):
				continue;

			var texture_x := x
			var texture_y := y
			
			# add bezel on left and right edge
			if (x == 0 or x == length - 1):
				texture_y -= 1
			
			if wrapping_paper_rotate_global:
				var tmp = texture_x
				texture_x = texture_y
				texture_y = tmp
				
			texture_x += wrapping_paper_xoffset
			texture_y += wrapping_paper_yoffset
			
			var pixel_colour := wrapping_paper_texture.get_pixel(texture_x % texture_width, texture_y % texture_height)			
			# add shading
			if y >= depth and !(y == depth and (x == 0 or x == length - 1)):
				pixel_colour.r *= shadow_multiplier
				pixel_colour.g *= shadow_multiplier
				pixel_colour.b *= shadow_multiplier

			# add user selected color offset
			pixel_colour = pixel_colour.lerp(wrapping_paper_coloroffset, wrapping_paper_coloroffset_interpolationfactor)
	
			image_box.set_pixel(x + 1, y + 1, pixel_colour)
	
	# add ribbon
	var ribbon_shadow := ribbon_color
	ribbon_shadow.r *= shadow_multiplier
	ribbon_shadow.g *= shadow_multiplier
	ribbon_shadow.b *= shadow_multiplier
	
	var rib_h_top := int(depth * ribbon_y) - ribbon_horizontal_width / 2 + 1
	var rib_h_w = ribbon_horizontal_width
	if rib_h_top < 2:
		rib_h_w -= (2 - rib_h_top)
		rib_h_top = 2
	if rib_h_top + rib_h_w > depth:
		rib_h_w = depth - rib_h_top
	
	var rib_v_left := int(length * ribbon_x) - ribbon_vertical_width / 2 + 1
	
	var rib_s_top := depth + int(height * ribbon_z) - ribbon_side_width / 2 + 1
	var rib_s_w = ribbon_side_width
	if rib_s_top < depth + 1:
		rib_s_w -= (depth + 1 - rib_s_top)
		rib_s_top = depth + 1
	if rib_s_top + rib_s_w > depth + height:
		rib_s_w = depth + height - rib_s_top
	
	image_box.fill_rect(
		Rect2i(0, rib_h_top + rib_h_w + 1, 1 if rib_h_w > 0 else 0, height - 1),
		ribbon_shadow
	)
	image_box.fill_rect(
		Rect2i(length + 1, rib_h_top + rib_h_w + 1, 1 if rib_h_w > 0 else 0, height - 1),
		ribbon_shadow
	)
	
	image_box.fill_rect(
		Rect2i(2, rib_s_top + 1, length - 2 if length - 2 > 0 else 0, rib_s_w if rib_s_w > 0 else 0),
		ribbon_shadow
	)
	image_box.fill_rect(
		Rect2i(1, rib_s_top, 1, rib_s_w if rib_s_w > 0 else 0),
		ribbon_shadow
	)
	image_box.fill_rect(
		Rect2i(length, rib_s_top, 1, rib_s_w if rib_s_w > 0 else 0),
		ribbon_shadow
	)
	image_box.fill_rect(
		Rect2i(0, rib_s_top - depth, 1, depth + rib_s_w - 1 if rib_s_w > 0 else 0),
		ribbon_shadow
	)
	image_box.fill_rect(
		Rect2i(length + 1, rib_s_top - depth, 1, depth + rib_s_w - 1 if rib_s_w > 0 else 0),
		ribbon_shadow
	)
	
	image_box.fill_rect(
		Rect2i(0, rib_h_top + 1, length + 2, rib_h_w if rib_h_w > 0 else 0),
		ribbon_color
	)
	image_box.fill_rect(
		Rect2i(1, rib_h_top, length, 1 if rib_h_w > 0 else 0),
		ribbon_color
	)
	image_box.fill_rect(
		Rect2i(1, rib_h_top + rib_h_w, length, 1 if rib_h_w > 0 else 0),
		ribbon_shadow
	)
	
	image_box.fill_rect(
		Rect2i(rib_v_left, 0, ribbon_vertical_width if length > ribbon_vertical_width + 2 else 0, depth + 1),
		ribbon_color
	)
	image_box.fill_rect(
		Rect2i(rib_v_left, depth + 1, ribbon_vertical_width if length > ribbon_vertical_width + 2 else 0, height + 1),
		ribbon_shadow
	)
	
	# add ribbon bow if necessary
	if ribbon_top_texture != null:
		var image_ribbon_top := Image.create(
			ribbon_top_texture.get_width(),
			ribbon_top_texture.get_height(),
			false,
			Image.FORMAT_RGBA8
		)
		image_ribbon_top.fill(Color.TRANSPARENT)
		
		# add user selected color offset
		for y in range(ribbon_top_texture.get_height()):
			for x in range(ribbon_top_texture.get_width()):
				var old_color = ribbon_top_texture.get_pixel(x, y)
				var new_color = old_color.lerp(ribbon_coloroffset, ribbon_coloroffset_interpolationfactor)
				new_color.a = old_color.a
				image_ribbon_top.set_pixel(x, y, new_color)
		
		image_box = gift_sprite_generate_overlay_images(
			image_box.duplicate(),
			image_ribbon_top,
			int(length * ribbon_x) - image_ribbon_top.get_width() / 2 + 1,
			int(depth * ribbon_y) - image_ribbon_top.get_height() / 2 + 1,
		)
	
	if ribbon_side_texture != null:
		var image_ribbon_side := Image.create(
			ribbon_side_texture.get_width(),
			ribbon_side_texture.get_height(),
			false,
			Image.FORMAT_RGBA8
		)
		image_ribbon_side.fill(Color.TRANSPARENT)
		
		# add user selected color offset and shadows
		for y in range(ribbon_side_texture.get_height()):
			for x in range(ribbon_side_texture.get_width()):
				var old_color = ribbon_side_texture.get_pixel(x, y)
				old_color.r *= shadow_multiplier
				old_color.g *= shadow_multiplier
				old_color.b *= shadow_multiplier
				var new_color = old_color.lerp(ribbon_coloroffset, ribbon_coloroffset_interpolationfactor)
				new_color.a = old_color.a
				image_ribbon_side.set_pixel(x, y, new_color)
		
		image_box = gift_sprite_generate_overlay_images(
			image_box.duplicate(),
			image_ribbon_side,
			int(length * ribbon_x) - image_ribbon_side.get_width() / 2 + 1,
			depth + int(height * ribbon_z) - image_ribbon_side.get_height() / 2 + 1,
		)
		
	return image_box

static func gift_sprite_generate_overlay_images(image1: Image, image2: Image, x: int, y: int) -> Image:
	var image1_x = max(0, -x)
	var image1_y = max(0, -y)
	var image2_x = max(0, x)
	var image2_y = max(0, y)

	var result = Image.create(
		max(image1_x + image1.get_width(), image2_x + image2.get_width()),
		max(image1_y + image1.get_height(), image2_y + image2.get_height()),
		false,
		Image.FORMAT_RGBA8
	)
	result.fill(Color.TRANSPARENT)

	result.blit_rect(
		image1,
		Rect2i(Vector2i.ZERO, image1.get_size()), Vector2i(image1_x, image1_y)
	)
	result.blend_rect(
		image2,
		Rect2i(Vector2i.ZERO, image2.get_size()), Vector2i(image2_x, image2_y)
	)

	return result
