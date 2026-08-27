#perf:ate_if_score/loop

# 在这里写测试命令
execute as @e if score @s test matches 1 run scoreboard players add @s test 0

scoreboard players remove perf_loop int 1
execute if score perf_loop int matches 1.. run function perf:ate_if_score/loop