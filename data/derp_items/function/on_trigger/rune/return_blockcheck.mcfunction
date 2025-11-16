execute unless block ^ ^-1 ^ air run tp @p[tag=rune_of_return] ~ ~ ~
execute unless block ^ ^-1 ^ air run kill @e[type=armor_stand,sort=nearest,limit=1,name="return"]
execute unless block ^ ^-1 ^ air run tag @p[tag=rune_of_return] remove rune_of_return
execute unless block ^ ^-1 ^ air run return fail
execute if block ~ ~ ~ air run function derp_items:on_trigger/rune/return_downblock