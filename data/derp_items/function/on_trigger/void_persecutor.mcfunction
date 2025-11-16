execute store result score @s rng run random value 1..4
execute if score @s rng matches 1 run execute as @e[nbt={HurtTime:10s}] at @s run effect give @s levitation 5 1
execute if score @s rng matches 1 run execute as @e[nbt={HurtTime:10s}] at @s run effect give @s darkness 5
execute if score @s rng matches 1 run playsound entity.shulker.shoot master @a[distance=..4]

advancement revoke @s only derp_items:void_persecutor