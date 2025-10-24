extends Node

var boss_defeats_normal : Dictionary[String, bool] = {"B1B":false,"B2B":false,"B3B":false,"B1U":false,"B2U":false,"B3U":false}
var boss_defeats_hard : Dictionary[String, bool] = {"B1B":false,"B2B":false,"B3B":false,"B1U":false,"B2U":false,"B3U":false}
var boss_defeats_insane : Dictionary[String,bool] = {"B3B" : false, "B3U" : false}
var boss_defeats_nightmare : Dictionary[String,bool] = {"B3B" : false, "B3U" : true}

enum MODES {NORMAL, HARD, INSANE, NIGHTMARE}
var curr_mode : MODES = MODES.NORMAL
var curr_loop = 1
var hard_unlock = false
var insane_unlock = false
var nightmare_unlock = false
