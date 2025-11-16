execute as @s store result score @s rng run random value 1..5

execute if score @s rng matches 1 run execute as @e[distance=0.001..3] run damage @s 5 magic
execute if score @s rng matches 1 run execute as @e[distance=0.001..10] run effect give @s glowing 10
#execute if score @s rng matches 1 run execute as @e[distance=0.001..3] at @s run playsound entity.experience_orb.pickup

advancement revoke @s only derp_items:sonar_visor