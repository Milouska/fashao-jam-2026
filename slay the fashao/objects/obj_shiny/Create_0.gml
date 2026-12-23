target = noone;

side = choose(-1, 1);
spd = random_range(0.1,0.5);
ang = random(360);
len = random_range(24,32);
len_index = 1;

scale = random_range(0.4,1.2);
scale_wobble = pi / 2;
wobble_spd = random_range(0.01,0.05);
wobble_index = 1;

image_xscale = scale - abs(scale * sin(scale_wobble));

