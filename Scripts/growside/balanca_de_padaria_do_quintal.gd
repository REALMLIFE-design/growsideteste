class_name BalancaDePadariaDoQuintal
extends RefCounted

## Fatia 3622: Balanca de Padaria do Quintal, A balanca de padaria do quintal pesava a farinha para o pao de sexta..

const PRECO_PADARIA := 9285
const GORJETA_PADARIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PADARIA)
	comprada = true

static func gorjeta_padaria() -> int:
	return GORJETA_PADARIA if comprada else 0
