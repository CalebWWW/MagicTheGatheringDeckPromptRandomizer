/// @description If the checkboxes are clicked

if mouse_check_button(mb_left) && can_checkboxes_be_clicked {
	var triggered = -1
	for (var i = 0; i < array_length(all_checkboxes); i++) {
		if mouse_x > all_checkboxes[i][0] - 14 && mouse_x < all_checkboxes[i][0] + 14
		&& mouse_y > all_checkboxes[i][1] - 14 && mouse_y < all_checkboxes[i][1] + 14 {
			triggered = i	
		}
	}
	if triggered > -1 {
		can_checkboxes_be_clicked = false
		all_requirements[triggered][0] = !all_requirements[triggered][0]
		#region Does the checkbox check
		
		current_pot = []
		var curr_int = all_requirements[triggered][1]
		for (var j = 0; j < max_prompts; j++) {
			var valid = true
			if !array_contains(seen_pot, j) {
				for (var o = 0; o < array_length(requirements[j]); o++) {
					if !all_requirements[requirements[j][o]][0] {
						valid = false
					}
				}
				if valid
					array_push(current_pot, j)
			}
		}
		
		#endregion
	}
}

if !can_checkboxes_be_clicked && alarm[0] == -1 {
	alarm[0] = 10	
}