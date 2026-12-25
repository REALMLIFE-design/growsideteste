extends Node
## ClothingSystem - Sistema de roupas do Growside.
##
## Gerencia:
##  - Inventario de roupas compradas pelo player
##  - Roupas equipadas por tipo (camisa, calca, bacao, jaqueta, tenis)
##  - Anexar/desanexar pecas de roupa no player visualmente
##  - Salvar/carregar roupas no save do jogo
##
## Sinais:
##  roupa_comprada(roupa_id, preco)
##  roupa_equipada(roupa_id, tipo)
##  roupa_desequipada(roupa_id, tipo)
##  aparencia_alterada()

signal roupa_comprada(roupa_id: String, preco: int)
signal roupa_equipada(roupa_id: String, tipo: String)
signal roupa_desequipada(roupa_id: String, tipo: String)
signal aparencia_alterada()

# Catalogo de roupas disponiveis na loja
# roupa_id -> {caminho_tscn, tipo_roupa, preco, nome_exibicao, descricao, resistencia}
var catalogo_roupas := {
	"camisa_basica": {
		"caminho": "res://scenes/roupas/camisa_basica.tscn",
		"tipo": "camisa",
		"preco": 150,
		"nome": "Camisa Branca",
		"descricao": "Camisa basica branca para o dia a dia.",
		"resistencia": 0,
	},
	"camisa_ganzera": {
		"caminho": "res://scenes/roupas/camisa_ganzera.tscn",
		"tipo": "camisa",
		"preco": 350,
		"nome": "Camisa da Ganzera",
		"descricao": "Camisa vermelha da faccao. Respeito nas ruas.",
		"resistencia": 0,
	},
	"calca_jeans": {
		"caminho": "res://scenes/roupas/calca_jeans.tscn",
		"tipo": "calca",
		"preco": 200,
		"nome": "Calca Jeans",
		"descricao": "Calca jeans azul classica.",
		"resistencia": 0,
	},
	"calca_preta": {
		"caminho": "res://scenes/roupas/calca_preta.tscn",
		"tipo": "calca",
		"preco": 250,
		"nome": "Calca Preta",
		"descricao": "Calca preta para look mais sombrio.",
		"resistencia": 0,
	},
	"bacao_preto": {
		"caminho": "res://scenes/roupas/bacao_preto.tscn",
		"tipo": "bacão",
		"preco": 100,
		"nome": "Boné Preto",
		"descricao": "Bône preto simples.",
		"resistencia": 1,  # Boné oferece proteção leve contra projéteis
	},
	"jaqueta_couro": {
		"caminho": "res://scenes/roupas/jaqueta_couro.tscn",
		"tipo": "jaqueta",
		"preco": 600,
		"nome": "Jaqueta de Couro",
		"descricao": "Jaqueta de couro preta. Estilo pesado. +50% resistência a tiros.",
		"resistencia": 50,
	},
	"tenis_branco": {
		"caminho": "res://scenes/roupas/tenis_branco.tscn",
		"tipo": "tenis",
		"preco": 300,
		"nome": "Tênis Branco",
		"descricao": "Tênis branco classico.",
		"resistencia": 0,
	},
	# Novos itens
	"mascara_preta": {
		"caminho": "res://scenes/roupas/mascara_preta.tscn",
		"tipo": "mascara",
		"preco": 100,
		"nome": "Máscara Preta",
		"descricao": "Máscara preta para proteção facial.",
		"resistencia": 30,
	},
	"oleo_sol": {
		"caminho": "res://scenes/roupas/oleo_sol.tscn",
		"tipo": "oleo_sol",
		"preco": 250,
		"nome": "Óculos de Sol",
		"descricao": "Óculos de sol escuros. Estilo cyberpunk.",
		"resistencia": 10,
	},
	"relogio_digital": {
		"caminho": "res://scenes/roupas/relogio_digital.tscn",
		"tipo": "relogio",
		"preco": 350,
		"nome": "Relógio Digital",
		"descricao": "Relógio digital futurista. Sincroniza com o tempo do jogo.",
		"resistencia": 0,
	},
	"cabelo_liso": {
		"caminho": "res://scenes/roupas/cabelo_liso.tscn",
		"tipo": "cabelo",
		"preco": 400,
		"nome": "Cabelo Liso",
		"descricao": "Cabelo liso elegante. Estilo Connor.",
		"resistencia": 0,
	},
	"cabelo_curto": {
		"caminho": "res://scenes/roupas/cabelo_curto.tscn",
		"tipo": "cabelo",
		"preco": 300,
		"nome": "Cabelo Curto",
		"descricao": "Cabelo curto prático. Estilo Dylan.",
		"resistencia": 0,
	},
	"joker_jaqueta": {
		"caminho": "res://scenes/roupas/joker_jaqueta.tscn",
		"tipo": "jaqueta",
		"preco": 500,
		"nome": "Jaqueta Joker",
		"descricao": "Jaqueta roxa e roxa elétrica. Estilo palhaço caótico.",
		"resistencia": 40,
	},
	"connor_cabelo": {
		"caminho": "res://scenes/roupas/connor_cabelo.tscn",
		"tipo": "cabelo",
		"preco": 400,
		"nome": "Cabelo Connor",
		"descricao": "Cabelo longo epreso rabo de cavalo. Estilo detetive.",
		"resistencia": 0,
	},
	"levi_cabelo": {
		"caminho": "res://scenes/roupas/levi_cabelo.tscn",
		"tipo": "cabelo",
		"preco": 350,
		"nome": "Cabelo Levi",
		"descricao": "Cabelo curto e arrumado. Estilo tático limpo.",
		"resistencia": 0,
	},
	"dylan_cabelo": {
		"caminho": "res://scenes/roupas/dylan_cabelo.tscn",
		"tipo": "cabelo",
		"preco": 300,
		"nome": "Cabelo Dylan",
		"descricao": "Cabelo curto e texturizado. Estilo jovem urbano.",
		"resistencia": 0,
	},
}

