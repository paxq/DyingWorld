# TODO: Make animation
execute if score @s cutscene_tick matches 0 run execute at @s run playsound minecraft:block.bell.use master @s ~ ~ ~ 2.0
execute if score @s cutscene_tick matches 0 run execute in minecraft:overworld run tp @s 50.5 316 -0.5 0 0
execute if score @s cutscene_tick matches 0 run execute positioned 50.5 317 0.5 rotated 180 0 run function dyingworldani:rewind_clock/summon {args: {}}
execute if score @s cutscene_tick matches 0 run execute as @e[tag=dyingworldani.rewind_clock.root] run function dyingworldani:rewind_clock/animations/rewind_4/play

# Loop cutscene
execute unless score @s cutscene_tick matches 1.. run scoreboard players add @s cutscene_tick 1
scoreboard players set @s cutscene_wait 1

# End cutscene
execute unless entity @e[tag=dyingworldani.rewind_clock.root] run function dyingworld:cutscene/exit
execute unless entity @e[tag=dyingworldani.rewind_clock.root] run function dyingworld:mechanics/rewind/restore/start