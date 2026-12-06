-- Iron Dome EL/M-2084 Multi-Mission Radar (MMR) - DCS 2.9+ Updated (All Coalitions)

GT = {}
GT_t.ws = 0
set_recursive_metatable(GT, GT_t.generic_stationary)
set_recursive_metatable(GT.chassis, GT_t.CH_t.STATIC)
GT.chassis.life = 4

GT.visual.shape = "ELTA_ELM_2084"
GT.visual.shape_dstr = "ELTA_ELM_2084"
GT.visual.fire_pos[2] = 1

-- Radar animation & sound
GT.animation_arguments.locator_rotation = 11
GT.radar_rotation_period = 3.0
GT.snd.radarRotation = "GndTech/RadarRotation"

GT.sensor = {}
GT.sensor.max_range_finding_target = 412000
GT.sensor.min_range_finding_target = 1
GT.sensor.max_alt_finding_target = 90000
GT.sensor.height = 5.0

GT.WS = {}
GT.WS.maxTargetDetectionRange = 412000
GT.WS.radar_type = 103
GT.WS.radar_rotation_type = 0

-- Burning after hit
GT.visual.fire_size = 0.5
GT.visual.fire_pos[1] = 0
GT.visual.fire_pos[2] = 0
GT.visual.fire_pos[3] = 0
GT.visual.fire_time = 900

local ws = GT_t.inc_ws()
GT.WS[ws] = {}
GT.WS[ws].pos = {0, 0, 0}
GT.WS[ws].angles = {
	{math.rad(180), math.rad(-180), math.rad(-15), math.rad(89)},
}
GT.WS[ws].drawArgument1 = 0
GT.WS[ws].drawArgument2 = 1
GT.WS[ws].omegaY = 0.523599
GT.WS[ws].omegaZ = 0.523599
GT.WS[ws].pidY = {p = 10, i = 0.02, d = 3, inn = 1.2}
GT.WS[ws].pidZ = {p = 10, i = 0.02, d = 3, inn = 1.2}
GT.WS[ws].LN = {}
GT.WS[ws].LN[1] = {}
GT.WS[ws].LN[1].max_number_of_missiles_channels = 4
GT.WS[ws].LN[1].type = 103
GT.WS[ws].LN[1].reactionTime = 0.1
GT.WS[ws].LN[1].reflection_limit = 0.0000000000001
GT.WS[ws].LN[1].distanceMin = 1
GT.WS[ws].LN[1].distanceMax = GT.sensor.max_range_finding_target
GT.WS[ws].LN[1].ECM_K = 0.0
GT.WS[ws].LN[1].min_trg_alt = 1
GT.WS[ws].LN[1].max_trg_alt = 90000
GT.WS[ws].LN[1].beamWidth = math.rad(0.1)

for i = 1, 125 do
	ws = GT_t.inc_ws()
	GT.WS[ws] = {}
	GT.WS[ws].pos = {0, 0, 0}
	GT.WS[ws].angles = {
		{math.rad(180), math.rad(-180), math.rad(-15), math.rad(89)},
	}
	GT.WS[ws].omegaY = 3
	GT.WS[ws].omegaZ = 3
	GT.WS[ws].LN = {
		{
			type = 103,
			reflection_limit = 0.0000001,
			distanceMin = GT.sensor.min_range_finding_target,
			distanceMax = GT.sensor.max_range_finding_target,
			ECM_K = 0,
			min_trg_alt = 1,
			max_trg_alt = GT.sensor.max_alt_finding_target,
			reactionTime = 0.1,
			max_number_of_missiles_channels = 4,
		},
	}
end

GT.Name = "ELM2048_MMR"
GT.DisplayName = _("Iron Dome ELM-2048 MMR")
GT.DisplayNameShort = _("ELM-2084 MMR")
GT.Rate = 20

GT.Sensors = { RADAR = "ELM2048_MMR" }

GT.EPLRS = true

GT.DetectionRange = GT.sensor.max_range_finding_target
GT.ThreatRange = 0
GT.mapclasskey = "P0091000083"
GT.attribute = {
	wsType_Ground, wsType_SAM, wsType_Radar, SA3_SR,
	"LR SAM",
	"SAM SR",
	"SAM TR",
	"RADAR_BAND1_FOR_ARM",
	"Datalink",
}
GT.category = "Air Defence"
GT.tags = { "Air Defence", "Search & Track Radar" }

add_surface_unit(GT)

GT = nil
