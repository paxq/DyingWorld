execute store result score #temp global run data get entity @s Fire
execute store result score #temp2 global run data get entity @s OnGround

execute if score #temp global matches ..0 run execute if score #temp2 global matches 1 run function dyingworld:mechanics/rewind/store_data