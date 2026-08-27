#perf:if_function/_expr
# 开始性能实验
# 输出记录实体entity @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon marker 0 0 0 {Tags:["if_function","perf_v_test","result"],CustomName:'"if_function"'}
execute as @e[tag=result,limit=1] run function perf:if_function/set_operations