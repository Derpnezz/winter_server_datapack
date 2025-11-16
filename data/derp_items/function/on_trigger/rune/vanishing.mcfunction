effect give @a[distance=0.001..10] blindness 3 0 true
effect give @s invisibility 7 0 true
playsound entity.fox.teleport master @a[distance=..20]
spreadplayers ~ ~ 30 30 true @s

advancement revoke @s only derp_items:rune/vanishing
execute unless entity @s[gamemode=creative] run function derp_items:give/misc/rune/vanishing