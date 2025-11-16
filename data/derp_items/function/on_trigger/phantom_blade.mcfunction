# store the value of the rng roll
execute store result score @s rng run random value 1..10

# if rolled a 1 out of 10, then grant the speed 2 for 10s
execute as @s if score @s rng matches 1 run effect give @s speed 5 1
#execute as @s if score @s rng matches 1 run playsound block.enchantment_table.use

# reset the player with a 1 in 10 chance
# execute store result score @s rng run random value 1..10

execute as @s at @s if score @s rng matches 1 run attribute @s scale base set 1
execute as @s at @s if score @s rng matches 1 run playsound block.glass.break

# store the value of the rng roll
execute store result score @s rng run random value 1..15

# if rolled a 1 out of 15, then grant the attribute scale down
execute as @s at @s if score @s rng matches 1 run attribute @s scale base set 0.70
execute as @s at @s if score @s rng matches 1 run playsound block.beacon.power_select
#execute as @s at @s if score @s rng matches 1 run schedule function derp_items:on_trigger/phantom_blade_reset 5s

# clean up -- reset trigger
advancement revoke @s only derp_items:phantom_blade