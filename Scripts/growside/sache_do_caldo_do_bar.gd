class_name SacheDoCaldoDoBar
extends RefCounted

## Fatia 3248: sache de tempero que o tio esconde pra emergencia do caldo

const PRECO_SACHECALDO := 8593
const GORJETA_SACHECALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACHECALDO)
	comprada = true

static func gorjeta_sachecaldo() -> int:
	return GORJETA_SACHECALDO if comprada else 0
