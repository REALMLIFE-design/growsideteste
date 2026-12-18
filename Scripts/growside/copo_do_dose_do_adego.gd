class_name CopoDoDoseDoAdego
extends RefCounted

## Fatia 3045: o copo do dose do adego de vidro riscado media a dose certa da casa e a visita que encheu o copo do dose recebeu a borda cheia da medida e cada visita rendia prata

const PRECO_COPODOSE := 7984
const GORJETA_COPODOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COPODOSE)
	comprada = true

static func gorjeta_copodose() -> int:
	return GORJETA_COPODOSE if comprada else 0
