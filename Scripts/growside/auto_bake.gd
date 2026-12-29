@tool
extends EditorScript

## Auto-bake do NavigationMesh do City Holder + salva a cena.
## Como usar no Godot:
## 1. Abra o projeto.
## 2. No painel FileSystem, clique com botão direito em
##    res://Scripts/growside/auto_bake.gd -> "Run" (ou abra e aperte Ctrl+Shift+X).
## 3. Aguarde a mensagem "BAKE OK" no Output.

func _run() -> void:
	var root := get_editor_interface().get_edited_scene_root()
	if root == null:
		push_error("Nenhuma cena aberta. Abra a Main.tscn primeiro.")
		return
	var city_holder := root.get_node_or_null("City Holder")
	if city_holder == null:
		push_error("City Holder (NavigationRegion3D) não encontrado na cena.")
		return
	if not (city_holder is NavigationRegion3D):
		push_error("City Holder não é NavigationRegion3D.")
		return
	print("Baking NavigationMesh...")
	city_holder.bake_navigation_mesh(true)
	# aguarda o bake terminar
	await city_holder.bake_finished
	var mesh: NavigationMesh = city_holder.navigation_mesh
	if mesh:
		print("NavMesh baked. Vertices: ", mesh.get_vertices().size())
	else:
		print("AVISO: navigation_mesh vazio após bake.")
	# salva a cena
	var err := get_editor_interface().save_scene()
	print("save_scene err: ", err)
	print("BAKE OK")
