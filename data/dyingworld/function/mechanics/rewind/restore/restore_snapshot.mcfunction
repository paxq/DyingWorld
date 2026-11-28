gamemode survival @s

# Save snapshot (Handled in respawn_cutscene)

# Set position (TODO: Implement block check below player, so that fall damage loops do not occur)
$data modify storage dyingworld:macro temp.players[{UUID:$(UUID)}].snapshot.pos_x set from storage dyingworld:macro temp.players[{UUID:$(UUID)}].snapshot.pos[0]
$data modify storage dyingworld:macro temp.players[{UUID:$(UUID)}].snapshot.pos_y set from storage dyingworld:macro temp.players[{UUID:$(UUID)}].snapshot.pos[1]
$data modify storage dyingworld:macro temp.players[{UUID:$(UUID)}].snapshot.pos_z set from storage dyingworld:macro temp.players[{UUID:$(UUID)}].snapshot.pos[2]
$data modify storage dyingworld:macro temp.players[{UUID:$(UUID)}].snapshot.rot_h set from storage dyingworld:macro temp.players[{UUID:$(UUID)}].snapshot.rot[0]
$data modify storage dyingworld:macro temp.players[{UUID:$(UUID)}].snapshot.rot_v set from storage dyingworld:macro temp.players[{UUID:$(UUID)}].snapshot.rot[1]
$execute as @s run function dyingworld:mechanics/rewind/restore/position with storage dyingworld:macro temp.players[{UUID:$(UUID)}].snapshot

# COMMENTED OUT CODE IS DEPRECATED UNTIL FURTHER NOTICE
# # Get UUID for buffer creation
# $function dyingworld:mechanics/rewind/uuid/create_simple_uuid with storage dyingworld:macro temp.players[{UUID:$(UUID)}]

# # Set inventory
# $data modify storage dyingworld:macro temp.players[{UUID:$(UUID)}].inv_loop_index set value 0
# $execute as @s run function dyingworld:mechanics/rewind/restore/iterate_inv with storage dyingworld:macro temp.players[{UUID:$(UUID)}]

# # Set equipment
# $execute as @s run function dyingworld:mechanics/rewind/restore/equipment with storage dyingworld:macro temp.players[{UUID:$(UUID)}]

# Force remove most recent snapshots (they are now futures that shouldnt exist)
$data modify storage dyingworld:data temp.snapshot set from storage dyingworld:data players[{UUID:$(UUID)}].snapshots[0]
$data modify storage dyingworld:data players[{UUID:$(UUID)}].snapshots set value []
$data modify storage dyingworld:data players[{UUID:$(UUID)}].snapshots append from storage dyingworld:data temp.snapshot
data remove storage dyingworld:data temp.snapshot

# Update health
execute store result storage dyingworld:macro result int 1 run compute entity @s float dyingworld:fibonacci
execute store result storage dyingworld:macro input int 1 run data get storage dyingworld:macro result
execute store result storage dyingworld:macro result int 1 run compute entity @s float dyingworld:sub_max_health
function dyingworld:mechanics/life/update_health with storage dyingworld:macro
# Allow player to die permanently
execute store result score #temp global run attribute @s minecraft:max_health get
execute if score #temp global matches ..1 run scoreboard players set @s can_revive -1

tellraw @s[scores={can_revive=1}] [{"color":"gray","text":"\nRewinding time takes a toll."},{"bold":true,"color":"red","text":"\nYour maximum health has been reduced.\n"}]
tellraw @s[scores={can_revive=-1}] [{"color":"gray","text":"\nThe clock shatters."},{"bold":true,"color":"red","text":"\nYou are no longer able to rewind time.\n"}]
execute at @s run playsound minecraft:item.totem.use master @s ~ ~ ~ 0.3