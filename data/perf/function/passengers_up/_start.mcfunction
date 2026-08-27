#perf:passengers_up/_start
# 开始模板测试

# 设置为文件夹名
data modify storage perf:io testing set value "passengers_up"

# 设置测试环境(例如在这里设置实体数量)
kill @e[tag=perf_test]
scoreboard players set inp int 0
execute positioned 0 0 0 run function perf:_entities
summon item_display 0 0 0 {Tags:["perf_test"],CustomName:'"perf_test"'}
scoreboard players operation loop int = perf_psgers_cnt int
execute positioned 0 0 0 if score loop int matches 1.. summon item_display run function perf:passengers_up/psgers_loop
tag @e[tag=result] remove result
execute as @e[tag=perf_test,limit=1] on passengers run tag @s add result
tag @e[tag=result,limit=1] add test_as_entity

# 设置开始测试延后时间(防止上一步消耗过大使tps波动)
scoreboard players set perf_start int 10

# 设置测试次数(测试多少个tick)
scoreboard players set perf_cnt int 10

# 设置单次测试递归次数(值必须整除10000000)
scoreboard players set perf_n int 100000