# identify the user
tag @s add rune_magnetism_active
# execute as all players within 30 block range, not being the user
execute as @a[distance=..30,tag=!rune_magnetism_active] at @s run summon armor_stand ~ ~ ~ {CustomName:magnetism_pointer,NoGravity:1b}
execute as @e[type=minecraft:armor_stand,sort=nearest,name=magnetism_pointer] at @s run tp @s ~ ~ ~ facing entity @e[sort=nearest,limit=1,tag=rune_magnetism_active]
execute as @a[distance=..30] at @s run tp @s @p[tag=rune_magnetism_active]
execute as @e[type=minecraft:armor_stand,sort=nearest,name=magnetism_pointer] at @s positioned ~ ~1.5 ~ positioned ^ ^ ^.5 run function derp_items:on_trigger/rune/magnetism_particles
execute as @a[distance=..30,tag=!rune_magnetism_active] at @s run effect give @s blindness 2 255 true
# clean up
tag @s remove rune_magnetism_active
execute unless entity @s[gamemode=creative] run function derp_items:give/misc/rune/magnetism
advancement revoke @s only derp_items:rune/magnetism