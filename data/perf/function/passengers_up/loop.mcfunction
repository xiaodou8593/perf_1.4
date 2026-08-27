#perf:passengers_up/loop

# 在这里写测试命令
scoreboard players operation sstemp int = perf_loop int
execute store result entity @s Air short 1 run scoreboard players operation sstemp int %= 2 int

scoreboard players remove perf_loop int 1
execute if score perf_loop int matches 1.. run function perf:passengers_up/loop