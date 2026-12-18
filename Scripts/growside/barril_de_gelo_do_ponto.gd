class_name BarrilDeGeloDoPonto
extends RefCounted

## Fatia 1257: o barril de gelo na porta do ponto esfriava as geladas a beira da calçada e a visita pegava a sua ja gelada e nao ia procurar em outro lugar e cada visita rendia prata

const PRECO_BARRIL := 2620
const GORJETA_BARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRIL)
	comprada = true

static func gorjeta_barril() -> int:
	return GORJETA_BARRIL if comprada else 0
