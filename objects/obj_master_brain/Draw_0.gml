/// @description 

draw_self()


draw_set_halign(fa_left)
draw_set_valign(fa_middle)
draw_set_font(font_sans)

var curr_y = y - 90
var y_buff = 0
for (var i = 0; i < array_length(all_requirements); i++) {
	var spr_index = all_requirements[i][0] ? 1 : 0
	draw_set_colour(c_white);
	draw_sprite_ext(spr_checkbox, spr_index, x - 115, curr_y - y_buff, 2, 2, 0, c_white, 1)	
	draw_set_font(font_reroll_counter_smaller)
	draw_text(x - 90, curr_y - y_buff + 6, all_requirements[i][1])
	all_checkboxes[i] = [x - 114, curr_y - y_buff]
	y_buff += 40
}
draw_set_halign(fa_center)

if current_i < 0 {
	draw_text_ext_transformed(room_width div 2, room_height div 2, "Caleb's Amazing Idea", 1, 1000, 4, 4, angle)
	angle += angle_increase
	if angle_increase > 0 {
		angle_increase += .01
		if angle_increase > 2
			angle_increase = -.1
	} else if angle_increase < 0 {
		angle_increase -= .01
		if angle_increase < -2
			angle_increase = .1
	}
	
} else {
	draw_set_colour(c_yellow);
	draw_set_font(font_header)
	draw_text(room_width * .75 - 200, 75, curr_title_text)
	draw_set_colour(c_white);
	draw_set_font(font_description)
	draw_text_ext(room_width * .75 - 200, 200, curr_description_text, 27, 750)
	draw_set_font(font_reroll_counter)
	draw_text(x - 100, y + 20, "Rerolls:" + string(rerolls))
}

draw_set_font(font_reroll_counter_smaller)
draw_text(x - 65, y - 55, "Prompts Remaining: " + string(array_length(current_pot)))