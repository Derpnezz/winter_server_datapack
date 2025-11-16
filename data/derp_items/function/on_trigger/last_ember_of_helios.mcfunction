summon fireball ^ ^1.2 ^1 {Tags:["helios_fireball"],ExplosionPower:4}

execute unless entity @s[gamemode=creative] run function derp_items:give/misc/last_ember_of_helios
advancement revoke @s only derp_items:last_ember_of_helios