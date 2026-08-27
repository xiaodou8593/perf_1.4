#perf:sys_loop
# perf:_sys_pool调用

data modify storage perf:io sys_data append value {min:2147483647, max:0, avg:-1}

scoreboard players remove perf_loop int 1
execute if score perf_loop int matches 1.. run function perf:sys_loop