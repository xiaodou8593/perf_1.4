#perf:_sys_pool
# 创建系统开销池

scoreboard players set perf_sys_time int 0

data modify storage perf:io sys_data set value []
scoreboard players operation perf_loop int = perf_sys_n int
execute if score perf_loop int matches 1.. run function perf:sys_loop