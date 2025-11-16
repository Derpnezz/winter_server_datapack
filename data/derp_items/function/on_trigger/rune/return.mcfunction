#spreadplayers ~ ~ 0 1 false @s
#execute at @s positioned ~ ~320 ~ run function derp_items:on_trigger/rune/return_downblock
tag @s add rune_of_return
summon armor_stand ~ 320 ~ {CustomName:"return",Invisible:1b,Invulnerable:1b,Small:1b,NoGravity:1b}
execute as @e[type=armor_stand,sort=nearest,limit=1,name="return"] at @s run function derp_items:on_trigger/rune/return_downblock

playsound entity.fox.teleport master @a[distance=..7]

# clean uo
advancement revoke @s only derp_items:rune/return
execute unless entity @s[gamemode=creative] run function derp_items:give/misc/rune/return