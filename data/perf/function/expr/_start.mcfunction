#perf:expr/_start
# 安排性能测试任务

data modify storage perf:io afk prepend value "powerload"
function perf:if_function/_expr