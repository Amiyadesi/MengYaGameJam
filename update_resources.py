import json
import os

# 1. 根据result.json更新所有卡牌资源
with open('result1.json', 'r', encoding='utf-8') as f:
    cards = json.load(f)

card_count = 0
for card in cards:
    card_id = card['id']
    file_path = f"resources/card_resourse/{card_id}.tres"
    
    card_name = card['name(卡牌名)']
    cost = card['cost']
    quality_idx = card['quality']
    
    # attribute_type现在是int，需要映射
    attribute_map = {
        "点": 0,
        "线": 1,
        "三角形": 2,
        "四边形": 3,
        "环": 4
    }
    attribute_type = card['elements']
    attribute_type_idx = attribute_map.get(attribute_type, 0)
    
    description = card['special']
    is_consume = 'true' if card['consume_true'] == '√' else 'false'
    limit = card.get('limit(回合数)', 0) or 0  # 如果为null则设为0
    
    new_content = f"""[gd_resource type=\"Resource\" script_class=\"CardResource\" format=3 uid=\"uid://d2xxl773780h8\"]

[ext_resource type=\"Texture2D\" path=\"res://assets/textures/card_picture/{card_id}.png\" id=\"1_card_image\"]
[ext_resource type=\"Script\" uid=\"uid://06fc3tr82g3l\" path=\"res://resources/card_resource.gd\" id=\"1_owrbs\"]
[ext_resource type=\"Script\" path=\"res://resources/card_effect/{card_id}.gd\" id=\"3_effect\"]

[resource]
script = ExtResource(\"1_owrbs\")
id = {card_id}
name = \"{card_name}\"
cost = {cost}
image = ExtResource(\"1_card_image\")
limit = {limit}
description = \"{description}\"
attribute_type = {attribute_type_idx}
quality = {quality_idx}
is_consume = {is_consume}
effect_script = ExtResource(\"3_effect\")
        metadata/_custom_type_script = \"uid://06fc3tr82g3l\"
        """
    
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(new_content)
    
    card_count += 1

print(f"Updated {card_count} card resources (1-59)")

# 2. 根据result (1).json创建所有buff资源（0-32）
with open('result (1).json', 'r', encoding='utf-8') as f:
    buffs = json.load(f)

# 确保buff目录存在
os.makedirs("resources/buff", exist_ok=True)

buff_count = 0
for buff in buffs:
    buff_id = buff['buff_id']
    file_path = f"resources/buff/{buff_id}.tres"
    
    buff_name = buff['name']
    description = buff['special']
    
    new_content = f"""[gd_resource type="Resource" script_class="BuffResource" format=3]

[ext_resource type="Texture2D" path="res://assets/textures/dissolve_tex/1.png" id="1_icon"]
[ext_resource type="Script" path="res://resources/buff_resource.gd" id="1_owrbs"]

[resource]
script = ExtResource("1_owrbs")
id = {buff_id}
is_static = false
name = "{buff_name}"
description = "{description}"
buff_icon = ExtResource("1_icon")
effect = 0
"""
    
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(new_content)
    
    buff_count += 1

print(f"Created {buff_count} buff resources (0-32)")
