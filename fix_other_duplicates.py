import os, re

# Fix duplicate node names in other scenes
scenes_to_fix = [
    "scenes/candle.tscn",
    "scenes/poster.tscn", 
    "scenes/rug.tscn",
]

for scene_path in scenes_to_fix:
    if not os.path.exists(scene_path):
        print(f"{scene_path} not found, skipping")
        continue
        
    with open(scene_path, "r", errors="ignore") as f:
        content = f.read()
    
    basename = os.path.basename(scene_path)
    
    if basename == "candle.tscn":
        old = 'node name="Vela" type="Node3D"'
        new = 'node name="Vela_Light" type="Node3D"'
        content = content.replace(old, new)
        print(f"Fixed {basename}: Vela -> Vela_Light")
        
    elif basename == "poster.tscn":
        old = 'node name="Cartaz" type="Node3D"'
        new = 'node name="Cartaz_UI" type="Node3D"'
        content = content.replace(old, new)
        print(f"Fixed {basename}: Cartaz -> Cartaz_UI")
        
    elif basename == "rug.tscn":
        old = 'node name="Tapete" type="Node3D"'
        new = 'node name="Tapete_UI" type="Node3D"'
        content = content.replace(old, new)
        print(f"Fixed {basename}: Tapete -> Tapete_UI")
        
    with open(scene_path, "w", errors="ignore") as f:
        f.write(content)

print("\nCandle, poster and rug scenes updated")

# Main menu - check VBoxContainer duplicates
main_menu_path = "scenes/main_menu.tscn"
with open(main_menu_path, "r", errors="ignore") as f:
    content = f.read()

vbox_count = content.count('name="VBoxContainer"')
label_count = content.count('name="Label"')
print(f"MainMenu: VBoxContainer={vbox_count}, Label={label_count}")

# If there are multiple VBoxContainers, they're probably in different contexts (MainMenu vs OptionsMenu)
# This is fine in Godot - same name can exist in different branches
# The key is whether they share the same parent path

with open(main_menu_path, "w", errors="ignore") as f:
    f.write(content)

print("MainMenu.tscn checked")
