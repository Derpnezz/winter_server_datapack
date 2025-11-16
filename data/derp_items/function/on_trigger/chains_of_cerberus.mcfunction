# rng  1 in 3
execute store result score @s rng run random value 1..3
execute if score @s rng matches 1 as @e[nbt={HurtTime:10s}] run effect give @s slowness 2 255 true
execute if score @s rng matches 1 as @e[nbt={HurtTime:10s}] run attribute @s jump_strength base set 0
execute if score @s rng matches 1 as @e[nbt={HurtTime:10s}] run scoreboard players set @s chains_of_cerberus 0
execute if score @s rng matches 1 as @e[nbt={HurtTime:10s}] run tag @s add chains_of_cerberus

# sound feedback
execute if score @s rng matches 1 run playsound minecraft:entity.creaking.attack master @a[distance=..4]

advancement revoke @s only derp_items:chains_of_cerberus