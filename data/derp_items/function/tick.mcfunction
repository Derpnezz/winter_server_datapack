
# the bossbar count-up for the fate summoning
scoreboard players add #fate_summon_timer fate_summon_timer 1
execute store result bossbar coords value run scoreboard players get #fate_summon_timer fate_summon_timer
# when bossbar gets full, executing summoning
execute as @e[name="FATE SPAWN LOCATION",type=marker] at @s run function derp_items:fate/particles_beam
# matches number is the amount of ticks, use 18000 for 15 minutes, 6000 for 5 minutes
execute as @e[tag=armor_fate_stand,name="FATE SPAWN LOCATION",type=marker] if score #fate_summon_timer fate_summon_timer matches 6000 at @s run function derp_items:fate/armor_fate/item_summon
execute as @e[tag=weapon_fate_stand,name="FATE SPAWN LOCATION",type=marker] if score #fate_summon_timer fate_summon_timer matches 6000 at @s run function derp_items:fate/weapon_fate/item_summon
execute as @e[tag=support_fate_stand,name="FATE SPAWN LOCATION",type=marker] if score #fate_summon_timer fate_summon_timer matches 6000 at @s run function derp_items:fate/support_fate/item_summon
execute if score #fate_summon_timer fate_summon_timer matches ..101 run execute as @e[name="FATE SPAWN LOCATION",type=marker] at @s run fill ~-1 ~ ~-1 ~1 319 ~1 air


scoreboard players add @a chains_of_cerberus 1
scoreboard players add @a recall_timer 1
scoreboard players add @a tether_timer 1
scoreboard players add @a silencing_timer 1
execute store result score #time_of_day time_of_day run time query daytime


# ARMOR =====================================================================================

# juggernaut plate
execute as @a if items entity @s armor.chest netherite_chestplate[minecraft:custom_data={juggernaut_plate:1}] run effect give @s resistance 1 1 true
execute as @a if items entity @s armor.chest netherite_chestplate[minecraft:custom_data={juggernaut_plate:1}] run effect give @s slowness 1 1 true

# hermes' gift
execute as @a if items entity @s armor.feet netherite_boots[minecraft:custom_data={hermes_gift:1}] run effect give @s speed 1 3 true
execute as @a if items entity @s armor.feet netherite_boots[minecraft:custom_data={hermes_gift:1}] run effect clear @s slowness

# divine blessing
execute as @a if items entity @s armor.legs netherite_leggings[custom_data={divine_blessing:1}] run effect give @s regeneration 1

# serpentine guard
execute as @a if items entity @s weapon.* shield[custom_data={serpentine_guard:1}] run effect clear @s poison

# inferno helm
execute as @a at @s if items entity @s armor.head netherite_helmet[custom_data={inferno_helm:1}] if block ~ ~ ~ water run damage @s 0.3 drown
execute as @a if items entity @s armor.head netherite_helmet[custom_data={inferno_helm:1}] run effect give @s fire_resistance 1 0 true

# frostglide boots
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={frostglide_boots:1}] if block ~ ~-1 ~ frosted_ice run effect give @s speed 2 3 true
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={frostglide_boots:1}] if block ~ ~-1 ~ ice run effect give @s speed 2 3 true
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={frostglide_boots:1}] if block ~ ~-1 ~ blue_ice run effect give @s speed 2 3 true
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={frostglide_boots:1}] if block ~ ~-1 ~ packed_ice run effect give @s speed 2 3 true
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={frostglide_boots:1}] if block ~ ~ ~ lava run damage @s 3 in_fire
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={frostglide_boots:1}] if block ~ ~ ~ fire run damage @s 2.5 in_fire
#execute as @a at @s unless entity @s[nbt={Fire:-20s}] run damage @s 1 on_fire

