# Only check if currently in "campaign" mode and a stretch goal is set
execute unless data storage mmt:global data{goal_mode:"campaign"} run return 0
execute if data storage mmt:global data{stretch_goal:"Not Set"} run return 0
execute if data storage mmt:global data{stretch_goal:""} run return 0
execute if data storage mmt:global data{stretch_goal:" "} run return 0

# Parse group campaign goal -> #cg_val (whole dollars)
data modify storage mmt:temp num.raw set from storage mmt:global data.campaign_goal
function mmt:milestones/parse_dollar
scoreboard players operation #cg_val mmt_const = #parsed_num mmt_const
execute if score #cg_val mmt_const matches ..0 run return 0

# Convert group total cents into whole dollars -> #raised_dol
scoreboard players operation #raised_dol mmt_const = #group_cents mmt_const
scoreboard players operation #raised_dol mmt_const /= #100 mmt_const

# If raised dollars >= group campaign goal -> flip to stretch and refresh group goal line
execute if score #raised_dol mmt_const >= #cg_val mmt_const run data modify storage mmt:global data.goal_mode set value "stretch"
execute if score #raised_dol mmt_const >= #cg_val mmt_const run function mmt:admin/update_group_goal