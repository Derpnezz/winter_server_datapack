execute store result score @s rng run random value 1..20

#execute if score @s rng matches 1 run execute as @e[nbt={HurtTime:10s}] at @s run summon small_fireball ~ ~1 ~ {Motion:[0,-2,0]}
execute if score @s rng matches 2 run execute as @e[nbt={HurtTime:10s}] at @s run summon lightning_bolt ~ ~ ~
execute if score @s rng matches 3 run execute as @e[nbt={HurtTime:10s}] at @s run effect give @s poison 5 1
execute if score @s rng matches 4 run execute as @e[nbt={HurtTime:10s}] at @s run effect give @s slowness 5 1

advancement revoke @s only derp_items:primordial_core