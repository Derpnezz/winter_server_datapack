tag @s add silencing_active
scoreboard players set @s silencing_timer 0

advancement revoke @s only derp_items:rune/silencing
execute unless entity @s[gamemode=creative] run function derp_items:give/misc/rune/silencing