place feature end_island

# meteor explosion
summon tnt ~ ~-1 ~ {fuse:0}
summon tnt ~ ~-1 ~ {fuse:0}
summon tnt ~ ~ ~ {fuse:0}

summon area_effect_cloud ~ ~-2 ~

# use /random to generate the rng and then summon the item
execute store result score @s rng run random value 1..3
execute if score @s rng matches 1 run summon item ~ ~25 ~ {Item:{id:iron_sword,components:{custom_name:[{text:"Venomous Fang",italic:false,color:dark_green}],lore:[[{text:"Using the essence of an",italic:false,color:green}],[{text:"ancient snake, this dagger",italic:false,color:green}],[{text:"draws out poison to inflict",italic:false,color:green}],[{text:"the opponent.",italic:false,color:green}]],custom_data:{venomous_fang:1}}}}
execute if score @s rng matches 2 run summon item ~ ~25 ~ {Item:{id:netherite_chestplate,components:{custom_name:[{text:"Juggernaut Plate",italic:false,color:dark_gray}],lore:[[{text:"Some say that that in the old",italic:false,color:white}],[{text:"times, this was a ancestral chestplate",italic:false,color:white}],[{text:"worn by the knights of the land",italic:false,color:white}]],attribute_modifiers:[{type:knockback_resistance,amount:0.6,slot:chest,operation:add_value,id:"1753500893433"}],custom_data:{juggernaut_plate:1}}}}
execute if score @s rng matches 3 run summon item ~ ~25 ~ {Item:{id:mace,components:{custom_name:[{text:"Zeus' Agony",italic:false,color:gold}],lore:[[{text:"Blessed by Zeus himself, this",italic:false,color:yellow}],[{text:"weapon channels the power",italic:false,color:yellow}],[{text:"of the God of the Sky.",italic:false,color:yellow}],"",[{text:"While dealing damage:",italic:false,color:gray}],[{text:"+ 20% chance to summon",italic:false,color:dark_green}],[{text:"lightning on enemies",italic:false,color:dark_green}],"",[{text:"While held:",italic:false,color:gray}],[{text:"- Slower attack speed",italic:false,color:red}]],attribute_modifiers:[{type:attack_speed,amount:-3.6,slot:mainhand,operation:add_value,id:"1753546188927"}],custom_data:{zeus_agony:1},tooltip_display:{hidden_components:[attribute_modifiers]}}}}

# clean up
kill @e[name="FATE SPAWN LOCATION", type=minecraft:armor_stand]
bossbar remove coords