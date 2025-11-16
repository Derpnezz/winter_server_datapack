# daytime
execute store result score @s rng run random value 1..7
execute as @s at @s if score #time_of_day time_of_day < #daytime_12000 time_of_day if score @s rng matches 1 run effect give @s regeneration 3 1 true
execute as @s at @s if score #time_of_day time_of_day < #daytime_12000 time_of_day if score @s rng matches 1 run playsound block.amethyst_block.resonate master @a[distance=..3]

# nighttime
execute store result score @s rng run random value 1..3
execute as @s at @s unless score #time_of_day time_of_day < #daytime_12000 time_of_day if score @s rng matches 1 run effect give @s regeneration 3 1 true
execute as @s at @s unless score #time_of_day time_of_day < #daytime_12000 time_of_day if score @s rng matches 1 run playsound block.amethyst_block.resonate master @a[distance=..3]

# clean up
advancement revoke @s only derp_items:twilight_tribunal