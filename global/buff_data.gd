extends Node

var BuffMap:Dictionary[int,String] = {
	
}
var BuffArray:Dictionary[String,bool] = {
	"ershiwugexiaoshi" = false,
	"shenmedounengzuodao" = false,
	"yiqiaobutong" = false,
	"nihenyongo" = false,
	"rangnifeiqilai" = false,
	"yilingzhihuo" = false,
	"heyiwei" = false,
	"songlijiusong" = false,
	"jiegou" = false,
	"jishiyu" = false,
	"zhendeikongzhi" = false,
	"sishengqikuo" = false,
	"hajimidepieshi_one" = false,
	"hajimidepieshi_two" = false,
	"hajimidepieshi_three" = false,
	"hajimidepieshi_four" = false,
	"hajimidepieshi_five" = false,
	"yidianjiutong" = false,
	"shengmingdeqidian" = false,
	"gongxi" = false,
	"yousheyoude_one" = false,
	"yousheyoude_two" = false,
	"ziyuzile" = false,
	"xianmu" = false,
	"jidu" = false,
	"pianyimeihaohuo" = false,
	"huobisanjia" = false,
	"moshujiqiao" = false,
	"rangwokankan" = false,
	"woxihuanni" = false,
	"chumenzaiwai" = false,
	"nibeibule" = false
	}

func _ready() -> void:
	var index:int = 0
	for key in BuffArray:
		BuffArray[key] = false
		BuffMap.set(index,key)
		index += 1
