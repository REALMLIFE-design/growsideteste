class_name IsqueiroDeMesaDoBar
extends RefCounted

## Fatia 2483: O isqueiro de mesa do bar, que circula de mao em mao e volta sempre, mesmo quando ninguem sabe como.

const PRECO_isqmesa := 6298
const GORJETA_isqmesa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_isqmesa)
	comprada = true

static func gorjeta_isqmesa() -> int:
	return GORJETA_isqmesa if comprada else 0
