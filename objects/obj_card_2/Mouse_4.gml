/// @description Rerolls card

with (obj_master_brain) {rerolls -= 1}

var deadlock = 0
var prev_im = sprite_index
image = sprite_index
while (image == prev_im) {
	image = obj_master_brain.forced_card_two[obj_master_brain.current_i][irandom(array_length(obj_master_brain.forced_card_two[obj_master_brain.current_i]) - 1)]
	deadlock += 1
	if deadlock > 50
		return
	if array_contains(previously_seen, image) {
		image = prev_im
	}
}