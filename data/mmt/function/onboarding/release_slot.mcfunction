$scoreboard players set #slot_$(id) mmt_slots 0
$data remove storage mmt:players p$(id)
$scoreboard players reset .Line1 mmt_p$(id)
$scoreboard players reset .Line2 mmt_p$(id)
$scoreboard players reset .Line3 mmt_p$(id)
$scoreboard players display name .PersonalTotal mmt_p$(id) [{"text":"Personal:       ","color":"aqua"},{"text":"$0.00","color":"green","bold":true}]
$scoreboard players reset .Header mmt_p$(id)
$scoreboard players reset .Spacer1 mmt_p$(id)
$scoreboard players reset .Spacer2 mmt_p$(id)
$scoreboard players reset .Goal mmt_p$(id)