class_name BotaoDaPassagemDoPonto
extends RefCounted

## Fatia 3062: o botao da passagem do ponto de latão polido pedia a vez na fila com um toque só e a visita que apertou o botao da passagem organizou a fila sem briga nenhuma e cada visita rendia prata

const PRECO_BOTAOPASSAGEM := 8035
const GORJETA_BOTAOPASSAGEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOTAOPASSAGEM)
	comprada = true

static func gorjeta_botaopassagem() -> int:
	return GORJETA_BOTAOPASSAGEM if comprada else 0
