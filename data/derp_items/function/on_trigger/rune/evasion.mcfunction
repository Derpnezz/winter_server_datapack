#effect give @s levitation 1 1 true
effect give @s speed 1 13 true
playsound entity.breeze.wind_burst master @a[distance=..5]

# clean up
advancement revoke @s only derp_items:rune/evasion
# timing issue  
#execute unless items entity @s hotbar.* danger_pottery_sherd[custom_data={evasion:1}] run function derp_items:give/rune/evasion
execute as @s at @s unless entity @s[gamemode=creative] run function derp_items:give/misc/rune/evasion