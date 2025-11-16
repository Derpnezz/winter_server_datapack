execute store result score @s posX run data get entity @s Pos[0]
execute store result score @s posY run data get entity @s Pos[1]
execute store result score @s posZ run data get entity @s Pos[2]
# ["",{"selector":"@s"},{"text":" : "},{"score":{"name":"@s","objective":"posX"}},{"text":" "},{"score":{"name":"@s","objective":"posY"}},{"text":" "},{"score":{"name":"@s","objective":"posZ"}}]

# set up the bossbar
bossbar add coords coords
bossbar set coords color red
#bossbar set coords max 18000
bossbar set coords max 100
bossbar set coords players @a
bossbar set coords name [{"score":{"name":"@s","objective":"posX"}},{"text":" "},{"score":{"name":"@s","objective":"posY"}},{"text":" "},{"score":{"name":"@s","objective":"posZ"}}]
scoreboard players set #fate_summon_timer fate_summon_timer 0
bossbar set coords value 0

# summon invisible armor stand
#summon armor_stand ~ ~ ~ {Invisible:1b,NoBasePlate:1b,Small:1b,CustomName:[{text:"FATE SPAWN LOCATION"}],Invulnerable:1b,NoAI:1b,NoGravity:1b}
summon armor_stand ~ ~ ~ {Invisible:1b,NoBasePlate:1b,Small:1b,CustomName:[{text:"FATE SPAWN LOCATION"}],Invulnerable:1b,NoAI:1b,NoGravity:1b}

execute as @a run playsound minecraft:block.end_portal.spawn