-- SAM IDF EL/M-2084 WLR (C-RAM & ABM Mode) — DCS World 2.9+ Fixed (90 km ABM Ceiling | 89 deg Elevation | All Countries)

GT = {}
GT_t.ws = 0
set_recursive_metatable(GT, GT_t.generic_stationary)
set_recursive_metatable(GT.chassis, GT_t.CH_t.STATIC)
GT.chassis.life = 4

GT.visual.shape = "ELTA_ELM_2084"
GT.visual.shape_dstr = "ELTA_ELM_2084"
GT.visual.fire_pos[2] = 1

GT.toggle_alarm_state_interval = 1.0
GT.snd.radarRotation = "GndTech/RadarRotation"
GT.defaultStartAlarmState = GT_t.START_ALARM_STATES.RED

GT.visual.fire_size = 0.5
GT.visual.fire_pos[1] = 0
GT.visual.fire_pos[2] = 0
GT.visual.fire_pos[3] = 0
GT.visual.fire_time = 900

GT.visual.min_time_agony = 5
GT.visual.max_time_agony = 120
GT.visual.agony_explosion_size = 5

GT.sensor = {}
GT.sensor.max_range_finding_target = 160000
GT.sensor.min_range_finding_target = 1
GT.sensor.max_alt_finding_target = 90000
GT.sensor.height = 8.0

GT.WS = {}
GT.WS.maxTargetDetectionRange = 160000
GT.WS.radar_type = 102
GT.WS.radar_rotation_type = 0

local ws = GT_t.inc_ws()
GT.WS[ws] = {}
GT.WS[ws].pos = {0, 8, 0}
GT.WS[ws].angles = {
	{math.rad(65), math.rad(-65), math.rad(-5), math.rad(89)},
}
GT.WS[ws].drawArgument1 = 11
GT.WS[ws].pidY = {p = 15, i = 0.01, d = 4, inn = 1.5}
GT.WS[ws].pidZ = {p = 15, i = 0.01, d = 4, inn = 1.5}
GT.WS[ws].omegaY = math.pi
GT.WS[ws].omegaZ = math.pi
GT.WS[ws].LN = {}
GT.WS[ws].LN[1] = {}
GT.WS[ws].LN[1].type = 102
GT.WS[ws].LN[1].max_number_of_missiles_channels = 4
GT.WS[ws].LN[1].frequencyRange = {{4.0e9, 8.0e9}, {2.0e9, 4.0e9}}
GT.WS[ws].LN[1].distanceMin = GT.sensor.min_range_finding_target
GT.WS[ws].LN[1].distanceMax = GT.sensor.max_range_finding_target
GT.WS[ws].LN[1].min_trg_alt = 1
GT.WS[ws].LN[1].max_trg_alt = 90000
GT.WS[ws].LN[1].reactionTime = 0.5
GT.WS[ws].LN[1].reflection_limit = 0.001
GT.WS[ws].LN[1].ECM_K = 0.4
GT.WS[ws].LN[1].beamWidth = 0

for i = 1, 125 do
	ws = GT_t.inc_ws()
	GT.WS[ws] = {}
	GT.WS[ws].base = 1
	GT.WS[ws].pos = {0, 0, 0}
	GT.WS[ws].angles = {
		{math.rad(65), math.rad(-65), math.rad(-5), math.rad(89)},
	}
	GT.WS[ws].omegaY = math.pi
	GT.WS[ws].omegaZ = math.pi
	GT.WS[ws].LN = {}
	GT.WS[ws].LN[1] = {}
	set_recursive_metatable(GT.WS[ws].LN[1], GT.WS[1].LN[1])
end

GT.Name = "ELM2084_MMR_WLR"
GT.DisplayName = _("SAM IDF EL/M-2084 WLR (C-RAM & ABM Mode)")
GT.DisplayNameShort = _("ELM-2084 WLR")
GT.Rate = 20

GT.Sensors = { RADAR = "ELM2084_MMR_WLR" }
GT.EPLRS = true

GT.DetectionRange = GT.sensor.max_range_finding_target
GT.ThreatRange = 0
GT.AuthoritySector = {math.rad(65), math.rad(-65)}
GT.mapclasskey = "P0091000083"
GT.attribute = {
	wsType_Ground, wsType_SAM, wsType_Radar, WSTYPE_PLACEHOLDER,
	"LR SAM",
	"SAM SR",
	"SAM TR",
	"RADAR_BAND1_FOR_ARM",
	"Datalink",
}
GT.category = "Air Defence"
GT.tags = { "Air Defence", "EW Radar", "Search & Track Radar" }

add_surface_unit(GT)
GT = nil
