import os

# Read the scene
with open("scenes/Player.tscn", "r", errors="ignore") as f:
    content = f.read()

# Fix duplicate node names - UI nodes under Weapon Icons
# The 3D weapons keep their names, UI icons get _UI suffix

old_names = [
    'Punch" type="TextureRect" parent="Camera Holder/RayCast3D/Camera3D/CanvasLayer/Weapon Icons"',
    'Knife" type="TextureRect" parent="Camera Holder/RayCast3D/Camera3D/CanvasLayer/Weapon Icons"',
    'Pistola Compacta" type="TextureRect" parent="Camera Holder/RayCast3D/Camera3D/CanvasLayer/Weapon Icons"',
    'Pistola" type="TextureRect" parent="Camera Holder/RayCast3D/Camera3D/CanvasLayer/Weapon Icons"',
    'Fuzil de Facção" type="TextureRect" parent="Camera Holder/RayCast3D/Camera3D/CanvasLayer/Weapon Icons"',
]

new_names = [
    'Punch_UI" type="TextureRect" parent="Camera Holder/RayCast3D/Camera3D/CanvasLayer/Weapon Icons"',
    'Knife_UI" type="TextureRect" parent="Camera Holder/RayCast3D/Camera3D/CanvasLayer/Weapon Icons"',
    'Pistola_Compacta_UI" type="TextureRect" parent="Camera Holder/RayCast3D/Camera3D/CanvasLayer/Weapon Icons"',
    'Pistola_UI" type="TextureRect" parent="Camera Holder/RayCast3D/Camera3D/CanvasLayer/Weapon Icons"',
    'Fuzil_de_Faccao_UI" type="TextureRect" parent="Camera Holder/RayCast3D/Camera3D/CanvasLayer/Weapon Icons"',
]

for old, new in zip(old_names, new_names):
    count = content.count(old)
    if count > 0:
        content = content.replace(old, new)
        print(f"Replaced {count} occurrence(s) of Punch/KNife/etc.")

# Write back
with open("scenes/Player.tscn", "w", errors="ignore") as f:
    f.write(content)

print("Player.tscn updated successfully")
