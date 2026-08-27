#perf:passengers_up/set_operations
# perf:_new调用

function marker_control:data/_get
data modify storage marker_control:io result.tick_func set value "perf:passengers_up/main"
data modify storage marker_control:io result.perf_plates set value [\
	{psgers_cnt:10},\
	{psgers_cnt:20},\
	{psgers_cnt:30}\
]
data modify storage marker_control:io result.perf_result set value []
function marker_control:data/_store
tag @s add entity_ticked
tag @s add perf_next_test