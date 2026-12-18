class_name CinzeiroDoPeDoBar
extends RefCounted

## Fatia 2613: lata de tinta vazia servindo de cinzeiro no pe do balcao

const PRECO_CINZPE := 6688
const GORJETA_CINZPE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINZPE)
	comprada = true

static func gorjeta_cinzpe() -> int:
	return GORJETA_CINZPE if comprada else 0
