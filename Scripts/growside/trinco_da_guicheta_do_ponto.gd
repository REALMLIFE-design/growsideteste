class_name TrincoDaGuichetaDoPonto
extends RefCounted

## Fatia 3307: O trinco de metal da guicheta do ponto, que trava no fim da linha e solta na primeira carrada do dia.

const PRECO_TRINCOGUICHETA := 8770
const GORJETA_TRINCOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRINCOGUICHETA)
	comprada = true

static func gorjeta_trincoguicheta() -> int:
	return GORJETA_TRINCOGUICHETA if comprada else 0
