# tick freeze
scoreboard players set #session_active global 1

bossbar add session_status "Session Starting in 120s"
bossbar set minecraft:session_status color green
bossbar set minecraft:session_status max 120
bossbar set minecraft:session_status style notched_12
bossbar set minecraft:session_status visible true
bossbar set minecraft:session_status players @a

scoreboard players set #session_countdown global 120
execute store result storage dyingworld:macro session.countdown int 1 run scoreboard players get #session_countdown global
data modify storage dyingworld:macro session.status set value "Starting"

function dyingworld:session/render_status with storage dyingworld:macro session

function dyingworld:session/session_settings