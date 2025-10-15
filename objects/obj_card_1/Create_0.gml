/// @description Init

image = noone

if object_index == obj_card_1
	x = (room_width div 2) - 300
else if object_index == obj_card_2
	x = (room_width div 2)
else if object_index == obj_card_3
	x = (room_width div 2) + 300

previously_seen = []