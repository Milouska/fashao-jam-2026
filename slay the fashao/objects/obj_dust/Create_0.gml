image_alpha = random_range(0.2, 0.5);
vspeed = -random_range(-0.5, 4);
hspeed = random_range(-2, 2);
if (random(8) < 1) vspeed -= random_range(1,3);
if (random(5) < 1) hspeed -= random_range(1,1);
gravity = 0.2;

_floor = 300 + random_range(10, 80);

image_angle = random(360);

image_xscale = random_range(0.5, 1);
image_yscale = image_xscale;