# Roupas que o player ja comprou (roupa_id -> true)
var roupas_compradas: Dictionary = {}

# Roupas atualmente equipadas (tipo -> roupa_id)
var roupas_equipadas: Dictionary = {}

# Instancias de roupas anexadas ao player (tipo -> Node3D)
var roupas_anexadas: Dictionary = {}

# Referencia ao player
var player_node: Node3D = null
var player_mesh: MeshInstance3D = null  # mesh original do player (para esconder/mostrar)

func _ready() -> void:
	call_deferred("_encontrar_player")
	_carregar_roupas_do_save()

func _encontrar_player() -> void:
	var p := get_tree().get_first_node_in_group("Player")
	if p and p is Node3D:
		player_node = p
		# procura o mesh do player para esconder quando equipar roupa por cima
		player_mesh = _achar_mesh_no_player(p)
		_equipar_roupas_salvas()

func _achar_mesh_no_player(no: Node) -> MeshInstance3D:
	if no is MeshInstance3D:
		return no
	for c in no.get_children():
		var r := _achar_mesh_no_player(c)
		if r:
			return r
	return null

## Retorna o catalogo completo para a UI da loja
func get_catalogo() -> Dictionary:
	return catalogo_roupas.duplicate()

## Verifica se uma roupa ja foi comprada
func tem_roupa(roupa_id: String) -> bool:
	return roupas_compradas.has(roupa_id)

## Verifica se uma roupa pode ser comprada (dinheiro suficiente e nao tem ainda)
func pode_comprar(roupa_id: String, dinheiro: int) -> bool:
	if roupas_compradas.has(roupa_id):
		return false
	var cat: Dictionary = catalogo_roupas.get(roupa_id, {})
	if cat.is_empty():
		return false
	return dinheiro >= int(cat["preco"])

## Compra uma roupa
func comprar_roupa(roupa_id: String, dinheiro_atual: int) -> int:
	var cat: Dictionary = catalogo_roupas.get(roupa_id, {})
	if cat.is_empty():
		push_error("ClothingSystem: roupa nao encontrada no catalogo: " + roupa_id)
		return dinheiro_atual
	if roupas_compradas.has(roupa_id):
		push_error("ClothingSystem: ja possui esta roupa: " + roupa_id)
		return dinheiro_atual
	var preco: int = int(cat["preco"])
	if dinheiro_atual < preco:
		push_error("ClothingSystem: dinheiro insuficiente para: " + roupa_id)
		return dinheiro_atual
	
	roupas_compradas[roupa_id] = true
	var novo_dinheiro: int = dinheiro_atual - preco
	_salvar_roupas()
	emit_signal("roupa_comprada", roupa_id, preco)
	return novo_dinheiro

