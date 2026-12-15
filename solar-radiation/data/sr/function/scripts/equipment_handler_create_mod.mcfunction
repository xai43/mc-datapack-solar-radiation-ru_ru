scoreboard players set @s sr_damage_equipment 0
scoreboard players set @s sr_air 0
execute if score $is_day sr_boolean matches 1 run scoreboard players set @s sr_damage_equipment 1

execute if items entity @s armor.chest create:copper_backtank store result score @s sr_air run data get entity @s equipment.chest.components."create:banktank_air"
execute if items entity @s armor.chest create:netherite_backtank store result score @s sr_air run data get entity @s equipment.chest.components."create:banktank_air"

execute if score $is_day sr_boolean matches 1 if predicate sr:equipment/full_create_diving if score @s sr_air matches 1.. run scoreboard players remove @s sr_air 1
execute if score $is_day sr_boolean matches 1 if predicate sr:equipment/full_create_diving if score @s sr_air matches 0.. store result storage sr:temp backtank.air int 1 run scoreboard players get @s sr_air
execute if score $is_day sr_boolean matches 1 if predicate sr:equipment/full_create_diving if score @s sr_air matches 0.. run function sr:scripts/set_air with storage sr:temp backtank

tag @s remove sr_has_equipment
execute if predicate sr:equipment/full_create_diving if score @s sr_air matches 1.. run tag @s add sr_has_equipment
