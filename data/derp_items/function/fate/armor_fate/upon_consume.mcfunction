# execute if there IS an active fate
execute if score #can_consume_fate can_consume_fate matches 0 run tellraw @s [{"text":"You can't consume a fate at this time!","color":"red"}]
execute if score #can_consume_fate can_consume_fate matches 0 run give @s[gamemode=!creative] nether_star[minecraft:custom_data={armor_fate:1},food={"nutrition": 0,"saturation": 0,"can_always_eat": true},max_stack_size=1,item_model="texture:armor_fate",consumable={"has_consume_particles": false},custom_name={"text": "Fate of Armor","color": "#354dab","bold": true,"italic": false}]

# run if there IS NOT an active fate
execute if score #can_consume_fate can_consume_fate matches 1 run execute store result score @s posX run data get entity @s Pos[0]
execute if score #can_consume_fate can_consume_fate matches 1 run execute store result score @s posY run data get entity @s Pos[1]
execute if score #can_consume_fate can_consume_fate matches 1 run execute store result score @s posZ run data get entity @s Pos[2]
# ["",{"selector":"@s"},{"text":" : "},{"score":{"name":"@s","objective":"posX"}},{"text":" "},{"score":{"name":"@s","objective":"posY"}},{"text":" "},{"score":{"name":"@s","objective":"posZ"}}]

# set up the bossbar
execute if score #can_consume_fate can_consume_fate matches 1 run bossbar add coords coords
execute if score #can_consume_fate can_consume_fate matches 1 run bossbar set coords color red
#bossbar set coords max 18000
execute if score #can_consume_fate can_consume_fate matches 1 run bossbar set coords max 6000
execute if score #can_consume_fate can_consume_fate matches 1 run bossbar set coords players @a
execute if score #can_consume_fate can_consume_fate matches 1 run bossbar set coords name [{"score":{"name":"@s","objective":"posX"}},{"text":" "},{"score":{"name":"@s","objective":"posY"}},{"text":" "},{"score":{"name":"@s","objective":"posZ"}}]
execute if score #can_consume_fate can_consume_fate matches 1 run scoreboard players set #fate_summon_timer fate_summon_timer 0
execute if score #can_consume_fate can_consume_fate matches 1 run bossbar set coords value 0

# summon invisible armor stand
#summon armor_stand ~ ~ ~ {Invisible:1b,NoBasePlate:1b,Small:1b,CustomName:[{text:"FATE SPAWN LOCATION"}],Invulnerable:1b,NoAI:1b,NoGravity:1b}
execute if score #can_consume_fate can_consume_fate matches 1 run summon marker ~ ~ ~ {CustomName:[{text:"FATE SPAWN LOCATION"}],Invulnerable:1b,NoGravity:1b,Tags:["armor_fate_stand"]}

execute if score #can_consume_fate can_consume_fate matches 1 run execute as @a run playsound minecraft:block.end_portal.spawn
execute if score #can_consume_fate can_consume_fate matches 1 run place feature end_island ~ ~-1 ~

execute if score #can_consume_fate can_consume_fate matches 1 run execute as @s run playsound block.beacon.activate master @a

execute if score #can_consume_fate can_consume_fate matches 1 run scoreboard players set #can_consume_fate can_consume_fate 0
advancement revoke @s only derp_items:fate/armor_fate