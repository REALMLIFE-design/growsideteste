extends Node
## Tutorial System - Sequência introdutória do jogo.
##
## Ensina o jogador os conceitos básicos através de prompts e objetivos.

@export var mostrar_tutorial: bool = true

# Estados do tutorial
enum EstadoTutorial {
    INICIAL,
    MOVIMENTO,
    COMBATE,
    Roupas,
    TRABALHO,
    ECONOMIA,
    CONCLUIDO
}

var _estado_atual: EstadoTutorial = EstadoTutorial.INICIAL
var _tutorial_passo: int = 0
var _tempo_sem_passo: float = 0.0

func _ready() -> void:
	if not mostrar_tutorial:
		_concluir_tutorial()
		return
	_process(_physics_process_delta)

func _process(delta: float) -> void:
	if _estado_atual == EstadoTutorial.CONCLUIDO:
		return
	
	_tempo_sem_passo += delta
	
	# Avançar automaticamente após alguns segundos em cada passo
	if _tempo_sem_passo >= 5.0:
		_proximo_passo()
		_tempo_sem_passo = 0.0

## Passos do tutorial
func _proximo_passo() -> void:
	switch _estado_atual:
		EstadoTutorial.INICIAL:
			_estado_atual = EstadoTutorial.MOVIMENTO
			_mostrar_prompt("Use o joystick para se mover", 5.0)
		EstadoTutorial.MOVIMENTO:
			_estado_atual = EstadoTutorial.COMBATE
			_mostrar_prompt("Pressione Attack para atacar", 5.0)
		EstadoTutorial.COMBATE:
			_estado_atual = EstadoTutorial.Roupas
			_mostrar_prompt("Pressione Roupas para abrir o guarda-roupa", 5.0)
		EstadoTutorial.Roupas:
			_estado_atual = EstadoTutorial.TRABALHO
			_mostrar_prompt("Pressione Trabalho para ver os empregos", 5.0)
		EstadoTutorial.TRABALHO:
			_estado_atual = EstadoTutorial.ECONOMIA
			_mostrar_prompt("Pressione Mapa para ver o mundo", 5.0)
		EstadoTutorial.ECONOMIA:
			_concluir_tutorial()

func _mostrar_prompt(texto: String, duracao: float) -> void:
	push_debug("Tutorial: " + texto)

func _concluir_tutorial() -> void:
	_estado_atual = EstadoTutorial.CONCLUIDO
	_ocultar_tudo()
	push_debug("Tutorial: Concluído - divirta-se!")

func _ocultar_tudo() -> void:
	# Ocultar todos os prompts e UI do tutorial
	pass