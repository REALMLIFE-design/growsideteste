class_name NaboDoCaldoDoBar
extends RefCounted

## Fatia 3343: Nabo picado no caldo do bar de inverno, doce de raiz que aquece mais que o cobertor.

const PRECO_NABOCALDO := 8878
const GORJETA_NABOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_NABOCALDO)
	comprada = true

static func gorjeta_nabocaldo() -> int:
	return GORJETA_NABOCALDO if comprada else 0
