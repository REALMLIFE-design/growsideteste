class_name JanelaDaSalaDoQuintal
extends RefCounted

## Fatia 2186: a janela da sala do quintal abria a brisa da tarde e cada visita rendia prata

const PRECO_JANELASALA := 5407
const GORJETA_JANELASALA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JANELASALA)
	comprada = true

static func gorjeta_janelasala() -> int:
	return GORJETA_JANELASALA if comprada else 0
