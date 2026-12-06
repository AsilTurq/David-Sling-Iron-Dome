dofile("Tools.lua")
dofile("GroundUnits/WeaponSystem/Tools/weapons.lua")
dofile("GroundUnits/WeaponSystem/Tools/AutoGunSounds.lua")
dofile("GroundUnits/WeaponSystem/Tools/CannonSounds.lua")
dofile("GroundUnits/WeaponSystem/Tools/MissileSounds.lua")

DAVID_SLING_LN_weapons = weapons:new()
DAVID_SLING_LN_weapons:addTurret(1, "GndTech/TurretRotation_Electric")
DAVID_SLING_LN_weapons:addLauncher(1, 1, M901)
