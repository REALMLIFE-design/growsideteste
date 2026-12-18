class_name MesaDeFutebolDeBotãoDaEsquina
extends RefCounted

## Fatia 1554: a mesa de futebol de botão da esquina reunia o campeonato do sábado e a visita que jogava o time de botão voltava todo fim de semana e cada visita rendia prata

const PRECO_botao := 3511
const GORJETA_botao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_botao)
	comprada = true

static func gorjeta_botao() -> int:
	return GORJETA_botao if comprada else 0
