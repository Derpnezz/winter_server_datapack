effect give @a[distance=..5] strength 30 1
effect give @a[distance=..5] resistance 30
playsound item.goat_horn.sound.6 master @a[distance=..20]

advancement revoke @s only derp_items:rune/rampage
execute unless entity @s[gamemode=creative] run function derp_items:give/misc/rune/rampage