extends CanvasLayer
## Loja de Roupas - UI para comprar e equipar roupas.
##
## Conecta com ClothingSystem (autoload) e com o dinheiro do player.

@onready var painel := $Painel
@onready var roupas_vbox := $Painel/VBoxContainer/ScrollContainer/RoupasVBox
@onready var dinheiro_label := $Painel/VBoxContainer/DinheiroLabel
@onready var btn_equipar := $Painel/VBoxContainer/Botoes/BtnEquipar
@onready var btn_comprar := $Painel/VBoxContainer/Botoes/BtnComprar
@onready var btn_fechar := $Painel/VBoxContainer/Botoes/BtnFechar
@onready var info_label := $Painel/VBoxContainer/InfoLabel

var clothing_system
var player_node
var roupa_selecionada: String = ""
var botoes_roupas: Array = []  # armazena botoes criados para limpar depois

func _ready():
	painel.visible = false
	btn_fechar.pressed.connect(_fechar_loja)
	btn_equipar.pressed.connect(_equipar_selecionada)
	btn_comprar.pressed.connect(_comprar_selecionada)
	
	# encontra o ClothingSystem autoload
	clothing_system = get_node_or_null("/root/ClothingSystem")
	if not clothing_system:
		push_error("LojaRoupas: ClothingSystem nao encontrado como autoload!")
	
	# encontra o player para ler dinheiro
	_atualizar_player()
	_atualizar_dinheiro_label()

func _atualizar_player() -> void:
	var p := get_tree().get_first_node_in_group("Player")
	if p:
		player_node = p

func _atualizar_dinheiro_label() -> void:
	var dinheiro := _obter_dinheiro()
	dinheiro_label.text = "Dinheiro: $" + str(dinheiro)

func _obter_dinheiro() -> int:
	if player_node and player_node.has_property("money"):
		return player_node.money
	return 0

func _gastar_dinheiro(quantia: int) -> void:
	if player_node and player_node.has_method("add_money"):
		player_node.add_money(-quantia)
	_atualizar_dinheiro_label()

func _abrir_loja() -> void:
	if not clothing_system:
		return
	painel.visible = true
	_mostrar_catalogo()
	_atualizar_dinheiro_label()
	_estado_botoes()

func _fechar_loja() -> void:
	painel.visible = false
	roupa_selecionada = ""
	_estado_botoes()
	info_label.text = ""

func _mostrar_catalogo() -> void:
	# limpa botoes antigos
	for b in botoes_roupas:
		b.queue_free()
	botoes_roupas.clear()
	
	var catalogo := clothing_system.get_catalogo()
	for roupa_id in catalogo.keys():
		var cat := catalogo[roupa_id]
		var tem := clothing_system.tem_roupa(roupa_id)
		var equipado := clothing_system.get_roupa_equipada(cat["tipo"]) == roupa_id
		
		var btn := Button.new()
		var status := ""
		if equipado:
			status = " [EQUIPADO]"
		elif tem:
			status = " [TEM]"
		
		btn.text = cat["nome"] + " - $" + str(cat["preco"]) + status
		btn.pressed.connect(func():
			_selecionar_roupa(roupa_id)
		)
		roupas_vbox.add_child(btn)
		botoes_roupas.append(btn)

func _selecionar_roupa(roupa_id: String) -> void:
	roupa_selecionada = roupa_id
	var cat := clothing_system.get_catalogo().get(roupa_id)
	if not cat:
		return
	
	var tem := clothing_system.tem_roupa(roupa_id)
	var equipado := clothing_system.get_roupa_equipada(cat["tipo"]) == roupa_id
	
	var texto := cat["nome"] + "\n"
	texto += cat["descricao"] + "\n"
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
	if not roupa_selecionada:
		btn_equipar.disabled = true
		btn_comprar.disabled = true
		return
	
	var cat := clothing_system.get_catalogo().get(roupa_selecionada)
	var tem := clothing_system.tem_roupa(roupa_selecionada)
	var equipado := clothing_system.get_roupa_equipada(cat["tipo"]) == roupa_selecionada
	var dinheiro := _obter_dinheiro()
	
	btn_equipar.disabled = not tem or equipado
	btn_comprar.disabled = tem or dinheiro < cat["preco"]

func _equipar_selecionada() -> void:
	if not roupa_selecionada:
		return
	if clothing_system.equipar_roupa(roupa_selecionada):
		_mostrar_catalogo()
		_selecionar_roupa(roupa_selecionada)
		_atualizar_dinheiro_label()

func _comprar_selecionada() -> void:
	if not roupa_selecionada:
		return
	var cat := clothing_system.get_catalogo().get(roupa_selecionada)
	var dinheiro := _obter_dinheiro()
	if dinheiro < cat["preco"]:
		info_label.text = "Dinheiro insuficiente!"
		return
	
	var novo_dinheiro := clothing_system.comprar_roupa(roupa_selecionada, dinheiro)
	if novo_dinheiro >= 0:
		_gastar_dinheiro(cat["preco"])
		_atualizar_dinheiro_label()
		_mostrar_catalogo()
		info_label.text = "Comprado: " + cat["nome"]
		_estado_botoes()
