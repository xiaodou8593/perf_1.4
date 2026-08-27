#perf:if_function/set_operations
# perf:_new调用

function marker_control:data/_get
data modify storage marker_control:io result.tick_func set value "perf:if_function/main"
data modify storage marker_control:io result.perf_plates set value [\
	{return_val:0},\
	{return_val:1}\
]
data modify storage marker_control:io result.perf_result set value []
function marker_control:data/_store
tag @s add entity_ticked
tag @s add perf_next_test