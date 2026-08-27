#perf:ate_if_score/set_operations
# perf:_new调用

function marker_control:data/_get
data modify storage marker_control:io result.tick_func set value "perf:ate_if_score/main"
data modify storage marker_control:io result.perf_plates set value [\
	{entity_cnt:100, match_cnt:10, unmatch_set:"reset @s test"},\
	{entity_cnt:200, match_cnt:10, unmatch_set:"reset @s test"},\
	{entity_cnt:300, match_cnt:10, unmatch_set:"reset @s test"},\
	{entity_cnt:400, match_cnt:10, unmatch_set:"reset @s test"},\
	{entity_cnt:500, match_cnt:10, unmatch_set:"reset @s test"},\
	{entity_cnt:100, match_cnt:10, unmatch_set:"set @s test 0"},\
	{entity_cnt:200, match_cnt:10, unmatch_set:"set @s test 0"},\
	{entity_cnt:300, match_cnt:10, unmatch_set:"set @s test 0"},\
	{entity_cnt:400, match_cnt:10, unmatch_set:"set @s test 0"},\
	{entity_cnt:500, match_cnt:10, unmatch_set:"set @s test 0"}\
]
data modify storage marker_control:io result.perf_result set value []
function marker_control:data/_store
tag @s add entity_ticked
tag @s add perf_next_test