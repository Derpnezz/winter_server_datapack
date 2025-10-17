execute as @s store result score @s rng run random value 0..100

execute as @s if score @s rng matches 0..15 run summon wolf
execute as @s if score @s rng matches 0..15 run data modify entity @e[type=wolf,sort=nearest,limit=1] Owner set from entity @s UUID

advancement revoke @s only derp_items:terras_packcaller