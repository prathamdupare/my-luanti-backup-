local S = core.get_translator(core.get_current_modname())

if true then
  	local s = "farming:string"
	local l = "group:wool"
	if core.get_modpath("mcl_mobitems") then
		s = "mcl_mobitems:string"
		l = "mcl_mobitems:leather"
	end
	core.register_craft({
		output = "sum_parachute:parachute_bag",
		recipe = {
			{l, "", l},
			{l, s, l},
			{l, l, l},
		},
	})
end

if true then
	local c = "group:wool"
	if core.get_modpath("sum_airship") then
		c = "sum_airship:canvas_roll"
	end

	local s = "farming:string"
	if core.get_modpath("mcl_mobitems") then
		s = "mcl_mobitems:string"
	end

  core.register_craft({
	output = "sum_parachute:parachute_chute",
	recipe = {
		{c, c, c},
		{s, "", s}
	},
  })
end

core.register_craft({
	output = "sum_parachute:parachute",
	recipe = {
		{"sum_parachute:parachute_chute"},
		{"sum_parachute:parachute_bag"}
	},
})