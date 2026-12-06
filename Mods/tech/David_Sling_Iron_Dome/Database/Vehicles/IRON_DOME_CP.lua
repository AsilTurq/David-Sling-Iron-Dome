-- Iron Dome Battle Management & Weapon Control (BMC / CP) - DCS 2.9+ Updated (All Coalitions)

GT = {}
GT_t.ws = 0
set_recursive_metatable(GT, GT_t.generic_stationary)
set_recursive_metatable(GT.chassis, GT_t.CH_t.M818)

GT.visual.shape = "patriot-kp"
GT.visual.shape_dstr = "Patriot-kp_p_1"

GT.swing_on_run = false
GT.r_max = 0.46
GT.IR_emission_coeff = 0.06

-- Burning after hit
GT.visual.fire_size = 0.8
GT.visual.fire_pos[1] = -2.0
GT.visual.fire_pos[2] = 0.0
GT.visual.fire_pos[3] = 0.0
GT.visual.fire_time = 1000

GT.sensor = {}
GT.sensor.max_range_finding_target = 412000
GT.sensor.min_range_finding_target = 1
GT.sensor.max_alt_finding_target = 90000
GT.sensor.height = 9.0

GT.WS = {}
GT.WS.maxTargetDetectionRange = 412000

local ws = 0
for i = 1, 125 do
	ws = GT_t.inc_ws()
	GT.WS[ws] = {}
	GT.WS[ws].pos = {0, 0, 0}
	GT.WS[ws].angles = {
		{math.rad(180), math.rad(-180), math.rad(-15), math.rad(89)},
	}
	GT.WS[ws].omegaY = 3
	GT.WS[ws].omegaZ = 3

	GT.WS[ws].LN = {}
	GT.WS[ws].LN[1] = {}
	GT.WS[ws].LN[1].type = 100
	GT.WS[ws].LN[1].reactionTime = 0.1
	GT.WS[ws].LN[1].distanceMin = GT.sensor.min_range_finding_target
	GT.WS[ws].LN[1].distanceMax = GT.sensor.max_range_finding_target
	GT.WS[ws].LN[1].reflection_limit = 0.0000000001
	GT.WS[ws].LN[1].min_trg_alt = 1
	GT.WS[ws].LN[1].max_trg_alt = GT.sensor.max_alt_finding_target
	GT.WS[ws].LN[1].max_number_of_missiles_channels = 2
end

GT.Sensors = { RADAR = "ELM2048_MMR" }

GT.Name = "IRON_DOME_CP"
GT.DisplayName = _("Iron Dome CP")
GT.DisplayNameShort = _("Iron Dome CP")
GT.Rate = 20

GT.EPLRS = true

GT.DetectionRange = 0
GT.ThreatRange = 0
GT.mapclasskey = "P0091000046"
GT.attribute = {
	wsType_Ground, wsType_SAM, wsType_NoWeapon, wsType_GenericVehicle,
	"SAM CC",
	"CustomAimPoint",
	"Datalink",
}
GT.category = "Air Defence"
GT.tags = { "Air Defence", "Command & Control" }

add_surface_unit(GT)

GT = nil
