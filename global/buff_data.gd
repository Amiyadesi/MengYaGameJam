extends Node

class_name buffdata

var BuffArray:Dictionary[String,bool] = {
	"yilingzhihuo" = false,
	"heyiwei" = false,
	"songlijiusong" = false,
	"jiegou" = false,
	"jishiyu" = false,
	"zhendeikongzhi" = false,
	"sishengqikuo" = false,
	"yidianjiutong" = false,
	"shengmingdeqidian" = false,
	"gongxi" = false,
	"hajimidepieshi_one" = false,
	"hajimidepieshi_two" = false,
	"hajimidepieshi_three" = false,
	"hajimidepieshi_four" = false,
	"hajimidepieshi_five" = false,
	"ziyuzile" = false,
	"yousheyoude_one" = false,
	"yousheyoude_two" = false,
	"xianmu" = false,
	"jidu" = false,
	"pianyimeihaohuo" = false,
	"huobisanjia" = false,
	"moshujiqiao" = false,
	"rangwokankan" = false,
	"woxihuanni" = false
	}

func init_buff():
	for key in BuffArray:
		BuffArray[key] = false
