class_name MuralDeRecadosDoBar
extends RefCounted

## Fatia 1413: o mural de recados na porta do bar pendurava o bilhete da rodada de sábado e a visita que deixava o recado voltava no dia marcado sem falta e cada visita rendia prata

const PRECO_MURALRECADO := 3088
const GORJETA_MURALRECADO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURALRECADO)
	comprada = true

static func gorjeta_muralrecado() -> int:
	return GORJETA_MURALRECADO if comprada else 0
