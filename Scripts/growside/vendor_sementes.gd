extends Area3D
## Vendedor de Sementes - Vende sementes de maconha no mercado.
##
## O jogador pode comprar sementes, e elas são plantadas no mundo.
## Quando o jogador se aproxima, aparece a opção de comprar.

signal compra_realizada(item_id: String, preco: int, novo_dinheiro: int)
signal abrir_loja()

@export var nome_vendedor: String = "Vendedor de Sementes"
@export var interacao_distancia: float = 3.0

var _player_perto := false
var _player_node: Node3D = null
var _inventory: Dictionary = {
    "semente_maconha": 0
}

func _ready() -> void:
	# Área de interação ao redor do vendedor
	var area := CollisionShape3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = interacao_distancia
	area.shape = sphere
	add_child(area)
	
	body_entered.connect(_on_entrou)
	body_exited.connect(_on_saiu)

func _on_entrou(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = true
		_player_node = body
	_mostrar_prompt()

func _on_saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = false
		_player_node = null
	_esconder_prompt()

func _input(event: InputEvent) -> void:
	if not _player_perto:
		return
	if event.is_action_pressed("ui_accept") or event.is_action_pressed("enter"):
		_comprar()

func _mostrar_prompt() -> void:
	push_warning("Vendedor: Pressione E para comprar sementes")

func _esconder_prompt() -> void:
	push_warning("Vendedor: Prompt removido")

func _comprar() -> void:
	var sistema := get_node_or_null("/root/Agricultura")
	if not sistema:
		push_error("VendorSementes: Agricultura sistema nao encontrado!")
		return
	
	var dinheiro_atual := 0
	if _player_node and _player_node.has_method("get_dinheiro"):
		dinheiro_atual = _player_node.get_dinheiro()
	
	var resultado := sistema.comprar_semente("semente_maconha", dinheiro_atual)
	
	if resultado["sucesso"] then
		# Adicionar semente ao inventory do player via agricultura
		sistema.plantar_semente("semente_maconha", global_position + Vector3(0, 0, 0))
		
		# Descontar dinheiro
		if _player_node and _player_node.has_method("add_money"):
			_player_node.add_money(-50)
		
		emit_signal("compra_realizada", "semente_maconha", 50, _player_node.get_dinheiro())
		_esconder_prompt()
	else
		push_warning("Vendedor: Dinheiro insuficiente! Precisa de $50")
		_esconder_prompt()