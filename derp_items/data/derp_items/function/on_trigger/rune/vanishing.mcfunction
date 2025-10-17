effect give @a[distance=..10] blindness 3 0 true
effect clear @s blindness
spreadplayers ~ ~ 30 30 true @s


advancement revoke @s only derp_items:rune/vanishing
execute unless entity @s[gamemode=creative] run function derp_items:give/misc/rune/vanishing