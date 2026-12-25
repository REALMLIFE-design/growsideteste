extends CanvasLayer
## Loja de Roupas - UI para comprar e equipar roupas.
##
## Conecta com ClothingSystem (autoload) e com o dinheiro do player.

@onready var painel: PanelContainer = $Painel
@onready var roupas_vbox: VBoxContainer = $Painel/VBoxContainer/ScrollContainer/RoupasVBox
@onready var dinheiro_label: Label = $Painel/VBoxContainer/DinheiroLabel
@onready var btn_equipar: Button = $Painel/VBoxContainer/Botoes/BtnEquipar
@onready var btn_comprar: Button = $Painel/VBoxContainer/Botoes/BtnComprar
@onready var btn_fechar: Button = $Painel/VBoxContainer/Botoes/BtnFechar
@onready var info_label: Label = $Painel/VBoxContainer/InfoLabel

var clothing_system: Node
var player_node: Node
var roupa_selecionada: String = ""
var botoes_roupas: Array = []


func _ready() -> void:
	painel.visible = false
	btn_fechar.pressed.connect(_fechar_loja)
	btn_equipar.pressed.connect(_equipar_selecionada)
	btn_comprar.pressed.connect(_comprar_selecionada)

	clothing_system = get_node_or_null("/root/ClothingSystem")
	if clothing_system == null:
		push_error("LojaRoupas: ClothingSystem nao encontrado como autoload!")

	_atualizar_player()
	_atualizar_dinheiro_label()


func esta_aberta() -> bool:
	return painel.visible


func _atualizar_player() -> void:
	var p = get_tree().get_first_node_in_group("Player")
	if p:
		player_node = p


func _atualizar_dinheiro_label() -> void:
	dinheiro_label.text = "Dinheiro: $" + str(_obter_dinheiro())


func _obter_dinheiro() -> int:
	if player_node and "money" in player_node:
		return int(player_node.money)
	return 0


func _gastar_dinheiro(quantia: int) -> void:
	if player_node and player_node.has_method("add_money"):
		player_node.add_money(-quantia)
	_atualizar_dinheiro_label()


func _abrir_loja() -> void:
	if clothing_system == null:
		return
	_atualizar_player()
	painel.visible = true
	_mostrar_catalogo()
	_atualizar_dinheiro_label()
	_estado_botoes()


func _fechar_loja() -> void:
	painel.visible = false
	roupa_selecionada = ""
	info_label.text = ""
	_estado_botoes()


func _mostrar_catalogo() -> void:
	for b in botoes_roupas:
		if is_instance_valid(b):
			b.queue_free()
	botoes_roupas.clear()

	if clothing_system == null:
		return
	var catalogo: Dictionary = clothing_system.get_catalogo()
	for roupa_id in catalogo.keys():
		var cat: Dictionary = catalogo[roupa_id]
		var tem: bool = clothing_system.tem_roupa(roupa_id)
		var equipado: bool = clothing_system.get_roupa_equipada(str(cat["tipo"])) == roupa_id

		var btn := Button.new()
		var status := ""
		if equipado:
			status = " [EQUIPADO]"
		elif tem:
			status = " [TEM]"

		btn.text = str(cat["nome"]) + " - $" + str(cat["preco"]) + status
		btn.pressed.connect(_selecionar_roupa.bind(roupa_id))
		roupas_vbox.add_child(btn)
		botoes_roupas.append(btn)


func _selecionar_roupa(roupa_id: String) -> void:
	roupa_selecionada = roupa_id
	if clothing_system == null:
		return
	var cat: Dictionary = clothing_system.get_catalogo().get(roupa_id, {})
	if cat.is_empty():
		return

	var tem: bool = clothing_system.tem_roupa(roupa_id)
	var equipado: bool = clothing_system.get_roupa_equipada(str(cat["tipo"])) == roupa_id

	var texto := str(cat["nome"]) + "\n"
	texto += str(cat["descricao"]) + "\n"
	texto += "Preco: $" + str(cat["preco"]) + "\n"
	if equipado:
		texto += "Status: EQUIPADO"
	elif tem:
		texto += "Status: COMPRADO (clique em Equipar)"
	else:
		texto += "Status: NAO COMPRADO"

	info_label.text = texto
	_estado_botoes()


func _estado_botoes() -> void:
	if clothing_system == null or roupa_selecionada == "":
		btn_equipar.disabled = true
		btn_comprar.disabled = true
		return

	var cat: Dictionary = clothing_system.get_catalogo().get(roupa_selecionada, {})
	if cat.is_empty():
		btn_equipar.disabled = true
		btn_comprar.disabled = true
		return
	var tem: bool = clothing_system.tem_roupa(roupa_selecionada)
	var equipado: bool = clothing_system.get_roupa_equipada(str(cat["tipo"])) == roupa_selecionada
	var dinheiro := _obter_dinheiro()

	btn_equipar.disabled = not tem or equipado
	btn_comprar.disabled = tem or dinheiro < int(cat["preco"])


func _equipar_selecionada() -> void:
	if clothing_system == null or roupa_selecionada == "":
		return
	if clothing_system.equipar_roupa(roupa_selecionada):
		_mostrar_catalogo()
		_selecionar_roupa(roupa_selecionada)
		_atualizar_dinheiro_label()


func _comprar_selecionada() -> void:
	if clothing_system == null or roupa_selecionada == "":
		return
	var cat: Dictionary = clothing_system.get_catalogo().get(roupa_selecionada, {})
	if cat.is_empty():
		return
	var preco: int = int(cat["preco"])
	var dinheiro := _obter_dinheiro()
	if dinheiro < preco:
		info_label.text = "Dinheiro insuficiente!"
		return

	var novo_dinheiro: int = clothing_system.comprar_roupa(roupa_selecionada, dinheiro)
	if novo_dinheiro >= 0 and novo_dinheiro != dinheiro:
		_gastar_dinheiro(preco)
		_atualizar_dinheiro_label()
		_mostrar_catalogo()
		_selecionar_roupa(roupa_selecionada)
		info_label.text = "Comprado: " + str(cat["nome"])
		_estado_botoes()
