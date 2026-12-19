# Only check if currently in "campaign" mode and a stretch goal is set
$execute unless data storage mmt:players p$(id){goal_mode:"campaign"} run return 0
$execute if data storage mmt:players p$(id){stretch_goal:"Not Set"} run return 0
$execute if data storage mmt:players p$(id){stretch_goal:""} run return 0
$execute if data storage mmt:players p$(id){stretch_goal:" "} run return 0

# Parse campaign goal -> #cg_val (whole dollars)
$data modify storage mmt:temp num.raw set from storage mmt:players p$(id).campaign_goal
function mmt:milestones/parse_dollar
scoreboard players operation #cg_val mmt_const = #parsed_num mmt_const
execute if score #cg_val mmt_const matches ..0 run return 0

# Read player's total cents from storage and convert to whole dollars -> #raised_dol
$execute store result score #raised_dol mmt_const run data get storage mmt:players p$(id).cents
scoreboard players operation #raised_dol mmt_const /= #100 mmt_const

# If raised dollars >= campaign goal -> flip to stretch and refresh goal line
$execute if score #raised_dol mmt_const >= #cg_val mmt_const run data modify storage mmt:players p$(id).goal_mode set value "stretch"
$execute if score #raised_dol mmt_const >= #cg_val mmt_const run function mmt:boards/update_personal_goal {id:$(id)}
execute if score #raised_dol mmt_const >= #cg_val mmt_const if score #is_group_mode mmt_const matches 0 run function mmt:boards/mirror_solo_to_global