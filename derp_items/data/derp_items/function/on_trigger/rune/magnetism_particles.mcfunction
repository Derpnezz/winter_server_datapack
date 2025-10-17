#execute as @e[name=magnetism_pointer,type=minecraft:armor_stand] at @s run particle dust{color:[0.04,0.4,0.58],scale:2} ^ ^1.5 ^.25 0 0 0 0.01 1
particle dust{color:[0.04,0.4,0.58],scale:2} ~ ~ ~ 0 0 0 1 10
execute positioned ^ ^ ^.25 run function derp_items:on_trigger/rune/magnetism_hitcheck