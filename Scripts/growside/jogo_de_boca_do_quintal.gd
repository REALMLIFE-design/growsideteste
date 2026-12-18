class_name JogoDeBocaDoQuintal
extends RefCounted

## Fatia 2361: jogo de boca do futsal no quintal e cada visita rendia prata

const PRECO_JOGOBOCA := 5932
const GORJETA_JOGOBOCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JOGOBOCA)
	comprada = true

static func gorjeta_jogoboca() -> int:
	return GORJETA_JOGOBOCA if comprada else 0
