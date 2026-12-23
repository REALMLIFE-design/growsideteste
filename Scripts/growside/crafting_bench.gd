extends Area3D
## CraftingBench - Bancada de fabricação com pré-requisito.
##
## Para fabricar/craftar armas ou itens, o jogador precisa:
## 1. Estar perto desta bancada (dentro da área de interação)
## 2. Ter os recursos necessários (dinheiro, materiais)
## 3. Ter desbloqueado a receita (progressão)
##
## Isso impede crafting "no ar" - o jogador precisa ir até a bancada.

signal crafting_disponivel(habilitado: bool, motivo: String)
signal item_craftado(item_id: String, custo: int)

@export var bancada_nome: String = "Bancada de Trabalho"
@export var interacao_distancia: float = 3.0

# Receitas: item_id -> {custo, materiais_necessarios, nivel_necessario, desbloqueado}
var receitas := {
	"pistola": {"custo": 500, "materiais": {"brisa": 0}, "nivel": 1, "descricao": "Pistola Compacta"},
	"fuzil": {"custo": 1500, "materiais": {"brisa": 5}, "nivel": 3, "descricao": "Fuzil de Assalto"},
	"escopeta": {"custo": 900, "materiais": {"brisa": 2}, "nivel": 2, "descricao": "Escopeta"},
}

var _player_perto := false
var _player_node: Node3D = null

func _ready() -> void:
	# Área de interação ao redor da bancada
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
		_verificar_disponibilidade()
		emit_signal("crafting_disponivel", true, "Bancada disponível: " + bancada_nome)

func _on_saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = false
		_player_node = null
		emit_signal("crafting_disponivel", false, "Afaste-se da bancada")

func _verificar_disponibilidade() -> void:
	if not _player_perto:
		emit_signal("crafting_disponivel", false, "Aproxime-se da bancada: " + bancada_nome)
		return

	# Verifica se jogador tem dinheiro mínimo para alguma receita
	var pode_craftar := false
	var motivo := "Sem recursos suficientes"
	
	for item_id in receitas.keys():
		var receita := receitas[item_id]
		if _verificar_receita(item_id):
			pode_craftar = true
			motivo = "Pode craftar: " + str(receita["descricao"])
			break
	
	emit_signal("crafting_disponivel", pode_craftar, motivo)

func _verificar_receita(item_id: String) -> bool:
	var receita := receitas.get(item_id)
	if receita == null:
		return false
	
	# Verifica nível de progressão (facção, respeito, etc.)
	var nivel_jogador := _obter_nivel_jogador()
	if nivel_jogador < receita["nivel"]:
		return false
	
	# Verifica dinheiro
	var dinheiro := _obter_dinheiro_jogador()
	if dinheiro < receita["custo"]:
		return false
	
	# Verifica materiais (brisa, etc.)
	for material_nome in receita["materiais"].keys():
		var qtd_necessaria := receita["materiais"][material_nome]
		var qtd_tem := _obter_material_jogador(material_nome)
		if qtd_tem < qtd_necessaria:
			return false
	
	return true

func craftar_item(item_id: String) -> bool:
	if not _player_perto:
		push_error("CraftingBench: jogador não está perto da bancada")
		return false
	
	var receita := receitas.get(item_id)
	if receita == null:
		push_error("CraftingBench: receita não encontrada: " + item_id)
		return false
	
	if not _verificar_receita(item_id):
		push_error("CraftingBench: requisitos não atendidos para: " + item_id)
		return false
	
	# Deduz recursos
	var jogador := _player_node
	if jogador and jogador.has_method("add_money"):
		jogador.add_money(-receita["custo"])
	
	for material_nome in receita["materiais"].keys():
		var qtd := receita["materiais"][material_nome]
		_deduz_material_jogador(material_nome, qtd)
	
	# Desbloqueia/ativa a arma no arsenal do jogador
	if jogador and jogador.has_method("buy_weapon"):
		jogador.buy_weapon(item_id, true) # sem custo adicional (já pagou aqui)
	
	emit_signal("item_craftado", item_id, receita["custo"])
	_verificar_disponibilidade()
	
	return true

func _obter_nivel_jogador() -> int:
	# Tenta obter nível via facção/gangue
	var gangue := get_node_or_null("/root/Gangue")
	if gangue and gangue.has_method("obter_nivel"):
		return gangue.obter_nivel()
	return 1

func _obter_dinheiro_jogador() -> int:
	var jogador := _player_node
	if jogador and jogador.has_method("get_dinheiro"):
		return jogador.get_dinheiro()
	# Fallback: procura variável money
	if jogador and jogador.has_property("money"):
		return jogador.money
	return 0

func _obter_material_jogador(material: String) -> int:
	var jogador := _player_node
	if jogador and jogador.has_method("get_material"):
		return jogador.get_material(material)
	return 0

func _deduz_material_jogador(material: String, qtd: int) -> void:
	var jogador := _player_node
	if jogador and jogador.has_method("deduz_material"):
		jogador.deduz_material(material, qtd)
