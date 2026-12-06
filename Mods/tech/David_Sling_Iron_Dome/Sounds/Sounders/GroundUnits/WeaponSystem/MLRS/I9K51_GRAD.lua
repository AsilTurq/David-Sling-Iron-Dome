dofile("Tools.lua")
dofile("GroundUnits/WeaponSystem/Tools/weapons.lua")
dofile("GroundUnits/WeaponSystem/Tools/AutoGunSounds.lua")
dofile("GroundUnits/WeaponSystem/Tools/CannonSounds.lua")
dofile("GroundUnits/WeaponSystem/Tools/MissileSounds.lua")

I9K51_GRAD_weapons = weapons:new()

I9K51_GRAD_weapons:addTurret(1, "GndTech/TurretRotation_Electric")
I9K51_GRAD_weapons:addLauncher(1, 1, GRAD_9M22U)
