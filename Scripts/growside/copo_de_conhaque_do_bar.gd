class_name CopoDeConhaqueDoBar
extends RefCounted

## Fatia 2493: O copo de conhaque do bar, reservado pro fregues de domingo que senta sempre no mesmo lugar e paga sempre adiantado.

const PRECO_copconhaque := 6328
const GORJETA_copconhaque := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_copconhaque)
	comprada = true

static func gorjeta_copconhaque() -> int:
	return GORJETA_copconhaque if comprada else 0
