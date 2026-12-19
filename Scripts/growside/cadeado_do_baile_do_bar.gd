class_name CadeadoDoBaileDoBar
extends RefCounted

## Fatia 3560: Cadeado do baile, o cadeado do baile no bar trancava a porta do salao e guardava a festa.

const PRECO_BAILE := 9223
const GORJETA_BAILE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BAILE)
	comprada = true

static func gorjeta_baile() -> int:
	return GORJETA_BAILE if comprada else 0
