// 1. GET INPUTS
var _key_left  = keyboard_check(ord("A"));
var _key_right = keyboard_check(ord("D"));
var _key_jump  = keyboard_check_pressed(vk_space);

// 2. CALCULATE HORIZONTAL MOVEMENT
var _move = _key_right - _key_left;
h_spd = _move * move_speed;

// 3. HORIZONTAL COLLISION
// Check the top and bottom corners in the direction we are moving
if (tilemap_get_at_pixel(tilemap, bbox_left + h_spd, bbox_top) || 
    tilemap_get_at_pixel(tilemap, bbox_right + h_spd, bbox_top) ||
    tilemap_get_at_pixel(tilemap, bbox_left + h_spd, bbox_bottom) ||
    tilemap_get_at_pixel(tilemap, bbox_right + h_spd, bbox_bottom)) 
{
    // Snap to the wall pixel-by-pixel
    while (!tilemap_get_at_pixel(tilemap, bbox_left + sign(h_spd), bbox_top) && 
           !tilemap_get_at_pixel(tilemap, bbox_right + sign(h_spd), bbox_top) &&
           !tilemap_get_at_pixel(tilemap, bbox_left + sign(h_spd), bbox_bottom) && 
           !tilemap_get_at_pixel(tilemap, bbox_right + sign(h_spd), bbox_bottom)) 
    {
        x += sign(h_spd);
    }
    h_spd = 0;
}
x += h_spd;

// 4. CALCULATE VERTICAL MOVEMENT (GRAVITY)
v_spd += grav;

// Ground Check (used for jumping and animation)
var _on_ground = tilemap_get_at_pixel(tilemap, bbox_left, bbox_bottom + 1) || 
                 tilemap_get_at_pixel(tilemap, bbox_right, bbox_bottom + 1);

if (_on_ground && _key_jump) {
    v_spd = jump_force;
}

// 5. VERTICAL COLLISION
// Check the left and right corners in the direction we are moving (up or down)
if (tilemap_get_at_pixel(tilemap, bbox_left, bbox_top + v_spd) || 
    tilemap_get_at_pixel(tilemap, bbox_right, bbox_top + v_spd) ||
    tilemap_get_at_pixel(tilemap, bbox_left, bbox_bottom + v_spd) ||
    tilemap_get_at_pixel(tilemap, bbox_right, bbox_bottom + v_spd)) 
{
    // Snap to floor/ceiling pixel-by-pixel
    while (!tilemap_get_at_pixel(tilemap, bbox_left, bbox_top + sign(v_spd)) && 
           !tilemap_get_at_pixel(tilemap, bbox_right, bbox_top + sign(v_spd)) &&
           !tilemap_get_at_pixel(tilemap, bbox_left, bbox_bottom + sign(v_spd)) && 
           !tilemap_get_at_pixel(tilemap, bbox_right, bbox_bottom + sign(v_spd))) 
    {
        y += sign(v_spd);
    }
    v_spd = 0;
}
y += v_spd;

// 6. ANIMATION AND DIRECTION FLIP
// Flip the sprite based on movement and keep it there when idle
if (h_spd != 0) {
    image_xscale = sign(h_spd);
}

// State-based sprite switching
if (!_on_ground) {
    sprite_index = jump;
} else {
    if (h_spd != 0) {
        sprite_index = walk;
    } else {
        sprite_index = idle_front;
    }
}