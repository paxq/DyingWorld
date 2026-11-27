# Any general on-enter action
scoreboard players set @s cutscene_tick 0
scoreboard players set @s cutscene_wait 0

# TODO: Add buffer system
# append player uuid & cutscene path to buffer list +
# (in loop/controller) take first item from buffer list, +
#   run cutscene function
# (in cutscene function) summon clock & assign general tag (or player simple uuid if not buffer sys), +
#   then wait for clock to kill, then run restore functions

execute unless data storage dyingworld:macro cutscene run data modify storage dyingworld:macro cutscene set value []
$data modify storage dyingworld:macro cutscene append value {UUID:$(UUID), path:"dyingworld:cutscene/$(cutscene)"}