summon armor_stand ~ ~3 ~ {CustomName:"1ab1ba3d-81f5-4f1c-913e-28945f965640",DisabledSlots:1b}
execute store result score @s rng run random value 1..2
execute if score @s rng matches 1 run summon item ~ ~20 ~ {Item:{id:iron_sword,components:{custom_name:[{text:"Venomous Fang",italic:false,color:dark_green}],lore:[[{text:"Using the essence of an",italic:false,color:green}],[{text:"ancient snake, this dagger",italic:false,color:green}],[{text:"draws out poison to inflict",italic:false,color:green}],[{text:"the opponent.",italic:false,color:green}]],custom_data:{venomous_fang:1}}}}
execute if score @s rng matches 2 run summon item ~ ~20 ~ {Item:{id:netherite_chestplate,components:{custom_name:[{text:"Juggernaut Plate",italic:false,color:dark_gray}],lore:[[{text:"Some say that that in the old",italic:false,color:white}],[{text:"times, this was a ancestral chestplate",italic:false,color:white}],[{text:"worn by the knights of the land",italic:false,color:white}]],attribute_modifiers:[{type:knockback_resistance,amount:0.6,slot:chest,operation:add_value,id:"1753500893433"}],custom_data:{juggernaut_plate:1}}}}

say 6 7


# clean up
kill @e[name="FATE SPAWN LOCATION", type=minecraft:armor_stand]
bossbar remove coords