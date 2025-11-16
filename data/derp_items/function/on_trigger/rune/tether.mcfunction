execute as @e[distance=0.001..7] run attribute @s jump_strength base set 0
execute as @e[distance=0.001..7] run effect give @s slowness 5 255 true
tag @e[distance=0.001..7] add tethered
execute as @e[tag=tethered] run scoreboard players set @s tether_timer 0
playsound entity.creaking.twitch master @a[distance=..7]

advancement revoke @s only derp_items:rune/tether
execute unless entity @s[gamemode=creative] run function derp_items:give/misc/rune/tether