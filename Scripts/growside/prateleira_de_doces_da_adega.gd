class_name PrateleiraDeDocesDaAdega
extends RefCounted

## Fatia 2510: A prateleira de doces da adega, com goiabada, doce de leite e pe de moleque que a avo manda de quinta em quinta.

const PRECO_pradoces := 6379
const GORJETA_pradoces := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pradoces)
	comprada = true

static func gorjeta_pradoces() -> int:
	return GORJETA_pradoces if comprada else 0
