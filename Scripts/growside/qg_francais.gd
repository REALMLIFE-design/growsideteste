extends Node
## QGFrancais - Sistema de Quartéis Franceses com Chefões e Favoritismo.
##
## Este sistema gerencia os quartéis estilo francês (sem favelas).
## Chefões oferecem QGs em troca de milhões.
## Quanto mais favorável ao chefão, mais opções de QG o jogador desbloqueia.

# Tipos de QG franceses disponíveis
var qg_types := [
    "qg_bourgeois",      # QG burgueses - elegantes, sala de estar grande
    "qg_diplomatic",     # QG diplomático - foco em negociações
    "qg_art_decó",       # QG art déco - luxo artístico
    "qg_modern_paris",   # QG parisiense moderno
]

# Custos dos QGs (em milhões)
var qg_costs := {
    "qg_bourgeois": 2,
    "qg_diplomatic": 3,
    "qg_art_decó": 5,
    "qg_modern_paris": 5,
}

# Estado do jogador
var jogador_favorito := false
var dinheiro_jogador := 0
var alianca_chefao := ""  # Chefão atual: "teo", "nina", "caio", etc.

# Referências
@onready var qg_scene := preload("res://Scenes/QG_Francais/QGFrancais.tscn")

func _ready() -> void:
	# Verificar estado inicial
	push_debug("QGFrancais: Sistema de QGs franceses inicializado")
	_sincronizar_money()

## Chefão oferece QG em troca de milhões
func chefao_oferece_qg(nome_chefao: String, custo: int) -> Dictionary:
    var resultado := {}
    
    # Verificar se jogador tem dinheiro suficiente
    if not player_has_money(custo):
        resultado["sucesso"] = false
        resultado["motivo"] = "Dinheiro insuficiente! Precisa de $" + str(custo) + "m"
        return resultado
    
    # Descontar dinheiro
    jogador_dinheiro -= custo
    sincronizar_money()
    
    # Definir aliança com chefão
    alianca_chefao = nome_chefao
    jogador_favorito = true
    
    # Desbloquear QG específico deste chefão
    resultado["sucesso"] = true
    resultado["nome_chefao"] = nome_chefao
    resultado["custo"] = custo
    resultado["qg_desbloqueado"] = nome_chefao # cada chefão tem um QG padrão
    resultado["mensagem"] = "Chefão " + nome_chefao + " ofereceu seu QG! Você agora é favorito."
    
    return resultado

func player_has_money(custo_milhoes: int) -> bool:
    # Custo em milhões - dinheiro do jogador é unidade simples
    # Ajuste: 1 milhão = 1.000.000
    var custo_total = custo_milhoes * 1000000
    if player_has_method("get_dinheiro"):
        var dinheiro = get_dinheiro()
        return dinheiro >= custo_total
    return false

func sincronizar_money() -> void:
    if has_method("add_money"):
        # Isso seria conectado ao player node
        pass

## Jogador escolhe QG (desbloqueado ao ser favorito)
func escolher_qg(tipo_qg: String) -> Dictionary:
    var resultado := {}
    
    if not jogador_favorito:
        resultado["sucesso"] = false
        resultado["motivo"] = "Você precisa ser favorito de um chefão para escolher QG!"
        return resultado
    
    if not qg_types.has(tipo_qg):
        resultado["sucesso"] = false
        resultado["motivo"] = "Tipo de QG inválido!"
        return resultado
    
    # Verificar se já tem este QG ou tem dinheiro para trocar
    var custo_troca = qg_costs[tipo_qg]
    
    if custo_troca > 0 and not player_has_money(custo_troca):
        resultado["sucesso"] = false
        resultado["motivo"] = "Precisa de $" + str(custo_troca) + "m para trocar de QG!"
        return resultado
    
    # Instanciar o QG selecionado
    var cena_qg = qg_scene.duplicate()
    cena_qg.name = "QG_Selecionado_" + tipo_qg
    
    # Posicionar QG no mundo (padrão: próximo ao player)
    var player_pos = Vector3(0, 0, 0) # seria a posição do player
    cena_qg.global_position = player_pos + Vector3(0, 0, 0)
    
    resultado["sucesso"] = true
    resultado["tipo_qg"] = tipo_qg
    resultado["qg_instanciado"] = cena_qg
    resultado["mensagem"] = "QG " + tipo_qg + " escolhido com sucesso!"
    
    return resultado

## Tornar jogador favorito de um chefão
func tornar_favorito(chefao_nome: String) -> void:
   alianca_chefao = chefao_nome
    jogador_favorito = true
    push_debug("QGFrancais: Jogador é agora favorito de " + chefao_nome)

## Verificar se jogador é favorito
func is_favorito() -> bool:
    return jogador_favorito

## Obter chefão atual
func get_chefao_atual() -> String:
    return alianca_chefao

## Lista de QGs disponíveis para jogador favorito
func listar_qgs_disponiveis() -> Array:
var disponiveis := []
for tipo in qg_types:
    var pode_comprar = false
    if is_favorito():
        # Favoritos podem ver todos, mas precisam pagar para trocar
        pode_comprar = true
    elif alianca_chefao == "":
        # Se tem aliança com esse tipo específico
        pass
    
    disponiveis.append({
        "tipo": tipo,
        "nome": tipo.replace("_", " ").capitalize(),
        "custo": qg_costs[tipo],
        "pode_comprar": pode_comprar
    })
return disponiveis