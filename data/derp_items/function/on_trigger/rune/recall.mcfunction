summon marker ~ ~ ~ {Tags:["recall_marker"]}
scoreboard players add #pair_id recall_pair 1
scoreboard players operation @e[type=marker,limit=1,sort=nearest] recall_pair = #pair_id recall_pair
scoreboard players operation @s recall_pair = #pair_id recall_pair
tag @s add recall_active
scoreboard players set @s recall_timer 0

advancement revoke @s only derp_items:rune/recall
execute unless entity @s[gamemode=creative] run function derp_items:give/misc/rune/recall