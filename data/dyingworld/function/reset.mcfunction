execute as @a run attribute @s minecraft:max_health base reset

scoreboard players reset * global
scoreboard players reset * loop
scoreboard players set * death_count 0
scoreboard players set * heal_count 0
scoreboard players set * revives 0
scoreboard players set * can_revive 1
scoreboard players reset * revive_countdown
scoreboard players reset * cutscene_tick
scoreboard players reset * cutscene_wait
scoreboard players set * in_cutscene 0

schedule clear dyingworld:session/timer
bossbar remove minecraft:session_status

# TODO: Clear snapshot storage
data remove storage dyingworld:data players
data remove storage dyingworld:macro cutscene