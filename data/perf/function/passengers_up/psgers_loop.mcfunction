#perf:passengers_up/psgers_loop

ride @s mount @e[tag=perf_test,limit=1]

scoreboard players remove loop int 1
execute if score loop int matches 1.. summon item_display run function perf:passengers_up/psgers_loop