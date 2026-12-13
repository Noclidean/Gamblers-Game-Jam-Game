extends Node

var money: int = 0
var range_multiplier = 1
var note_multiplier = 1
var score_multiplier = 1
var loss_multiplier = 1
var gain_multiplier = 1

var range_upgrade_level = 1
var note_upgrade_level = 1
var score_upgrade_level = 1
var energy_retention_upgrade_level = 1
var energy_gain_upgrade_level = 1

var first_level = false
var second_level = false
var third_level = false
var fourth_level = false
var fifth_level = false

const no_fail = false

var round = 1
var level: String = ""
var current_level_complete = false
