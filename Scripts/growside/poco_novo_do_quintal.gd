class_name PocoNovoDoQuintal
extends RefCounted

## Fatia 1896: o poço novo do quintal chegou com o caminhão da obra na manhã de terça e a família que estreiou o poço novo do quintal festejou com o caldo da panela e cada visita rendia prata

const PRECO_poconovo := 4537
const GORJETA_poconovo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_poconovo)
	comprada = true

static func gorjeta_poconovo() -> int:
	return GORJETA_poconovo if comprada else 0
