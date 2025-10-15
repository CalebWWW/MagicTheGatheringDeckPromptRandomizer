/// @description Controls Size

if sprite_index != image && image != noone {
	array_push(previously_seen, image)
	sprite_index = image
	image_xscale = 1
	image_yscale = 1
}

if image != noone {
	
	var width = sprite_get_width(sprite_index);
	image_xscale = 250 / width;
	var height = sprite_get_height(sprite_index);
	image_yscale = 350 / height;

	
	image = noone
}