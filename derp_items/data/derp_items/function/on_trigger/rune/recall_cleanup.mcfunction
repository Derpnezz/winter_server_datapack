playsound minecraft:item.chorus_fruit.teleport
particle minecraft:squid_ink ~ ~1 ~
execute as @e[type=marker] if score @s recall_pair = @p recall_pair run tp @p @s
tag @s remove recall_active
kill @e[type=marker,sort=nearest,limit=1]