# web woven greaves
execute as @a[nbt={Fire:-20s}] at @s if items entity @s armor.legs netherite_leggings[custom_data={web_woven_greaves:1}] run fill ~-1 ~-1 ~1 ~1 ~2 ~-1 air replace cobweb
execute as @a[nbt={Fire:-20s}] at @s if items entity @s armor.legs netherite_leggings[custom_data={web_woven_greaves:1}] if predicate derp_items:is_sneaking run effect give @s invisibility 1 0 true

# heartforged plate
scoreboard players set @a heartforged_plate -1
execute as @a at @s if items entity @s armor.chest netherite_chestplate[custom_data={heartforged_plate:1}] run execute at @a[distance=..10] run scoreboard players add @s heartforged_plate 1
execute as @a at @s if items entity @s armor.chest netherite_chestplate[custom_data={heartforged_plate:1}] if score @s heartforged_plate matches 2..3 run effect give @s health_boost 1 0 true
execute as @a at @s if items entity @s armor.chest netherite_chestplate[custom_data={heartforged_plate:1}] if score @s heartforged_plate matches 4..5 run effect give @s health_boost 1 1 true
execute as @a at @s if items entity @s armor.chest netherite_chestplate[custom_data={heartforged_plate:1}] if score @s heartforged_plate matches 6.. run effect give @s health_boost 1 2 true

# hexwalker treads
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={hexwalker_treads:1}] if entity @s[nbt={active_effects:[{id:"minecraft:blindness"}]}] run effect give @a[distance=0.01..10,sort=nearest,limit=1,nbt=!{Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{hexwalker_treads_immunity:1}}}]}] blindness 2 1
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={hexwalker_treads:1}] if entity @s[nbt={active_effects:[{id:"minecraft:darkness"}]}] run effect give @a[distance=0.01..10,sort=nearest,limit=1,nbt=!{Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{hexwalker_treads_immunity:1}}}]}] darkness 2 1
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={hexwalker_treads:1}] if entity @s[nbt={active_effects:[{id:"minecraft:glowing"}]}] run effect give @a[distance=0.01..10,sort=nearest,limit=1,nbt=!{Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{hexwalker_treads_immunity:1}}}]}] glowing 2 1
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={hexwalker_treads:1}] if entity @s[nbt={active_effects:[{id:"minecraft:hunger"}]}] run effect give @a[distance=0.01..10,sort=nearest,limit=1,nbt=!{Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{hexwalker_treads_immunity:1}}}]}] hunger 2 1
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={hexwalker_treads:1}] if entity @s[nbt={active_effects:[{id:"minecraft:levitation"}]}] run effect give @a[distance=0.01..10,sort=nearest,limit=1,nbt=!{Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{hexwalker_treads_immunity:1}}}]}] levitation 2 1
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={hexwalker_treads:1}] if entity @s[nbt={active_effects:[{id:"minecraft:mining_fatigue"}]}] run effect give @a[distance=0.01..10,sort=nearest,limit=1,nbt=!{Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{hexwalker_treads_immunity:1}}}]}] mining_fatigue 2 1
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={hexwalker_treads:1}] if entity @s[nbt={active_effects:[{id:"minecraft:nausea"}]}] run effect give @a[distance=0.01..10,sort=nearest,limit=1,nbt=!{Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{hexwalker_treads_immunity:1}}}]}] nausea 2 1
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={hexwalker_treads:1}] if entity @s[nbt={active_effects:[{id:"minecraft:poison"}]}] run effect give @a[distance=0.01..10,sort=nearest,limit=1,nbt=!{Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{hexwalker_treads_immunity:1}}}]}] poison 2 1
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={hexwalker_treads:1}] if entity @s[nbt={active_effects:[{id:"minecraft:slowness"}]}] run effect give @a[distance=0.01..10,sort=nearest,limit=1,nbt=!{Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{hexwalker_treads_immunity:1}}}]}] slowness 2 1
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={hexwalker_treads:1}] if entity @s[nbt={active_effects:[{id:"minecraft:weakness"}]}] run effect give @a[distance=0.01..10,sort=nearest,limit=1,nbt=!{Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{hexwalker_treads_immunity:1}}}]}] weakness 2 1
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={hexwalker_treads:1}] if entity @s[nbt={active_effects:[{id:"minecraft:wither"}]}] run effect give @a[distance=0.01..10,sort=nearest,limit=1,nbt=!{Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{hexwalker_treads_immunity:1}}}]}] wither 2 1
execute as @a at @s if items entity @s armor.feet netherite_boots[custom_data={hexwalker_treads:1}] if entity @s[nbt={active_effects:[{id:"minecraft:instant_damage"}]}] run effect give @a[distance=0.01..10,sort=nearest,limit=1,nbt=!{Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{hexwalker_treads_immunity:1}}}]}] instant_damage 2 1

