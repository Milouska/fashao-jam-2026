// Logaritmic random range, meaning it lands in the upper 
// numbers way less often, depending on the provided strnegth

// Chances to land above 70 depending on the `strength` param
//      1	~20%
//      2	~13%
//      3 (default)	~8%
//      5	~2%

function random_range_log(_min, _max, _strength = 3) {
    var _t = -ln(1 - random(1) * (1 - exp(-_strength))) / _strength;
    return round(lerp(_min, _max, _t));
}

function irandom_range_log(_min, _max, _strength = 3) {
    return round(random_range_log(_min, _max, _strength))
}