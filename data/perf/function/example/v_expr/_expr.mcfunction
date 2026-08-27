#perf:example/v_expr/_expr
# 开始性能实验
# 输出记录实体entity @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon marker 0 0 0 {Tags:["perf:example/v_expr","perf_v_test","result"],CustomName:'"perf:example/v_expr"'}
execute as @e[tag=result,limit=1] run function perf:example/v_expr/set_operations