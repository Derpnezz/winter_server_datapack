summon creeper ~ ~ ~ {Fuse:140,ExplosionRadius:6,ignited:1b,Invulnerable:1b,NoAI:1b,Silent:1b,Tags:["rune_of_demolition_explosion"],active_effects:[{id:invisibility,duration:140,show_particles:0b}]}

advancement revoke @s only derp_items:rune/demolition
execute unless entity @s[gamemode=creative] run function derp_items:give/misc/rune/demolition