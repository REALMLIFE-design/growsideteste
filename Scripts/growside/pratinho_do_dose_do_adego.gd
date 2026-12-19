class_name PratinhoDoDoseDoAdego
extends RefCounted

## Fatia 3105: o pratinho do dose do adego de lata polida acompanhava a dose com o tira gosto da casa e a visita que ganhou o pratinho do dose petiscou até a última gota e cada visita rendia prata

const PRECO_PRATINHODOSE := 8164
const GORJETA_PRATINHODOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATINHODOSE)
	comprada = true

static func gorjeta_pratinhodose() -> int:
	return GORJETA_PRATINHODOSE if comprada else 0
