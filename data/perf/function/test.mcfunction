#perf:test

tellraw @a "--- perf table ---"
data modify storage perf:io test set value '["",{"text":"■","color":"#66ccff"},{"text":"■","color":"#66ccff"},"|"]'
tellraw @a {"nbt":"test","storage":"perf:io","interpret":true}
data modify storage perf:io test set value '["",{"text":"■","color":"#66ccff"},{"text":"■","color":"#66ccff"},"|"]'
tellraw @a {"nbt":"test","storage":"perf:io","interpret":true}
tellraw @a "------------------------------"