# eye of the all knowing
execute as @a at @s if items entity @s armor.head netherite_helmet[custom_data={eye_of_the_all_knowing:1}] run effect give @e[distance=..25] glowing 1 0 true
#execute as @a at @s if items entity @s armor.head netherite_helmet[custom_data={eye_of_the_all_knowing:1}] run effect give @s glowing 1 0 true

# aegis of apollo
execute as @a at @s if items entity @s armor.head netherite_helmet[custom_data={aegis_of_apollo:1}] if score @s aegis_of_apollo matches 2400.. run scoreboard players set @s aegis_of_apollo 0
execute as @a at @s if items entity @s armor.head netherite_helmet[custom_data={aegis_of_apollo:1}] if score #time_of_day time_of_day < #daytime_12000 time_of_day if score @s aegis_of_apollo matches 0 run effect give @s absorption 120 2 true
execute as @a at @s if items entity @s armor.head netherite_helmet[custom_data={aegis_of_apollo:1}] if score #time_of_day time_of_day > #daytime_12000 time_of_day if score @s aegis_of_apollo matches 0 run effect give @s absorption 120 0 true
execute as @a at @s if items entity @s armor.head netherite_helmet[custom_data={aegis_of_apollo:1}] if score #time_of_day time_of_day < #daytime_12000 time_of_day run effect give @s health_boost 1 0 true
execute as @a at @s if score @s aegis_of_apollo matches ..2405 run scoreboard players add @s aegis_of_apollo 1

# artemis' moonveil
execute as @a at @s if items entity @s armor.legs netherite_leggings[custom_data={artemis_moonveil:1}] run effect give @s speed 1 1 true
execute as @a at @s if items entity @s armor.legs netherite_leggings[custom_data={artemis_moonveil:1}] run effect give @s jump_boost 1 1 true
#execute as @a[nbt={OnGround:0b},tag=artemis_moonveil] at @s if items entity @s armor.legs netherite_leggings[custom_data={artemis_moonveil:1}] if score @s sneak matches 1.. run summon creeper ^ ^ ^-.7 {ExplosionRadius:-2,ignited:1b,Fuse:0,Silent:1b}
execute as @a[nbt={OnGround:0b}] at @s if items entity @s armor.legs netherite_leggings[custom_data={artemis_moonveil:1}] if score @s sneak matches ..-1 run effect clear @s levitation
execute as @a[nbt={OnGround:1b}] at @s if items entity @s armor.legs netherite_leggings[custom_data={artemis_moonveil:1}] run scoreboard players reset @s sneak
execute as @a[nbt={OnGround:0b},tag=artemis_moonveil] at @s if items entity @s armor.legs netherite_leggings[custom_data={artemis_moonveil:1}] if block ~0.3 ~-1.3 ~0.3 air if block ~-0.3 ~-1.3 ~0.3 air if block ~-0.3 ~-1.3 ~-0.3 air if block ~0.3 ~-1.3 ~-0.3 air if score @s sneak matches 1.. run effect give @s levitation 1 75 true
execute as @a[nbt={OnGround:0b},tag=artemis_moonveil] at @s if items entity @s armor.legs netherite_leggings[custom_data={artemis_moonveil:1}] if block ~0.3 ~-1.3 ~0.3 air if block ~-0.3 ~-1.3 ~0.3 air if block ~-0.3 ~-1.3 ~-0.3 air if block ~0.3 ~-1.3 ~-0.3 air if score @s sneak matches 1.. run particle explosion ~ ~-0.5 ~ 0 0 0 1 1 normal
execute as @a[nbt={OnGround:0b},tag=artemis_moonveil] at @s if items entity @s armor.legs netherite_leggings[custom_data={artemis_moonveil:1}] if block ~0.3 ~-1.3 ~0.3 air if block ~-0.3 ~-1.3 ~0.3 air if block ~-0.3 ~-1.3 ~-0.3 air if block ~0.3 ~-1.3 ~-0.3 air if score @s sneak matches 1.. run playsound entity.ender_dragon.flap master @s ~ ~ ~ 1 1 1
execute as @a[nbt={OnGround:0b},tag=artemis_moonveil] at @s if items entity @s armor.legs netherite_leggings[custom_data={artemis_moonveil:1}] if score @s sneak matches 1.. run scoreboard players set @s sneak -10000000
execute as @a[nbt={OnGround:1b}] at @s if items entity @s armor.legs netherite_leggings[custom_data={artemis_moonveil:1}] run tag @s add artemis_moonveil
execute as @a[nbt={OnGround:0b},tag=artemis_moonveil] at @s if items entity @s armor.legs netherite_leggings[custom_data={artemis_moonveil:1}] if score @s sneak matches 1.. run tag @s remove artemis_moonveil

