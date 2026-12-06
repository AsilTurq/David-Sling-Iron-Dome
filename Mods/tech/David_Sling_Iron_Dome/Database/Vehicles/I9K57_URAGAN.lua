-- 9K57 BM-27 Uragan 220mm MLRS (Interceptable Rockets) - DCS 2.9+ Updated

GT_t.CH_t.M1140_FMTV = {
	life = 2,
	mass = 16250,
	length = 7.0,
	width = 2.4,
	max_road_velocity = 23.6,
	max_slope = 0.25,
	engine_power = 290,
	engineMinRPM = 600,
	engineMaxPowerRPM = 2400,
	engineMaxRPM = 2600,
	gearRatios = {-5.00, 0.0, 6.93, 4.18, 2.24, 1.69, 1.20, 0.90, 0.78},
	mainGearRatio = 7.8,
	automaticTransmission = true,
	fordingDepth = 0.762,
	max_vert_obstacle = 0.4,
	max_acceleration = 8.0,
	min_turn_radius = 20.0,
	X_gear_1 = 2.7,
	Y_gear_1 = 0,
	Z_gear_1 = 1.04,
	X_gear_2 = -3.2,
	Y_gear_2 = 0,
	Z_gear_2 = 1.04,
	gear_type = GT_t.GEAR_TYPES.WHEELS,
	r_max = 0.72,
	armour_thickness = 0.02,
}

GT = {}
GT_t.ws = 0
set_recursive_metatable(GT, GT_t.generic_wheel_vehicle)
set_recursive_metatable(GT.chassis, GT_t.CH_t.M1140_FMTV)
set_recursive_metatable(GT.armour_scheme, GT_t.IFV_armour_scheme)

GT.visual.shape = "Uragan_9k57"
GT.visual.shape_dstr = "Uragan_9k57_p_1"

-- Sound
GT.sound = {}

GT.sound.engine = {}
GT.sound.engine.idle = "GndTech/BradleyEngineIdle"
GT.sound.engine.max  = "GndTech/BradleyEngineMax"
GT.sound.engine.acc_start = "GndTech/BradleyEngineAccStart"
GT.sound.engine.acc_end   = "GndTech/BradleyEngineAccEnd"

GT.sound.move = {}
GT.sound.move.sound = "GndTech/TankMove"
GT.sound.move.pitch = {{0.0, 0.6}, {10.0, 1.2}}
GT.sound.move.gain = {{0.0, 0.01}, {0.5, 0.5}, {12.0, 1.0}}
GT.sound.move.start_move = "GndTech/TStartMove"
GT.sound.move.end_move = "GndTech/TEndMove"

GT.sound.noise = {}
GT.sound.noise.sound = "Damage/VehHit"

-- Chassis
GT.swing_on_run = false

GT.sensor = {}
set_recursive_metatable(GT.sensor, GT_t.SN_visual)
GT.sensor.height = 3.05

-- Burning after hit
GT.visual.fire_size = 1.0
GT.visual.fire_pos[1] = 0
GT.visual.fire_pos[2] = 0
GT.visual.fire_pos[3] = 0
GT.visual.fire_time = 1200

GT.visual.IR = { coeffs = {GT_t.IR_COEFFS_ENGINE_APC, GT_t.IR_COEFFS_WHEELS_Truck, GT_t.IR_COEFFS_30mm, GT_t.IR_COEFFS_BODY, {0.3, 0.3 / 1800}} }
GT.IR_emission_coeff = 0.08

GT.driverViewPoint = {3.33, 2.3, -0.74}

-- Weapon systems
GT.WS = {}
GT.WS.fire_on_march = false
GT.WS.maxTargetDetectionRange = 35800

local ws = GT_t.inc_ws()
GT.WS[ws] = {}
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.I9K57_URAGAN)
GT.WS[ws].center = "CENTER_TOWER"
GT.WS[ws].LN[1].min_launch_angle = math.rad(20)
GT.WS[ws].LN[1].BR = {
	{ connector_name = "POINT_ROCKET_01" },
	{ connector_name = "POINT_ROCKET_02" },
	{ connector_name = "POINT_ROCKET_03" },
	{ connector_name = "POINT_ROCKET_04" },
	{ connector_name = "POINT_ROCKET_05" },
	{ connector_name = "POINT_ROCKET_06" },
	{ connector_name = "POINT_ROCKET_07" },
	{ connector_name = "POINT_ROCKET_08" },
	{ connector_name = "POINT_ROCKET_09" },
	{ connector_name = "POINT_ROCKET_10" },
	{ connector_name = "POINT_ROCKET_11" },
	{ connector_name = "POINT_ROCKET_12" },
	{ connector_name = "POINT_ROCKET_13" },
	{ connector_name = "POINT_ROCKET_14" },
	{ connector_name = "POINT_ROCKET_15" },
	{ connector_name = "POINT_ROCKET_16" },
}

GT.Name = "I9K57_URAGAN"
GT.DisplayName = _("(IDF Mods Project) Uragan BM-27 220mm")
GT.DisplayNameShort = _("BM-27")
GT.Rate = 20

GT.EPLRS = true

GT.DetectionRange = 0
GT.ThreatRangeMin = 11500
GT.ThreatRange = 35800
GT.mapclasskey = "P0091000208"

GT.attribute = {
	wsType_Ground, wsType_Tank, wsType_Miss, wsType_GenericMLRS,
	"MLRS",
	"Datalink",
}
GT.category = "Artillery"
GT.tags = { "Artillery", "MRL" }

add_surface_unit(GT)
