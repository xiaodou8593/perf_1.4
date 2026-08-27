#perf:ate_if_score/over
# perf:ate_if_score/main调用

data modify storage perf:class ate_if_score set from entity @s data.perf_result
scoreboard players set perf_v_test int 0
kill @s