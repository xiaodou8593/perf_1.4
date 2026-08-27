#perf:if_function/loop

# 在这里写测试命令
execute if function perf:if_function/check run scoreboard players add perf_loop int 0

scoreboard players remove perf_loop int 1
execute if score perf_loop int matches 1.. run function perf:if_function/loop