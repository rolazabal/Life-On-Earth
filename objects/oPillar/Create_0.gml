Heights = {
	Short: 0,
	Medium: 1,
	Tall: 2,
}
height = Heights[$ struct_get_names(Heights)[round(random_range(0, 2))]];

depth = scr_get_depth("Instances");