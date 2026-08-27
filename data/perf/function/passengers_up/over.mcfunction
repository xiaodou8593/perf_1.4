#perf:passengers_up/over
# perf:passengers_up/main调用

data modify storage perf:class passengers_up set from entity @s data.perf_result
scoreboard players set perf_v_test int 0
kill @s

execute as @e[tag=perf_test] on passengers run kill @s
kill @e[tag=perf_test]