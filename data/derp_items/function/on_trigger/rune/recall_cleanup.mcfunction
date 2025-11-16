playsound minecraft:item.chorus_fruit.teleport
particle minecraft:squid_ink ~ ~1 ~
particle minecraft:squid_ink ~ ~2 ~
particle minecraft:squid_ink ~ ~.5 ~
particle minecraft:squid_ink ~ ~2.5 ~
execute as @e[type=marker,tag=recall_marker] if score @s recall_pair = @p recall_pair run tp @p @s
tag @s remove recall_active
kill @e[type=marker,tag=recall_marker,sort=nearest,limit=1]