extends CanvasLayer
## Barbearia - UI para cortes de cabelo e acessorios (mascara, oculos, relogio).
##
## Conecta com ClothingSystem (autoload) e permite comprar e equipar
## itens de visual do player.

const TIPOS_ATENDIDOS := ["cabelo", "mascara", "oleo_sol", "relogio"]

@onready var painel: PanelContainer = $Painel
@onready var cabelos_vbox: VBoxContainer = $Painel/VBoxContainer/ScrollContainer/CabelosVBox
@onready var dinheiro_label: Label = $Painel/VBoxContainer/DinheiroLabel
@onready var btn_equipar: Button = $Painel/VBoxContainer/Botoes/BtnEquipar
@onready var btn_comprar: Button = $Painel/VBoxContainer/Botoes/BtnComprar
@onready var btn_fechar: Button = $Painel/VBoxContainer/Botoes/BtnFechar
@onready var info_label: Label = $Painel/VBoxContainer/InfoLabel

var clothing_system: Node
var player_node: Node
var corte_selecionado: String = ""
var botoes_cortes: Array = []

signal corte_aplicado(corte_id: String, preco: int)
signal aparencia_alterada()


func _ready() -> void:
	painel.visible = false
	btn_fechar.pressed.connect(_fechar_barbearia)
	btn_equipar.pressed.connect(_equipar_corte)
	btn_comprar.pressed.connect(_comprar_corte)

	clothing_system = get_node_or_null("/root/ClothingSystem")
	if clothing_system == null:
		push_error("Barbearia: ClothingSystem nao encontrado como autoload!")
		return

	_atualizar_player()
	_atualizar_dinheiro_label()
	_mostrar_catalogo()
	_atualizar_botoes()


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


func _abrir_barbearia() -> void:
	if painel.visible:
		_fechar_barbearia()
		return
	_atualizar_player()
	painel.visible = true
	_mostrar_catalogo()
	_atualizar_dinheiro_label()
	_atualizar_botoes()


func _fechar_barbearia() -> void:
	painel.visible = false
	corte_selecionado = ""
	info_label.text = ""
	_atualizar_botoes()


func _mostrar_catalogo() -> void:
	for b in botoes_cortes:
		if is_instance_valid(b):
			b.queue_free()
	botoes_cortes.clear()

	if clothing_system == null:
		return
	var catalogo: Dictionary = clothing_system.get_catalogo()
	for corte_id in catalogo.keys():
		var cat: Dictionary = catalogo[corte_id]
		if not TIPOS_ATENDIDOS.has(str(cat["tipo"])):
			continue

		var tem: bool = clothing_system.tem_roupa(corte_id)
		var equipado: bool = clothing_system.get_roupa_equipada(str(cat["tipo"])) == corte_id
		var btn := Button.new()
		var status := ""
		if equipado:
			status = " [EQUIPADO]"
		elif tem:
			status = " [TEM]"
		btn.text = str(cat["nome"]) + " - $" + str(cat["preco"]) + status
		btn.pressed.connect(_selecionar_corte.bind(corte_id))
		cabelos_vbox.add_child(btn)
		botoes_cortes.append(btn)


func _selecionar_corte(corte_id: String) -> void:
	corte_selecionado = corte_id
	if clothing_system == null:
		return
	var cat: Dictionary = clothing_system.get_catalogo().get(corte_id, {})
	if cat.is_empty():
		return

	var equipado: bool = clothing_system.get_roupa_equipada(str(cat["tipo"])) == corte_id
	var texto := str(cat["nome"]) + "\n"
	texto += str(cat["descricao"]) + "\n"
	texto += "Preco: $" + str(cat["preco"]) + "\n"
	texto += "Status: " + ("EQUIPADO" if equipado else ("COMPRADO" if clothing_system.tem_roupa(corte_id) else "NAO COMPRADO"))

	info_label.text = texto
	_atualizar_botoes()


func _atualizar_botoes() -> void:
	if clothing_system == null or corte_selecionado == "":
		btn_equipar.disabled = true
		btn_comprar.disabled = true
		return

	var cat: Dictionary = clothing_system.get_catalogo().get(corte_selecionado, {})
	if cat.is_empty():
		btn_equipar.disabled = true
		btn_comprar.disabled = true
		return
	var tem: bool = clothing_system.tem_roupa(corte_selecionado)
	var equipado: bool = clothing_system.get_roupa_equipada(str(cat["tipo"])) == corte_selecionado
	var dinheiro := _obter_dinheiro()

	btn_equipar.disabled = not tem or equipado
	btn_comprar.disabled = tem or dinheiro < int(cat["preco"])


func _equipar_corte() -> void:
	if clothing_system == null or corte_selecionado == "":
		return
	if clothing_system.equipar_roupa(corte_selecionado):
		_mostrar_catalogo()
		_selecionar_corte(corte_selecionado)
		_atualizar_dinheiro_label()
		emit_signal("corte_aplicado", corte_selecionado, int(clothing_system.get_catalogo()[corte_selecionado]["preco"]))
		emit_signal("aparencia_alterada")


func _comprar_corte() -> void:
	if clothing_system == null or corte_selecionado == "":
		return
	var cat: Dictionary = clothing_system.get_catalogo().get(corte_selecionado, {})
	if cat.is_empty():
		return
	var preco: int = int(cat["preco"])
	var dinheiro := _obter_dinheiro()
	if dinheiro < preco:
		info_label.text = "Dinheiro insuficiente!"
		return

	var novo_dinheiro: int = clothing_system.comprar_roupa(corte_selecionado, dinheiro)
	if novo_dinheiro >= 0 and novo_dinheiro != dinheiro:
		_gastar_dinheiro(preco)
		_atualizar_dinheiro_label()
		_mostrar_catalogo()
		_selecionar_corte(corte_selecionado)
		info_label.text = "Comprado: " + str(cat["nome"])
		_atualizar_botoes()
