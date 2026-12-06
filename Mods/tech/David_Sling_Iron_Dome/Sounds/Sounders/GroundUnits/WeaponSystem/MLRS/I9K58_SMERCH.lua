dofile("Tools.lua")
dofile("GroundUnits/WeaponSystem/Tools/weapons.lua")
dofile("GroundUnits/WeaponSystem/Tools/AutoGunSounds.lua")
dofile("GroundUnits/WeaponSystem/Tools/CannonSounds.lua")
dofile("GroundUnits/WeaponSystem/Tools/MissileSounds.lua")

I9K58_SMERCH_weapons = weapons:new()

I9K58_SMERCH_weapons:addTurret(1, "GndTech/TurretRotation_Electric")
I9K58_SMERCH_weapons:addLauncher(1, 1, SMERCH_9M55K)
