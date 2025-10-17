# daytime
execute store result score @s rng run random roll 1..7
execute as @s at @s if score #time_of_day time_of_day < #daytime_12000 time_of_day if score @s rng matches 1 run effect give @s regeneration 3 1 true

# nighttime
execute store result score @s rng run random roll 1..3
execute as @s at @s unless score #time_of_day time_of_day < #daytime_12000 time_of_day if score @s rng matches 1 run effect give @s regeneration 3 1 true

# clean up
advancement revoke @s only derp_items:twilight_tribunal