summon minecraft:wind_charge ~ ~ ~ {Motion:[0,-10,0]}
summon minecraft:wind_charge ~ ~ ~ {Motion:[0,-10,0]}

advancement revoke @s only derp_items:rune/ascension
execute as @s[gamemode=!creative] run function derp_items:give/misc/rune/ascension