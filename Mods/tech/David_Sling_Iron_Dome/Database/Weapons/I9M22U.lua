-- 9M22U 122mm Grad Rocket (Interceptable by Iron Dome) - DCS 2.9+ Updated

local I9M22U = {
	category       = CAT_MISSILES,
	name           = "I9M22U",
	user_name      = _("9M22U (122mm HE)"),
	mass           = 67,
	model          = "9m22u",
	wsTypeOfWeapon = {wsType_Weapon, wsType_Missile, wsType_AS_Missile, WSTYPE_PLACEHOLDER},
	Escort         = 0,
	Head_Type      = 5,
	sigma          = {200, 20, 200},
	M              = 67.0,
	H_max          = 40000.0,
	H_min          = -1.0,
	Diam           = 122.0,
	Cx_pil         = 0.1,
	D_max          = 21000.0,
	D_min          = 4000.0,
	Head_Form      = 1,
	Life_Time      = 1200.0,
	Nr_max         = 1.1,
	v_min          = 0.0,
	v_mid          = 700.0,
	Mach_max       = 2.5,
	t_b            = 0.0,
	t_acc          = 1.0,
	t_marsh        = 0.0,
	Range_max      = 20100.0,
	H_min_t        = 0.0,
	Fi_start       = 3.14152,
	Fi_rak         = 3.14152,
	Fi_excort      = 3.14152,
	Fi_search      = 99.9,
	OmViz_max      = 99.9,
	exhaust        = {0.9, 0.9, 0.9, 0.5},
	X_back         = -1.598,
	Y_back         = 0.0,
	Z_back         = 0.0,
	X_back_acc     = -1.598,
	Y_back_acc     = 0.0,
	Z_back_acc     = 0.0,
	Reflection     = 0.07,
	KillDistance   = 0.0,
	tail_scale     = 0.52,
	add_attributes = {"Cruise missiles"},

	warhead        = simple_warhead(18.4, 122),
	warhead_air    = simple_warhead(18.4, 122),

	shape_table_data = {
		{
			name     = "9m22u",
			file     = "9m22u",
			life     = 1,
			fire     = {0, 1},
			username = _("9m22u"),
			index    = WSTYPE_PLACEHOLDER,
		},
	},
}

declare_weapon(I9M22U)

GT_t.WS_t.I9K51_GRAD = {}
GT_t.WS_t.I9K51_GRAD.angles = {
	{math.rad(102), math.rad(-70), math.rad(0), math.rad(21)},
}
GT_t.WS_t.I9K51_GRAD.drawArgument1 = 0
GT_t.WS_t.I9K51_GRAD.drawArgument2 = 1
GT_t.WS_t.I9K51_GRAD.omegaY = math.rad(7)
GT_t.WS_t.I9K51_GRAD.omegaZ = math.rad(5)
GT_t.WS_t.I9K51_GRAD.pidY = {p = 10, i = 0.0, d = 7, inn = 1}
GT_t.WS_t.I9K51_GRAD.pidZ = {p = 10, i = 0.0, d = 7, inn = 1}
GT_t.WS_t.I9K51_GRAD.mount_before_move = true
GT_t.WS_t.I9K51_GRAD.isoviewOffset = {0.0, 4.2, 0.0}
GT_t.WS_t.I9K51_GRAD.LN = {}
GT_t.WS_t.I9K51_GRAD.LN[1] = {}
GT_t.WS_t.I9K51_GRAD.LN[1].type = 8
GT_t.WS_t.I9K51_GRAD.LN[1].distanceMin = 5000
GT_t.WS_t.I9K51_GRAD.LN[1].distanceMax = 19000
GT_t.WS_t.I9K51_GRAD.LN[1].reactionTime = 0.005
GT_t.WS_t.I9K51_GRAD.LN[1].launch_delay = 0.0005
GT_t.WS_t.I9K51_GRAD.LN[1].reactionTimeLOFAC = 1
GT_t.WS_t.I9K51_GRAD.LN[1].maxShootingSpeed = 0
GT_t.WS_t.I9K51_GRAD.LN[1].out_velocity = 450
GT_t.WS_t.I9K51_GRAD.LN[1].barrels_reload_type = 2
GT_t.WS_t.I9K51_GRAD.LN[1].max_number_of_missiles_channels = 40
GT_t.WS_t.I9K51_GRAD.LN[1].sensor = {}
set_recursive_metatable(GT_t.WS_t.I9K51_GRAD.LN[1].sensor, GT_t.WSN_t[0])
GT_t.WS_t.I9K51_GRAD.LN[1].external_tracking_awacs = false
GT_t.WS_t.I9K51_GRAD.LN[1].show_external_missile = true
GT_t.WS_t.I9K51_GRAD.LN[1].PL = {}
GT_t.WS_t.I9K51_GRAD.LN[1].PL[1] = {}
GT_t.WS_t.I9K51_GRAD.LN[1].PL[1].ammo_capacity = 40
GT_t.WS_t.I9K51_GRAD.LN[1].PL[1].type_ammunition = I9M22U.wsTypeOfWeapon
GT_t.WS_t.I9K51_GRAD.LN[1].PL[1].reload_time = 420
GT_t.WS_t.I9K51_GRAD.LN[1].PL[1].shot_delay = 0.000000001
GT_t.WS_t.I9K51_GRAD.LN[1].BR = { {pos = {0, 0, 0}} }
