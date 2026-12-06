-- Tamir Interceptor Missile (Iron Dome) — DCS World 2.9+ Stabilized Flight & Active RF C-RAM/Terminal ABM Model
-- Based on IDF Mods Project + Iron Dome v2.9.2 DCS 2.9+ Physics Stabilization

local function calcPiercingMass(warhead)
	warhead.piercing_mass = warhead.mass
	if (warhead.expl_mass / warhead.mass > 0.1) then
		warhead.piercing_mass = warhead.mass / 5.0
	end
end

local function directional_a2a_warhead(power, caliber)
	local res = {}
	res.caliber              = caliber
	res.expl_mass            = 15.5 * power
	res.mass                 = res.expl_mass
	res.other_factors        = {1, 1, 1}
	res.obj_factors          = {1, 1}
	res.concrete_factors     = {1, 1, 1}
	res.cumulative_factor    = 0
	res.concrete_obj_factor  = 0.0
	res.cumulative_thickness = 0.0
	calcPiercingMass(res)
	return res
end

local TAMIR = {
	category               = CAT_MISSILES,
	Name                   = "TAMIR",
	name                   = "TAMIR",
	user_name              = _("Tamir (Iron Dome)"),
	display_name           = _("Tamir (Iron Dome)"),
	model                  = "TAMIR",
	mass                   = 90.0,
	wsTypeOfWeapon         = {wsType_Weapon, wsType_Missile, wsType_SA_Missile, WSTYPE_PLACEHOLDER},

	Escort                 = 3, -- Ground radar midcourse datalink + Active RF terminal homing (prevents mid-air self-destruct!)
	Head_Type              = 2, -- Active Radar Seeker
	active_radar_lock_dist = 25000.0,
	sigma                  = {1, 1, 1},
	M                      = 90.0,
	H_max                  = 20000.0, -- 20 km terminal ABM & C-RAM ceiling
	H_min                  = 1.0,
	Diam                   = 160.0,
	Cx_pil                 = 1.0,
	D_max                  = 25000.0,
	D_min                  = 500.0,
	Head_Form              = 1,
	Life_Time              = 120.0,
	Nr_max                 = 60,
	v_min                  = 80.0, -- Low minimum speed threshold so 60G sharp turns never trigger mid-air self-destruct
	v_mid                  = 1020.0,
	Mach_max               = 3.2,
	t_b                    = 0.0,
	t_acc                  = 3.0,
	t_marsh                = 15.0,
	Range_max              = 25000.0,
	H_min_t                = 1.0,
	Fi_start               = 3.14152,
	Fi_rak                 = 3.14152,
	Fi_excort              = 3.14152,
	Fi_search              = 99.9,
	OmViz_max              = 99.9,
	Engine_Type            = 1,
	warhead                = directional_a2a_warhead(22.0, 300),
	warhead_air            = directional_a2a_warhead(22.0, 300),
	exhaust                = {1.0, 1.0, 1.0, 1.0},
	tail_scale             = 0.8,
	X_back                 = -1.45,
	Y_back                 = 0.0,
	Z_back                 = 0.0,
	X_back_acc             = -1.45,
	Y_back_acc             = 0.0,
	Z_back_acc             = 0.0,
	Reflection             = 0.02,
	KillDistance           = 15.0,
	ccm_k0                 = 0.02,
	SeekerGen              = 4,
	hoj                    = 1,

	PN_coeffs = {
		3,
		5000.0,  1.0,
		12000.0, 0.5,
		25000.0, 0.2,
	},

	ModelData = {
		58,    -- model params count
		0.15,  -- characteristic square

		-- Cx dependency parameters
		0.025, -- Cx_k0 subsonic
		0.065, -- Cx_k1 wave crisis peak
		0.01,  -- Cx_k2 front steepness
		0.035, -- Cx_k3 supersonic
		0.9,   -- Cx_k4 decline steepness
		0.7,   -- polar dump coefficient

		-- Cy dependency parameters
		0.7,   -- Cy_k0 subsonic
		0.6,   -- Cy_k1 supersonic
		0.9,   -- Cy_k2 decline steepness

		0.65,  -- Alfa_max maximum trim angle, radians (~37 deg, prevents stall/spiral)
		1.5,   -- Angular velocity created by gas rudders / TVC

		-- t_statr  t_b   t_accel  t_march  t_inertial  t_break  t_end
		0.0,        0.0,  2.5,     15.5,    0.0,        0.0,     1.0e9,
		0.0,        0.0,  8.0,     2.0,     0.0,        0.0,     0.0,
		0.0,        0.0,  22000.0, 9500.0,  0.0,        0.0,     0.0,

		1.0e9, -- self-destruction timer
		120.0, -- power system operation time
		0.0,   -- absolute altitude of self-destruction
		0.3,   -- control activation delay
		1.0e9, -- loft start range (disabled for clean direct-intercept PN)
		1.0e9, -- loft end range
		0.0,   -- loft sine
		30.0,  -- fuse cocking acceleration
		25.0,  -- initial ejection velocity
		36.0,  -- SAU-RAKETA filter K0 (critically damped)
		7.8,   -- SAU-RAKETA filter K1 (critically damped)
		1.0,   -- SAU-RAKETA bandwidth

		-- DLZ data
		0.0, 0.0, 0.0, 0.0, 0.0,
		17500.0, 7500.0, 9000.0, 0.2, 1.0, 1.4, -3.0, 0.5,
	},

	shape_table_data = {
		{
			name     = "TAMIR",
			file     = "TAMIR",
			life     = 1,
			fire     = {0, 1},
			username = "Tamir",
			index    = WSTYPE_PLACEHOLDER,
		},
	},
}
declare_weapon(TAMIR)

GT_t.WS_t.IRONDOME = {}
GT_t.WS_t.IRONDOME.moveable = false
GT_t.WS_t.IRONDOME.angles = {
	{math.rad(180), math.rad(-180), math.rad(-10), math.rad(89)},
}
GT_t.WS_t.IRONDOME.reference_angle_Z = 1.22173
GT_t.WS_t.IRONDOME.LN = {}
GT_t.WS_t.IRONDOME.LN[1] = {}
GT_t.WS_t.IRONDOME.LN[1].type = 4
GT_t.WS_t.IRONDOME.LN[1].distanceMin = 500
GT_t.WS_t.IRONDOME.LN[1].distanceMax = 25000
GT_t.WS_t.IRONDOME.LN[1].ECM_K = -1
GT_t.WS_t.IRONDOME.LN[1].reactionTime = 0.5
GT_t.WS_t.IRONDOME.LN[1].launch_delay = 0.2
GT_t.WS_t.IRONDOME.LN[1].reflection_limit = 0.0001
GT_t.WS_t.IRONDOME.LN[1].max_number_of_missiles_channels = 4
GT_t.WS_t.IRONDOME.LN[1].sensor = {}
set_recursive_metatable(GT_t.WS_t.IRONDOME.LN[1].sensor, GT_t.WSN_t[0])
GT_t.WS_t.IRONDOME.LN[1].beamWidth = 0
GT_t.WS_t.IRONDOME.LN[1].PL = {}
GT_t.WS_t.IRONDOME.LN[1].PL[1] = {}
GT_t.WS_t.IRONDOME.LN[1].PL[1].ammo_capacity = 20
GT_t.WS_t.IRONDOME.LN[1].PL[1].type_ammunition = TAMIR.wsTypeOfWeapon
GT_t.WS_t.IRONDOME.LN[1].PL[1].reload_time = 20
GT_t.WS_t.IRONDOME.LN[1].BR = { {pos = {0, 0, 0}} }
