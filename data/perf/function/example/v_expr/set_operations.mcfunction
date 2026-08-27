#perf:example/v_expr/set_operations

function marker_control:data/_get
data modify storage marker_control:io result.tick_func set value "perf:example/v_expr/main"
data modify storage marker_control:io result.perf_plates set value [\
	{entity_cnt:25},\
	{entity_cnt:50},\
	{entity_cnt:100}\
]
data modify storage marker_control:io result.perf_result set value []
function marker_control:data/_store
tag @s add entity_ticked
tag @s add perf_next_test