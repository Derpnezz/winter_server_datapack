advancement revoke @s only derp_items:venomous_fang

# apply the poison
execute as @a if items entity @a weapon.mainhand iron_sword[custom_data={venomous_fang:1}] positioned ^ ^ ^3 as @e[nbt={HurtTime:10s}] at @s run effect give @s poison 2 2