#perf:vis_pos/execute/loop

# 在这里写测试命令
execute store result score y int run scoreboard players operation x int = perf_loop int
scoreboard players operation x int %= 100 int
execute store result score z int run scoreboard players operation y int /= 100 int
scoreboard players operation y int %= 100 int
scoreboard players operation z int /= 100 int
execute store result storage perf:io x double 0.01 run scoreboard players get x int
execute store result storage perf:io y double 0.01 run scoreboard players get y int
execute store result storage perf:io z double 0.01 run scoreboard players get z int
execute positioned 0.0 0.0 0.0 run function perf:vis_pos/execute/macro with storage perf:io {}

scoreboard players remove perf_loop int 1
execute if score perf_loop int matches 1.. run function perf:vis_pos/execute/loop