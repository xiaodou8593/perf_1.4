#perf:v_template/_expr
# 开始性能实验
# 输出记录实体entity @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon marker 0 0 0 {Tags:["v_template","perf_v_test","result"],CustomName:'"v_template"'}
execute as @e[tag=result,limit=1] run function perf:v_template/set_operations