## Equipa uma roupa (desequipa a anterior do mesmo tipo)
func equipar_roupa(roupa_id: String) -> bool:
	if not roupas_compradas.has(roupa_id):
		push_error("ClothingSystem: nao pode equipar roupa nao comprada: " + roupa_id)
		return false
	
	var cat: Dictionary = catalogo_roupas.get(roupa_id, {})
	if cat.is_empty():
		return false
	
	var tipo: String = str(cat["tipo"])
	
	# desequipa a roupa anterior deste tipo, se houver
	var anterior: String = str(roupas_equipadas.get(tipo, ""))
	if anterior != "" and anterior != roupa_id:
		desequipar_roupa(tipo)
	
	# equipa a nova
	roupas_equipadas[tipo] = roupa_id
	_anexar_roupa_ao_player(roupa_id, cat)
	_salvar_roupas()
	emit_signal("roupa_equipada", roupa_id, tipo)
	emit_signal("aparencia_alterada")
	return true

## Desequipa uma roupa por tipo
func desequipar_roupa(tipo: String) -> bool:
	var roupa_id: String = str(roupas_equipadas.get(tipo, ""))
	if roupa_id == "":
		return false
	
	_desanexar_roupa_do_player(tipo)
	roupas_equipadas.erase(tipo)
	_salvar_roupas()
	emit_signal("roupa_desequipada", roupa_id, tipo)
	emit_signal("aparencia_alterada")
	return true

## Retorna qual roupa esta equipada em um tipo
func get_roupa_equipada(tipo: String) -> String:
	return roupas_equipadas.get(tipo, "")

## Verifica se um tipo tem algo equipado
func tem_equipado(tipo: String) -> bool:
	return roupas_equipadas.has(tipo)

## Anexa uma instancia de roupa ao player
func _anexar_roupa_ao_player(roupa_id: String, cat: Dictionary) -> void:
	if player_node == null:
		return
	
	var caminho: String = str(cat["caminho"])
	var packed: PackedScene = load(caminho) as PackedScene
	if packed == null:
		push_error("ClothingSystem: nao carregou cena da roupa: " + caminho)
		return
	
	var inst: Node = packed.instantiate()
	if inst is Node3D:
		inst.name = "roupa_" + roupa_id
		player_node.add_child(inst)
		inst.global_position = player_node.global_position + Vector3(0, 0, 0)
		inst.rotation = player_node.rotation
		roupas_anexadas[str(cat["tipo"])] = inst

## Desanexa a roupa de um tipo do player
func _desanexar_roupa_do_player(tipo: String) -> void:
	var inst = roupas_anexadas.get(tipo)
	if inst and is_instance_valid(inst):
		inst.queue_free()
	roupas_anexadas.erase(tipo)

## Equipa todas as roupas salvas ao iniciar o jogo
func _equipar_roupas_salvas() -> void:
	var ordem := ["calca", "camisa", "jaqueta", "bacão", "tenis", "mascara", "oleo_sol", "relogio", "cabelo"]
	for tipo in ordem:
		var roupa_id: String = str(roupas_equipadas.get(tipo, ""))
		if roupa_id != "" and roupas_compradas.has(roupa_id):
			var cat: Dictionary = catalogo_roupas.get(roupa_id, {})
			if not cat.is_empty():
				_anexar_roupa_ao_player(roupa_id, cat)

## Atualiza a referencia do player (chamado se o player respawnar)
func set_player(player: Node3D) -> void:
	player_node = player
	player_mesh = _achar_mesh_no_player(player)
	# remove roupas antigas anexadas
	for tipo in roupas_anexadas.keys():
		_desanexar_roupa_do_player(tipo)
	roupas_anexadas = {}
	_equipar_roupas_salvas()

## --- Save/Load ---

const SAVE_ROUPAS := "user://roupas.json"

func _salvar_roupas() -> void:
	var data := {
		"compradas": roupas_compradas,
		"equipadas": roupas_equipadas,
	}
	var arquivo := FileAccess.open(SAVE_ROUPAS, FileAccess.WRITE)
	if arquivo == null:
		push_error("ClothingSystem: falha ao salvar roupas: " + str(FileAccess.get_open_error()))
		return
	arquivo.store_string(JSON.stringify(data))
	arquivo.close()

func _carregar_roupas_do_save() -> void:
	if not FileAccess.file_exists(SAVE_ROUPAS):
		return
	var arquivo := FileAccess.open(SAVE_ROUPAS, FileAccess.READ)
	if arquivo == null:
		return
	var dados = JSON.parse_string(arquivo.get_as_text())
	arquivo.close()
	if dados is Dictionary:
		if dados.has("compradas") and dados["compradas"] is Dictionary:
			roupas_compradas = dados["compradas"]
		if dados.has("equipadas") and dados["equipadas"] is Dictionary:
			roupas_equipadas = dados["equipadas"]