# reinforced ring mail
execute as @a at @s if items entity @s armor.chest chainmail_chestplate[custom_data={reinforced_ring_mail:1}] run effect give @s weakness 1 0 true

# sonar visor
execute as @a at @s if items entity @s armor.head netherite_helmet[custom_data={sonar_visor:1}] run effect give @s night_vision 2 0 true


# MISC =====================================================================================

# fire forged pickaxe
# the auto smelt custom enchantment allows for auto smelting
#execute as @a[nbt={SelectedItem:{id:"minecraft:netherite_pickaxe",components:{"minecraft:custom_data":{fire_forged_pickaxe:1}}}}] at @s run enchant @s fortune 3
execute as @a[nbt={SelectedItem:{id:"minecraft:netherite_pickaxe",components:{"minecraft:custom_data":{fire_forged_pickaxe:1}}}}] at @s run enchant @s derp_items:auto_smelt

# last ember of helios
execute as @e[type=fireball,tag=helios_fireball] at @s run summon small_fireball ~ ~ ~ {Motion:[0,-5,0]}
execute as @e[type=fireball,tag=helios_fireball,x=-1000000,dx=2000000,y=320,dy=100,z=-1000000,dz=2000000] at @s run kill @s

# swift shovel
execute as @a if items entity @s weapon netherite_shovel[custom_data={swift_shovel:1}] as @s at @s run effect give @s haste 1 1

# WEAPONS =====================================================================================

# obsur's deathnote
# this one is kinda cool, it checks if the offhand is empty
execute as @a if items entity @s weapon.mainhand netherite_sword[custom_data={"obscur's_deathnote":1}] unless items entity @s weapon.offhand * run effect give @s speed 1 0 true
execute as @a if items entity @s weapon.mainhand netherite_sword[custom_data={"obscur's_deathnote":1}] unless items entity @s weapon.offhand * run effect give @s strength 1 0 true
execute as @a if items entity @s weapon.mainhand netherite_sword[custom_data={"obscur's_deathnote":1}] unless items entity @s weapon.offhand * run effect clear @s slowness
execute as @a if items entity @s weapon.mainhand netherite_sword[custom_data={"obscur's_deathnote":1}] unless items entity @s weapon.offhand * run effect clear @s darkness

# clair l'aubaine
execute as @a if items entity @s weapon.mainhand netherite_sword[custom_data={clair_laubaine:1}] unless items entity @s weapon.offhand * run effect give @s regeneration 1 0 true
execute as @a if items entity @s weapon.mainhand netherite_sword[custom_data={clair_laubaine:1}] unless items entity @s weapon.offhand * at @s run effect give @a[distance=..15] glowing 1 0 true
execute as @a if items entity @s weapon.mainhand netherite_sword[custom_data={clair_laubaine:1}] unless items entity @s weapon.offhand * run effect give @s weakness 1 0 true

