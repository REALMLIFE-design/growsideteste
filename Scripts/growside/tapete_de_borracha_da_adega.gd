class_name TapeteDeBorrachaDaAdega
extends RefCounted

## Fatia 2280: tapete de borracha que segurava a lama da chuva e cada visita rendia prata

const PRECO_TAPBORR := 5689
const GORJETA_TAPBORR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPBORR)
	comprada = true

static func gorjeta_tapborr() -> int:
	return GORJETA_TAPBORR if comprada else 0
