execute as @s store result score @s rng run random value 0..100

execute as @s at @s if score @s rng matches 0..15 run summon wolf ~ ~ ~ {Age:-1200,Tags:["terra_wolf"]}
execute as @s if score @s rng matches 0..15 run data modify entity @e[type=wolf,sort=nearest,limit=1] Owner set from entity @s UUID

playsound entity.wolf.ambient master @a[distance=..5]

advancement revoke @s only derp_items:terras_packcaller