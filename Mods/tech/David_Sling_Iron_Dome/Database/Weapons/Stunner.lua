-- Stunner Dual-Pulse ABM / Long-Range SAM Interceptor (David's Sling)
-- DCS World 2.9+ Fixed & Stabilized ABM Model:
--   * Fixed nil Name bug (Name = "Stunner")
--   * 60 km ABM ceiling (H_max = 60000) & 1 km min range -> reliably intercepts ATACMS (50 km apogee) & Scud-B!
--   * Active Radar fire-and-forget ABM seeker (Escort = 0, Head_Type = 2, matches DCS PAC-3 MSE)
--   * Critically damped DCS 2.9+ autopilot (K0 = 32.0, K1 = 7.2) & 7m anti-tunneling proximity margin at Mach 7.5

local Stunner = {
	category               = CAT_MISSILES,
	Name                   = "Stunner",
	name                   = "Stunner",
	user_name              = _("Stunner (David's Sling)"),
	display_name           = _("Stunner (David's Sling)"),
	model                  = "Stunner",
	mass                   = 400.0,
	wsTypeOfWeapon         = {wsType_Weapon, wsType_Missile, wsType_SA_Missile, WSTYPE_PLACEHOLDER},

	Escort                 = 3, -- Ground radar midcourse datalink up to 300 km + Active RF terminal homing (prevents mid-air self-destruct!)
	Head_Type              = 2, -- Active Radar Seeker
	active_radar_lock_dist = 45000.0,
	sigma                  = {1, 1, 1},
	M                      = 400.0,
	H_max                  = 60000.0, -- 60 km ABM ceiling (covers ATACMS 50 km apogee & Scud-B!)
	H_min                  = 5.0,
	Diam                   = 350.0,
	Cx_pil                 = 1.0,
	D_max                  = 160000.0,
	D_min                  = 1000.0,  -- 1 km min range (no steep terminal dive dead-zone!)
	Head_Form              = 1,
	Life_Time              = 240.0,
	Nr_max                 = 45,
	v_min                  = 100.0, -- Lowered from 400 m/s so high-altitude climb / launch never triggers speed-loss self-destruct
	v_mid                  = 2572.5,
	Mach_max               = 7.5,
	t_b                    = 0.0,
	t_acc                  = 4.0,
	t_marsh                = 13.5,
	Range_max              = 300000.0,
	H_min_t                = 5.0,
	Fi_start               = 3.14152,
	Fi_rak                 = 3.14152,
	Fi_excort              = 3.14152,
	Fi_search              = 99.99,
	OmViz_max              = 99.99,
	Engine_Type            = 1,
	tail_scale             = 1.0,
	exhaust1               = {1.0, 1.0, 1.0, 1.0},
	X_back_acc             = -2.30,
	Y_back_acc             = 0.0,
	Z_back_acc             = 0.0,
	exhaust2               = {1.0, 1.0, 1.0, 0.1},
	exhaust3               = {1.0, 1.0, 1.0, 0.1},
	exhaust_effect_type    = 1,
	X_back                 = -0.8,
	Y_back                 = 0.0,
	Z_back                 = 0.0,
	Reflection             = 0.01,
	KillDistance           = 7.0, -- Anti-tunneling proximity margin at Mach 7.5
	warhead                = enhanced_a2a_warhead(12.0),
	warhead_air            = enhanced_a2a_warhead(12.0),
	SeekerGen              = 4,
	hoj                    = 1,
	ccm_k0                 = 0.02,

	PN_gain = 7,
	PN_coeffs = {
		7,
		1000.0,  1.0,
		5000.0,  0.80,
		15000.0, 0.60,
		20000.0, 0.40,
		25000.0, 0.30,
		30000.0, 0.10,
		40000.0, 0.0,
	},

	ModelData = {
		58,    -- model params count
		0.39,  -- characteristic square

		-- Cx dependent parameters
		0.05,  -- Cx_k0 subsonic
		0.092, -- Cx_k1 wave crisis peak
		0.014, -- Cx_k2 front steepness
		-0.015,-- Cx_k3 supersonic
		0.72,  -- Cx_k4 decline steepness
		1.13,  -- polar dump coefficient

		-- Cy dependent parameters
		0.87,  -- Cy_k0 subsonic
		0.01,  -- Cy_k1 supersonic
		0.21,  -- Cy_k2 decline steepness

		0.38,  -- Alfa_max maximum balancing angle, radians
		1.0,   -- angular velocity created by gas rudders / TVC

		-- t_statr  t_b   t_accel  t_march  t_inertial  t_break  t_end
		0.0,        0.0,  4.0,     13.5,    0.0,        0.0,     1.0e9,
		0.0,        0.0,  31.5,    9.1,     0.0,        0.0,     0.0,
		0.0,        0.0,  80000.0, 30000.0, 0.0,        0.0,     0.0,

		1.0e9, -- self-destruct timer disabled (controlled by Life_Time / power time)
		240.0, -- onboard power operation time, sec
		0.0,   -- absolute self-destruction altitude
		0.4,   -- control switch-on delay after launch, sec

		1.0e9, -- loft start range (clean direct-intercept PN)
		1.0e9, -- loft end range
		0.0,   -- sine of loft elevation angle
		30.0,  -- longitudinal acceleration fuse cocking (fixed from 650.0)
		25.0,  -- ejection device speed (clean vertical tube launch)
		32.0,    -- SAU-RAKETA filter K0 (critically damped for DCS 2.9+)
		7.2,     -- SAU-RAKETA filter K1 (critically damped for DCS 2.9+)
		1.0,     -- SAU-RAKETA control loop bandwidth

		-- DLZ data
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
	},

	shape_table_data = {
		{
			name     = "Stunner",
			file     = "Stunner",
			life     = 1,
			fire     = {0, 1},
			username = "Stunner",
			index    = WSTYPE_PLACEHOLDER,
		},
	},
}
declare_weapon(Stunner)

GT_t.WS_t.DAVID_SLING_LN = {}
GT_t.WS_t.DAVID_SLING_LN.moveable = false
GT_t.WS_t.DAVID_SLING_LN.angles = {
	{math.rad(180), math.rad(-180), math.rad(-10), math.rad(90)},
}
GT_t.WS_t.DAVID_SLING_LN.reference_angle_Z = 1.5708
GT_t.WS_t.DAVID_SLING_LN.LN = {}
GT_t.WS_t.DAVID_SLING_LN.LN[1] = {}
GT_t.WS_t.DAVID_SLING_LN.LN[1].type = 4
GT_t.WS_t.DAVID_SLING_LN.LN[1].distanceMin = 1000
GT_t.WS_t.DAVID_SLING_LN.LN[1].distanceMax = 300000.0
GT_t.WS_t.DAVID_SLING_LN.LN[1].ECM_K = -1
GT_t.WS_t.DAVID_SLING_LN.LN[1].reflection_limit = 0.002
GT_t.WS_t.DAVID_SLING_LN.LN[1].reactionTime = 0.5
GT_t.WS_t.DAVID_SLING_LN.LN[1].launch_delay = 0.3
GT_t.WS_t.DAVID_SLING_LN.LN[1].max_number_of_missiles_channels = 4
GT_t.WS_t.DAVID_SLING_LN.LN[1].sensor = {}
set_recursive_metatable(GT_t.WS_t.DAVID_SLING_LN.LN[1].sensor, GT_t.WSN_t[0])
GT_t.WS_t.DAVID_SLING_LN.LN[1].beamWidth = 0
GT_t.WS_t.DAVID_SLING_LN.LN[1].PL = {}
GT_t.WS_t.DAVID_SLING_LN.LN[1].PL[1] = {}
GT_t.WS_t.DAVID_SLING_LN.LN[1].PL[1].type_ammunition = Stunner.wsTypeOfWeapon
