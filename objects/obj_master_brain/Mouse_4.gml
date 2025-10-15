/// @description Presses the Shuffle button

rerolls = 5

if array_length(current_pot) == 0 {
	for (var j = 0; j < max_prompts; j++) {
		var valid = true
		for (var o = 0; o < array_length(requirements[j]); o++) {
			if !all_requirements[requirements[j][o]][0] {
				valid = false
			}
		}
		if valid
			array_push(current_pot, j)
	}
	
	if array_length(current_pot) == 0 { //If the prompts are still empty after applying conditions, add all of them
		for (var i = 0; i < max_prompts; i++) {
			array_push(current_pot, i)	
		}
		for (var m = 0; m < array_length(all_requirements); m++) {
			all_requirements[m][0] = true
		}
	}
}

current_pot = array_shuffle(current_pot)
var chosen = array_pop(current_pot)
array_push(seen_pot, chosen)

obj_prompt_picture.image = all_conditions_images[chosen]

randomize()
obj_card_1.image = forced_card_one[chosen][irandom(array_length(forced_card_one[chosen]) - 1)]
obj_card_2.image = forced_card_two[chosen][irandom(array_length(forced_card_two[chosen]) - 1)]
obj_card_3.image = availible_to_all[irandom(array_length(availible_to_all) - 1)]

curr_title_text = all_conditions_title[chosen]
curr_description_text = all_conditions_text[chosen]

num_seen -= 1
current_i = chosen