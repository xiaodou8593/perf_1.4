#perf:_stop
# 停止perf分析

data modify storage perf:io afk set value []
function perf:_break
kill @e[tag=perf_v_test]