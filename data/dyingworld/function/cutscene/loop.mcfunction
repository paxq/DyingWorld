# Take cutscene data from storage and run corrosponding function
$scoreboard players set @s[nbt={UUID:$(UUID)}] cutscene_wait 0
$execute as @s[nbt={UUID:$(UUID)}] run function $(path)