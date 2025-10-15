/// @description Controls Size

if image != noone {
	image_xscale = 1
	image_yscale = 1
	sprite_index = image
	
	// Calculate the scaling factor to fit within 500x500
	var scale_factor = min(450 / sprite_width, 450 / sprite_height);
	
	// Set the image scale based on the calculated factor
	image_xscale = scale_factor;
	image_yscale = scale_factor;
	
	image = noone
}

if sprite_width > 450 {
	image_xscale -= (image_xscale div 10)
	image_xscale -= (image_yscale div 10)
	visible = false
} else 
	visible = true