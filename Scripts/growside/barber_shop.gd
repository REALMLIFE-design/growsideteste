extends CanvasLayer
## Barbearia - UI para cortes de cabelo e trocas de visual.
##
## Conecta com ClothingSystem (autoload) e permite alterar o visual do player
## (cabelo, máscara, óculos, relógio).

@onready var painel = $Painel
@onready var cabelos_vbox = $Painel/VBoxContainer/ScrollContainer/CabelosVBox
@onready var dinheiro_label = $Painel/VBoxContainer/DinheiroLabel
@onready var btn_fechar = $Painel/VBoxContainer/Botoes/BtnFechar
@onready var info_label = $Painel/VBoxContainer/InfoLabel

var clothing_system
var player_node
var corte_selecionado: String = ""

signal corte_aplicado(corte_id: String, preco: int)
signal aparencia_alterada()

func _ready() -> void:
	painel.visible = false
	btn_fechar.pressed.connect(_fechar_barbearia)
	
	# encontra o ClothingSystem autoload
	clothing_system = get_node_or_null("/root/ClothingSystem")
	if not clothing_system:
		push_error("Barbearia: ClothingSystem nao encontrado como autoload!")
		return
	
	# encontra o player para ler dinheiro
	_atualizar_player()
	_atualizar_dinheiro_label()
	_mostrar_catalogo()

func _atualizar_player() -> void:
	var p = get_tree().get_first_node_in_group("Player")
	if p:
		player_node = p

func _atualizar_dinheiro_label() -> void:
	var dinheiro = _obter_dinheiro()
	dinheiro_label.text = "Dinheiro: $ " + str(dinheiro)

func _obter_dinheiro() -> int:
	if player_node and player_node.has_property("money"):
		return player_node.money
	return 0

func _abrir_barbearia() -> void:
	if painel.visible:
		_fechar_barbearia()
		return
	painel.visible = true
	_mostrar_catalogo()
	_atualizar_dinheiro_label()

func _fechar_barbearia() -> void:
	painel.visible = false
	corte_selecionado = ""
	info_label.text = ""
	_btn_estado_botoes()

func _mostrar_catalogo() -> void:
	# limpa botoes antigos
	for b in $Painel/VBoxContainer/ScrollContainer/CabelosVBox.get_children():
		b.queue_free()
	
	var catalogo = clothing_system.get_catalogo()
	for corte_id in catalogo.keys():
		var cat = catalogo[corte_id]
		if cat["tipo"] != "cabelo":
			continue
		
		var btn = Button.new()
		btn.text = cat["nome"] + " - $ " + str(cat["preco"])
		btn.pressed.connect(func(): _selecionar_corte(corte_id))
		$Painel/VBoxContainer/ScrollContainer/CabelosVBox.add_child(btn)

func _selecionar_corte(corte_id: String) -> void:
	corte_selecionado = corte_id
	var cat = clothing_system.get_catalogo().get(corte_id)
	if not cat:
		return
	
	var texto = cat["nome"] + "\n"
	texto += cat["descricao"] + "\n"
	texto += "Preco: $ " + str(cat["preco"]) + "\n"
	if clothing_system.tem_equipado(corte_id):
		texto += "Status: EQUIPADO"
	else:
		texto += "Status: NAO EQUIPADO"
	
	info_label.text = texto
	_btn_estado_botoes()

func _btn_estado_botoes() -> void:
# Atualiza estado dos botoes baseado no que está selecionado
	var btn_equipar = $Painel/VBoxContainer/Botoes/BtnEquipar
	var btn_comprar = $Painel/VBoxContainer/Botoes/BtnComprar
	
	if not corte_selecionado:
		btn_equipar.disabled = true
		btn_comprar.disabled = true
		return
	
	var cat = clothing_system.get_catalogo().get(corte_selecionado)
	var dinheiro = _obter_dinheiro()
	var equipado = clothing_system.get_roupa_equipada(cat["tipo"]) == corte_selecionado
	
	btn_equipar.disabled = not (clothing_system.tem_roupa(corte_selecionado) and not equipado)
	btn_comprar.disabled = clothing_system.tem_roupa(corte_selecionado) or dinheiro < cat["preco"]

func _equipar_corte() -> void:
	if not corte_selecionado:
		return
	if clothing_system.equipar_roupa(corte_selecionado):
		_mostrar_catalogo()
		_selecionar_corte(corte_selecionado)
		_atualizar_dinheiro_label()
		emit_signal("corte_aplicado", corte_selecionado, clothing_system.get_catalogo()[corte_selecionado]["preco"])
		emit_signal("aparencia_alterada")

func _comprar_corte() -> void:
	if not corte_selecionado:
		return
	var cat = clothing_system.get_catalogo().get(corte_selecionado)
	var dinheiro = _obter_dinheiro()
	if dinheiro < cat["preco"]:
		info_label.text = "Dinheiro insuficiente!"
		return
	
	var novo_dinheiro = clothing_system.comprar_roupa(corte_selecionado, dinheiro)
	if novo_dinheiro >= 0:
		_gastar_dinheiro(cat["preco"])
		_atualizar_dinheiro_label()
		_mostrar_catalogo()
		info_label.text = "Cortado: " + cat["nome"]
		_btn_estado_botoes()

func _gastar_dinheiro(quantia: int) -> void:
	if player_node and player_node.has_method("add_money"):
		player_node.add_money(-quantia)
	_atualizar_dinheiro_label()