-- 9M55F 300mm Smerch Rocket (Interceptable by Iron Dome) - DCS 2.9+ Updated

local I9M55F = {
	category       = CAT_MISSILES,
	name           = "I9M55F",
	user_name      = _("9M55F (300mm CM-AP)"),
	mass           = 810,
	model          = "9m55",
	wsTypeOfWeapon = {wsType_Weapon, wsType_Missile, wsType_AS_Missile, WSTYPE_PLACEHOLDER},
	Escort         = 0,
	Head_Type      = 5,
	sigma          = {500, 500, 500},
	M              = 810.0,
	H_max          = 60000.0,
	H_min          = -1.0,
	Diam           = 300.0,
	Cx_pil         = 2.2,
	D_max          = 70000.0,
	D_min          = 20000.0,
	Head_Form      = 1,
	Life_Time      = 22200.0,
	Nr_max         = 1.0,
	v_min          = 0.0,
	v_mid          = 2450.0,
	Mach_max       = 5.0,
	t_b            = 0.0,
	t_acc          = 3.0,
	t_marsh        = 0.0,
	Range_max      = 70000.0,
	H_min_t        = 0.0,
	Fi_start       = 3.14152,
	Fi_rak         = 3.14152,
	Fi_excort      = 3.14152,
	Fi_search      = 99.9,
	OmViz_max      = 99.9,
	exhaust        = {0.9, 0.9, 0.9, 0.5},
	X_back         = -4.0,
	Y_back         = 0.0,
	Z_back         = 0.0,
	X_back_acc     = -4.0,
	Y_back_acc     = 0.0,
	Z_back_acc     = 0.0,
	Reflection     = 0.07,
	KillDistance   = 0.0,
	tail_scale     = 3.0,
	add_attributes = {"Cruise missiles"},

	warhead        = simple_warhead(246.0, 300),
	warhead_air    = simple_warhead(246.0, 300),

	shape_table_data = {
		{
			name     = "9m55",
			file     = "9m55",
			life     = 1,
			fire     = {0, 1},
			username = _("9m55"),
			index    = WSTYPE_PLACEHOLDER,
		},
	},
}

declare_weapon(I9M55F)

GT_t.WS_t.I9K58_SMERCH = {}
GT_t.WS_t.I9K58_SMERCH.angles = {
	{math.rad(60), math.rad(-60), math.rad(0), math.rad(45)},
}
GT_t.WS_t.I9K58_SMERCH.drawArgument1 = 0
GT_t.WS_t.I9K58_SMERCH.drawArgument2 = 1
GT_t.WS_t.I9K58_SMERCH.omegaY = math.rad(5)
GT_t.WS_t.I9K58_SMERCH.omegaZ = math.rad(4)
GT_t.WS_t.I9K58_SMERCH.pidY = {p = 30, i = 0.0, d = 9, inn = 5}
GT_t.WS_t.I9K58_SMERCH.pidZ = {p = 30, i = 0.0, d = 9, inn = 5}
GT_t.WS_t.I9K58_SMERCH.mount_before_move = true
GT_t.WS_t.I9K58_SMERCH.isoviewOffset = {0.0, 4.0, 0.0}
GT_t.WS_t.I9K58_SMERCH.LN = {}
GT_t.WS_t.I9K58_SMERCH.LN[1] = {}
GT_t.WS_t.I9K58_SMERCH.LN[1].type = 8
GT_t.WS_t.I9K58_SMERCH.LN[1].maxShootingSpeed = 0
GT_t.WS_t.I9K58_SMERCH.LN[1].out_velocity = 830
GT_t.WS_t.I9K58_SMERCH.LN[1].distanceMin = 20000
GT_t.WS_t.I9K58_SMERCH.LN[1].distanceMax = 70000
GT_t.WS_t.I9K58_SMERCH.LN[1].reactionTimeLOFAC = 3
GT_t.WS_t.I9K58_SMERCH.LN[1].reactionTime = 5
GT_t.WS_t.I9K58_SMERCH.LN[1].launch_delay = 3.0
GT_t.WS_t.I9K58_SMERCH.LN[1].barrels_reload_type = 2
GT_t.WS_t.I9K58_SMERCH.LN[1].max_number_of_missiles_channels = 12
GT_t.WS_t.I9K58_SMERCH.LN[1].sensor = {}
set_recursive_metatable(GT_t.WS_t.I9K58_SMERCH.LN[1].sensor, GT_t.WSN_t[0])
GT_t.WS_t.I9K58_SMERCH.LN[1].external_tracking_awacs = false
GT_t.WS_t.I9K58_SMERCH.LN[1].show_external_missile = true
GT_t.WS_t.I9K58_SMERCH.LN[1].PL = {}
GT_t.WS_t.I9K58_SMERCH.LN[1].PL[1] = {}
GT_t.WS_t.I9K58_SMERCH.LN[1].PL[1].ammo_capacity = 12
GT_t.WS_t.I9K58_SMERCH.LN[1].PL[1].type_ammunition = I9M55F.wsTypeOfWeapon
GT_t.WS_t.I9K58_SMERCH.LN[1].PL[1].reload_time = 2160
GT_t.WS_t.I9K58_SMERCH.LN[1].PL[1].shot_delay = 0.1
GT_t.WS_t.I9K58_SMERCH.LN[1].BR = { {pos = {0, 0, 0}} }
