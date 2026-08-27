#perf:_sys_rec
# 创建一个系统性能测试记录点

execute store result score perf_temp int run worldborder get
scoreboard players operation perf_temp int -= perf_sys_b int
execute store result score perf_min int run data get storage perf:io sys_data[0].min
execute store result score perf_max int run data get storage perf:io sys_data[0].max
execute store result score perf_avg int run data get storage perf:io sys_data[0].avg
execute store result storage perf:io sys_data[0].min int 1 run scoreboard players operation perf_min int < perf_temp int
execute store result storage perf:io sys_data[0].max int 1 run scoreboard players operation perf_max int > perf_temp int
execute if score perf_avg int matches -1 run scoreboard players operation perf_avg int = perf_temp int
scoreboard players operation perf_avg int += perf_temp int
execute store result storage perf:io sys_data[0].avg int 1 run scoreboard players operation perf_avg int /= 2 int
scoreboard players operation perf_temp int += perf_sys_b int
scoreboard players operation perf_sys_b int = perf_temp int

# 开销列表转动
data modify storage perf:io sys_data append from storage perf:io sys_data[0]
data remove storage perf:io sys_data[0]
scoreboard players add perf_sys_n int 1
worldborder set 10000001 0
worldborder set 50000001 40000
scoreboard players set perf_sys_b int 10000001