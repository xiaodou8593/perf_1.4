#perf:ate_if_score/_start
# 开始模板测试

# 设置为文件夹名
data modify storage perf:io testing set value "ate_if_score"

# 设置测试环境(例如在这里设置实体数量)
scoreboard players operation inp int = perf_entity_cnt int
execute positioned 0 0 0 run function perf:_entities
scoreboard objectives add test dummy
execute as @e run function perf:ate_scores/unmatch_set with storage perf:io {}
execute store result storage perf:io match_cnt int 1 run scoreboard players get perf_match_cnt int
function perf:ate_scores/macro_set with storage perf:io {}

# 设置开始测试延后时间(防止上一步消耗过大使tps波动)
scoreboard players set perf_start int 10

# 设置测试次数(测试多少个tick)
scoreboard players set perf_cnt int 10

# 设置单次测试递归次数(值必须整除10000000)
scoreboard players set perf_n int 100000