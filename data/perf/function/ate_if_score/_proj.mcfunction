#perf:ate_if_score/_proj
# 投射数据模板到临时对象
# 输入storage perf:io input

execute store result score perf_entity_cnt int run data get storage perf:io input.entity_cnt
execute store result score perf_match_cnt int run data get storage perf:io input.match_cnt
data modify storage perf:io unmatch_set set from storage perf:io input.unmatch_set