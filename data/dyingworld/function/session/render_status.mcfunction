$bossbar set minecraft:session_status name [{"text":"Session $(status) in "}, {"text":"$(countdown)", "color":"gray"}, {"text":"s"}]
$bossbar set minecraft:session_status value $(countdown)

scoreboard players remove #session_countdown global 1
execute store result storage dyingworld:macro session.countdown int 1 run scoreboard players get #session_countdown global

execute unless score #session_countdown global matches ..1 run schedule function dyingworld:session/render_buffer 20t
execute if score #session_countdown global matches ..1 run execute if score #session_active global matches 1 run function dyingworld:session/start
execute if score #session_countdown global matches ..1 run execute if score #session_active global matches -1 run function dyingworld:session/end