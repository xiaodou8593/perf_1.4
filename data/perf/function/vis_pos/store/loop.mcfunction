#perf:vis_pos/store/loop

# 在这里写测试命令
execute store result score y int run scoreboard players operation x int = perf_loop int
scoreboard players operation x int %= 100 int
execute store result score z int run scoreboard players operation y int /= 100 int
scoreboard players operation y int %= 100 int
scoreboard players operation z int /= 100 int
execute store result storage math:io xyz[0] double 0.01 run scoreboard players get x int
execute store result storage math:io xyz[1] double 0.01 run scoreboard players get y int
execute store result storage math:io xyz[2] double 0.01 run scoreboard players get z int
data modify entity @s Pos set from storage math:io xyz

scoreboard players remove perf_loop int 1
execute if score perf_loop int matches 1.. run function perf:vis_pos/store/loop