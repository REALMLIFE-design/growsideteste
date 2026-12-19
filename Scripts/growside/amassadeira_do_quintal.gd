class_name AmassadeiraDoQuintal
extends RefCounted

## Fatia 3662: Amassadeira do Quintal, A amassadeira do quintal preparava a massa do pao de sexta-feira..

const PRECO_PAO := 9325
const GORJETA_PAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAO)
	comprada = true

static func gorjeta_pao() -> int:
	return GORJETA_PAO if comprada else 0
