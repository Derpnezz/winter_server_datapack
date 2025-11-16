execute as @e[dx=0] positioned ~-.99 ~-.99 ~-.99 if entity @s[dx=0] run function derp_items:on_trigger/rune/magnetism_cleaning
execute as @e[dx=0] positioned ~-.99 ~-.99 ~-.99 if entity @s[dx=0] run return fail
# ^ if fail, call clean up command and exit
execute as @s run function derp_items:on_trigger/rune/magnetism_particles