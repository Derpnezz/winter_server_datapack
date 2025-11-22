say Datapack successfully loaded! 
# say Contributors: Nathan, Sean, Gabriel

#execute unless entity "8fd3bf98-507d-4afd-b26a-93c2cdf6ad56" run summon item_display ~ ~5 ~ {UUID:[I;-1881948264,1350388477,-1301638206,-839471786]}
#scoreboard players set "8fd3bf98-507d-4afd-b26a-93c2cdf6ad56" time_of_day 12000

# create the scoreboards to store the coordinates of the fate spawn location
scoreboard objectives add posX dummy posX
scoreboard objectives add posY dummy posY
scoreboard objectives add posZ dummy posZ
scoreboard objectives add fate_summon_timer dummy fate_summon_timer
scoreboard objectives add rng dummy rng
scoreboard objectives add time_of_day dummy time_of_day
scoreboard objectives add sneak minecraft.custom:minecraft.sneak_time
scoreboard objectives add raycast_dist dummy raycast_dist
scoreboard objectives add chains_of_cerberus dummy chains_of_cerberus
scoreboard objectives add heartforged_plate dummy heartforged_plate
scoreboard objectives add aegis_of_apollo dummy aegis_of_apollo
scoreboard players set #daytime_12000 time_of_day 12000
scoreboard objectives add recall_pair dummy recall_pair
scoreboard players add #pair_id recall_pair 1
scoreboard objectives add recall_timer dummy recall_timer
scoreboard objectives add tether_timer dummy tether_timer
scoreboard objectives add silencing_timer dummy silencing_timer
scoreboard objectives add can_consume_fate dummy
scoreboard players set #can_consume_fate can_consume_fate 1