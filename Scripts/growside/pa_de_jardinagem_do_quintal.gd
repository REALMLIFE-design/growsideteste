class_name PaDeJardinagemDoQuintal
extends RefCounted

## Fatia 3878: Pa de Jardinagem do Quintal, A pa de jardinagem do quintal nivelava a terra dos canteiros..

const PRECO_JARDINAGEM := 9541
const GORJETA_JARDINAGEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARDINAGEM)
	comprada = true

static func gorjeta_jardinagem() -> int:
	return GORJETA_JARDINAGEM if comprada else 0
