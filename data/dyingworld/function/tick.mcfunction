execute as @a unless score @s death_count matches -2147483648..2147483647 run scoreboard players set @s death_count 0
execute as @a unless score @s revives matches -2147483648..2147483647 run scoreboard players set @s revives 0

# Process Deaths
execute as @a unless score @s death_count = @s revives run function dyingworld:mechanics/life/process_death

# Revive Tick
scoreboard players remove @a[scores={revive_countdown=1..}] revive_countdown 1
execute as @a[scores={revive_countdown=0}] run function dyingworld:mechanics/rewind/restore/respawn_cutscene
execute as @a[scores={revive_countdown=0}] run scoreboard players set @s revive_countdown -1

# Tick Cutscenes
execute as @a[scores={in_cutscene=1, cutscene_wait=1}] run function dyingworld:cutscene/loop with storage dyingworld:macro cutscene[0]