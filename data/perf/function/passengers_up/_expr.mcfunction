#perf:passengers_up/_expr
# 开始性能实验
# 输出记录实体entity @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon marker 0 0 0 {Tags:["passengers_up","perf_v_test","result"],CustomName:'"passengers_up"'}
execute as @e[tag=result,limit=1] run function perf:passengers_up/set_operations