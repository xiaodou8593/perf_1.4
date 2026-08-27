#perf:_sys_print
# 输出系统测试开销

tellraw @a "--- perf sys result ---"
tellraw @a ["perf_sys_time: ", {"score":{"name":"perf_sys_time","objective":"int"}}]
scoreboard players set perf_temp int 0
scoreboard players operation perf_loop int = perf_sys_n int
execute if score perf_loop int matches 1.. run function perf:sys_print_loop