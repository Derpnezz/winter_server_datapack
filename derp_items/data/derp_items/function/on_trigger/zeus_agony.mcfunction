# store the value of the rng roll
scoreboard objectives add rng dummy rng
execute store result score @s rng run random value 1..5

# if rolled a 1 out of 5, then find the damaged entity and summon lightning on them
execute as @s if score @s rng matches 1 positioned ^ ^ ^3 as @e[nbt={HurtTime:10s}] at @s run summon lightning_bolt

# clean up rng roll and reset trigger
scoreboard objectives remove rng
advancement revoke @s only derp_items:zeus_agony