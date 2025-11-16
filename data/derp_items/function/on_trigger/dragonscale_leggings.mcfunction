execute as @s store result score @s rng run random value 1..5

execute if score @s rng matches 1 run execute as @a[distance=0.001..3] run damage @s 3 on_fire
execute if score @s rng matches 1 run execute as @a[distance=0.001..3] at @s run summon small_fireball ~ ~2.001 ~ {Motion:[0,-5,0]}

execute if score @s rng matches 1 run particle flame ~1 ~1 ~1
execute if score @s rng matches 1 run particle flame ~1 ~1 ~
execute if score @s rng matches 1 run particle flame ~1 ~1 ~-1
execute if score @s rng matches 1 run particle flame ~ ~1 ~-1
execute if score @s rng matches 1 run particle flame ~-1 ~1 ~-1
execute if score @s rng matches 1 run particle flame ~-1 ~1 ~
execute if score @s rng matches 1 run particle flame ~-1 ~1 ~1
execute if score @s rng matches 1 run particle flame ~ ~1 ~1

execute if score @s rng matches 1 run particle flame ~2 ~1 ~
execute if score @s rng matches 1 run particle flame ~-2 ~1 ~
execute if score @s rng matches 1 run particle flame ~ ~1 ~2
execute if score @s rng matches 1 run particle flame ~ ~1 ~-2

execute if score @s rng matches 1 run particle flame ~1 ~2 ~1
execute if score @s rng matches 1 run particle flame ~1 ~2 ~
execute if score @s rng matches 1 run particle flame ~1 ~2 ~-1
execute if score @s rng matches 1 run particle flame ~ ~2 ~-1
execute if score @s rng matches 1 run particle flame ~-1 ~2 ~-1
execute if score @s rng matches 1 run particle flame ~-1 ~2 ~
execute if score @s rng matches 1 run particle flame ~-1 ~2 ~1
execute if score @s rng matches 1 run particle flame ~ ~2 ~1

execute if score @s rng matches 1 run particle flame ~2 ~2 ~
execute if score @s rng matches 1 run particle flame ~-2 ~2 ~
execute if score @s rng matches 1 run particle flame ~ ~2 ~2
execute if score @s rng matches 1 run particle flame ~ ~2 ~-2


advancement revoke @s only derp_items:dragonscale_leggings