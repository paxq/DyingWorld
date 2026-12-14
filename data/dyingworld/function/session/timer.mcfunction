schedule function dyingworld:session/timer 20t

scoreboard players add #global_timer global 1

# Store/trim player data
execute as @a[scores={in_cutscene=..0}] run function dyingworld:mechanics/rewind/check_store_conditions
execute as @a[scores={in_cutscene=..0}] run function dyingworld:mechanics/rewind/trim_data

# Session Messages
execute if score #global_timer global matches 1 run tellraw @a [{"text":"[Session]", "color":"yellow"}, {"text":" Session has started!"}]
execute if score #global_timer global matches 3600 run tellraw @a [{"text":"[Session]", "color":"yellow"}, {"text":" 1 hour remains."}]
execute if score #global_timer global matches 5400 run tellraw @a [{"text":"[Session]", "color":"yellow"}, {"text":" 30 minutes remain."}]
execute if score #global_timer global matches 6400 run tellraw @a [{"text":"[Session]", "color":"yellow"}, {"text":" 15 minutes remain."}]
execute if score #global_timer global matches 6900 run tellraw @a [{"text":"[Session]", "color":"yellow"}, {"text":" 5 minutes until session ends."}]

execute if score #global_timer global matches 7080 run scoreboard players set #session_countdown global 120
execute if score #global_timer global matches 7080 run data modify storage dyingworld:macro session set value {"status":"Ending", "countdown":120}
execute if score #global_timer global matches 7080 run function dyingworld:session/render_status with storage dyingworld:macro session
execute if score #global_timer global matches 7080 run bossbar set minecraft:session_status visible true

execute if score #global_timer global matches 7199 run scoreboard players set #session_active global -1