#perf:sys_print_loop
# perf:_sys_print调用

execute store result score perf_min int run data get storage perf:io sys_data[0].min
execute store result score perf_max int run data get storage perf:io sys_data[0].max
execute store result score perf_avg int run data get storage perf:io sys_data[0].avg
scoreboard players operation perf_avg int -= perf_temp int

# 记分板开销(scb_add)单位转换：perf_scb_add = perf_avg*10000000//(scb_add.avg-base.avg)
scoreboard players operation perf_scb_add int = perf_avg int
execute store result score sstemp0 int run data get storage perf:class base.avg
execute store result score sstemp1 int run data get storage perf:class scb_add.avg
scoreboard players operation sstemp1 int -= sstemp0 int
scoreboard players operation perf_scb_add int /= sstemp1 int
scoreboard players operation perf_scb_add int *= 10000000 int
scoreboard players operation sstemp0 int = perf_avg int
scoreboard players operation sstemp0 int %= sstemp1 int
scoreboard players operation sstemp2 int = 10000000 int
scoreboard players operation sstemp2 int /= sstemp1 int
scoreboard players operation sstemp3 int = sstemp0 int
scoreboard players operation sstemp4 int = 10000 int
scoreboard players operation sstemp4 int %= sstemp1 int
scoreboard players operation sstemp0 int *= sstemp2 int
scoreboard players operation perf_scb_add int += sstemp0 int
scoreboard players operation sstemp3 int *= sstemp4 int
scoreboard players operation sstemp3 int /= sstemp1 int
scoreboard players operation perf_scb_add int += sstemp3 int

# 输出格式
scoreboard players operation sstemp0 int = perf_sys_n int
scoreboard players operation sstemp0 int -= perf_loop int

# 下次迭代要减去的基础数值
scoreboard players operation perf_avg int += perf_temp int
scoreboard players operation perf_temp int = perf_avg int

#tellraw @a ["rec_",{"score":{"name":"sstemp0","objective":"int"}},": {min:",{"score":{"name":"perf_min","objective":"int"}},", max:",{"score":{"name":"perf_max","objective":"int"}},", avg:",{"score":{"name":"perf_avg","objective":"int"}},", scb_add:",{"score":{"name":"perf_scb_add","objective":"int"}},"}"]
tellraw @a ["rec_",{"score":{"name":"sstemp0","objective":"int"}},": {min:",{"score":{"name":"perf_min","objective":"int"}},", max:",{"score":{"name":"perf_max","objective":"int"}},", avg:",{"score":{"name":"perf_avg","objective":"int"}},"}"]

data modify storage perf:io sys_data append from storage perf:io sys_data[0]
data remove storage perf:io sys_data[0]
scoreboard players remove perf_loop int 1
execute if score perf_loop int matches 1.. run function perf:sys_print_loop