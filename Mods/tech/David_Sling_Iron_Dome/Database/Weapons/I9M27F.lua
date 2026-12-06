-- 9M27F 220mm Uragan Rocket (Interceptable by Iron Dome) - DCS 2.9+ Updated

local I9M27F = {
	category       = CAT_MISSILES,
	name           = "I9M27F",
	user_name      = _("9M27F (220mm HE)"),
	mass           = 280,
	model          = "9M27F",
	wsTypeOfWeapon = {wsType_Weapon, wsType_Missile, wsType_AS_Missile, WSTYPE_PLACEHOLDER},
	Escort         = 0,
	Head_Type      = 5,
	sigma          = {500, 500, 500},
	M              = 280.0,
	H_max          = 60000.0,
	H_min          = -1.0,
	Diam           = 220.0,
	Cx_pil         = 0.1,
	D_max          = 35800.0,
	D_min          = 11500.0,
	Head_Form      = 1,
	Life_Time      = 2200.0,
	Nr_max         = 1.1,
	v_min          = 0.0,
	v_mid          = 1000.0,
	Mach_max       = 3.0,
	t_b            = 0.0,
	t_acc          = 2.0,
	t_marsh        = 3.0,
	Range_max      = 35800.0,
	H_min_t        = 0.0,
	Fi_start       = 3.14152,
	Fi_rak         = 3.14152,
	Fi_excort      = 3.14152,
	Fi_search      = 99.9,
	OmViz_max      = 99.9,
	exhaust        = {0.9, 0.9, 0.9, 0.5},
	X_back         = -2.60,
	Y_back         = 0.0,
	Z_back         = 0.0,
	X_back_acc     = -2.60,
	Y_back_acc     = 0.0,
	Z_back_acc     = 0.0,
	Reflection     = 0.07,
	KillDistance   = 0.0,
	add_attributes = {"Cruise missiles"},

	warhead        = simple_warhead(99.0, 220),
	warhead_air    = simple_warhead(99.0, 220),

	shape_table_data = {
		{
			name     = "9M27F",
			file     = "9M27F",
			life     = 1,
			fire     = {0, 1},
			username = _("9M27F"),
			index    = WSTYPE_PLACEHOLDER,
		},
	},
}

declare_weapon(I9M27F)

GT_t.WS_t.I9K57_URAGAN = {}
GT_t.WS_t.I9K57_URAGAN.angles = {
	{math.rad(20), math.rad(-20), math.rad(-6), math.rad(55)},
}
GT_t.WS_t.I9K57_URAGAN.drawArgument1 = 0
GT_t.WS_t.I9K57_URAGAN.drawArgument2 = 1
GT_t.WS_t.I9K57_URAGAN.omegaY = math.rad(3)
GT_t.WS_t.I9K57_URAGAN.omegaZ = math.rad(3)
GT_t.WS_t.I9K57_URAGAN.pidY = {p = 6, i = 0.0, d = 3, inn = 5}
GT_t.WS_t.I9K57_URAGAN.pidZ = {p = 6, i = 0.0, d = 6, inn = 5}
GT_t.WS_t.I9K57_URAGAN.mount_before_move = true
GT_t.WS_t.I9K57_URAGAN.isoviewOffset = {0.0, 4.0, 0.0}
GT_t.WS_t.I9K57_URAGAN.LN = {}
GT_t.WS_t.I9K57_URAGAN.LN[1] = {}
GT_t.WS_t.I9K57_URAGAN.LN[1].type = 8
GT_t.WS_t.I9K57_URAGAN.LN[1].maxShootingSpeed = 0
GT_t.WS_t.I9K57_URAGAN.LN[1].distanceMin = 11500
GT_t.WS_t.I9K57_URAGAN.LN[1].distanceMax = 35800
GT_t.WS_t.I9K57_URAGAN.LN[1].reactionTimeLOFAC = 3
GT_t.WS_t.I9K57_URAGAN.LN[1].reactionTime = 1
GT_t.WS_t.I9K57_URAGAN.LN[1].launch_delay = 0.587
GT_t.WS_t.I9K57_URAGAN.LN[1].barrels_reload_type = 2
GT_t.WS_t.I9K57_URAGAN.LN[1].max_number_of_missiles_channels = 16
GT_t.WS_t.I9K57_URAGAN.LN[1].sensor = {}
set_recursive_metatable(GT_t.WS_t.I9K57_URAGAN.LN[1].sensor, GT_t.WSN_t[0])
GT_t.WS_t.I9K57_URAGAN.LN[1].external_tracking_awacs = false
GT_t.WS_t.I9K57_URAGAN.LN[1].show_external_missile = true
GT_t.WS_t.I9K57_URAGAN.LN[1].PL = {}
GT_t.WS_t.I9K57_URAGAN.LN[1].PL[1] = {}
GT_t.WS_t.I9K57_URAGAN.LN[1].PL[1].ammo_capacity = 16
GT_t.WS_t.I9K57_URAGAN.LN[1].PL[1].type_ammunition = I9M27F.wsTypeOfWeapon
GT_t.WS_t.I9K57_URAGAN.LN[1].PL[1].reload_time = 14 * 60
GT_t.WS_t.I9K57_URAGAN.LN[1].PL[1].shot_delay = 0.1
GT_t.WS_t.I9K57_URAGAN.LN[1].BR = { {pos = {0, 0, 0}} }