# tidecaller
execute as @a at @s if entity @s[nbt={SelectedItem:{id:"minecraft:trident",components:{"minecraft:custom_data":{tidecaller:1},"minecraft:enchantments":{"minecraft:channeling":1}}}}] run weather thunder 4s

# chains of cerberus
execute as @a at @s if score @s[tag=chains_of_cerberus] chains_of_cerberus matches 40 run attribute @s jump_strength base reset
execute as @a at @s if score @s[tag=chains_of_cerberus] chains_of_cerberus matches 40 run tag @s remove chains_of_cerberus

# phantom blade
execute as @a unless items entity @s weapon.mainhand netherite_sword[custom_data={phantom_blade:1}] run attribute @s scale base set 1

# twilight tribunal
execute as @a at @s if items entity @s weapon.mainhand netherite_sword[custom_data={twilight_tribunal:1}] unless score #time_of_day time_of_day < #daytime_12000 time_of_day run effect give @s health_boost 1 0 true
#execute as @a if items entity @s weapon.mainhand netherite_sword[custom_data={twilight_tribunal:1}] if score #time_of_day time_of_day > #daytime_12000 time_of_day run effect give @s health_boost 1 0 true

# trident of the abyss
execute as @a at @s if items entity @s weapon.mainhand trident[custom_data={trident_of_the_abyss:1}] if predicate derp_items:is_raining run function derp_items:on_trigger/trident_of_the_abyss
execute as @a at @s if items entity @s weapon.mainhand trident[custom_data={trident_of_the_abyss:1}] if block ~ ~ ~ water run function derp_items:on_trigger/trident_of_the_abyss
execute as @a at @s if items entity @s weapon.mainhand trident[custom_data={trident_of_the_abyss:1}] unless predicate derp_items:is_raining unless block ~ ~ ~ water run effect give @s slowness 1 1 true

# blades of duality
# flight form
execute as @a at @s if items entity @s weapon.mainhand scrape_pottery_sherd[custom_data={blades_of_duality:1,flight_form:1}] run effect give @s speed 1 1 true
execute as @a at @s if items entity @s weapon.mainhand scrape_pottery_sherd[custom_data={blades_of_duality:1,flight_form:1}] run effect give @s dolphins_grace 1 0 true
# fight form
execute as @a at @s if items entity @s weapon.mainhand scrape_pottery_sherd[custom_data={blades_of_duality:1,fight_form:1}] run effect give @s slowness 1 1 true

# terra's packcaller
execute as @e[type=wolf,tag=terra_wolf,nbt={Age:-1}] run data modify entity @s Owner set from entity @s UUID
kill @e[type=wolf,tag=terra_wolf,nbt={Age:-1}]


# rune shi =====================================================================================

# rune of demolition
execute as @e[type=creeper,tag=rune_of_demolition_explosion] at @s run particle angry_villager

# rune of recall
execute as @a[tag=recall_active] at @s run particle minecraft:squid_ink ~ ~ ~
execute as @e[type=marker,tag=recall_marker] at @s run particle minecraft:squid_ink ~ ~ ~
execute as @a[tag=recall_active] at @s if score @s recall_timer matches 200 run function derp_items:on_trigger/rune/recall_cleanup

# rune of tetther
execute as @a[tag=tethered] at @s if score @s tether_timer matches 100 run attribute @s jump_strength base reset
execute as @a[tag=tethered] at @s if score @s tether_timer matches 100 run tag @s remove tethered

# rune of silencing
execute as @a[tag=silencing_active] at @s run effect clear @e[distance=0.001..15]
execute as @a[tag=silencing_active] at @s run playsound block.candle.extinguish master @a[distance=..15]
execute as @a[tag=silencing_active] if score @s silencing_timer matches 300 run tag @s remove silencing_active