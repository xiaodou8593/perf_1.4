#perf:ate_if_score/_expr
# 开始性能实验
# 输出记录实体entity @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon marker 0 0 0 {Tags:["ate_if_score","perf_v_test","result"],CustomName:'"ate_if_score"'}
execute as @e[tag=result,limit=1] run function perf:ate_if_score/set_operations