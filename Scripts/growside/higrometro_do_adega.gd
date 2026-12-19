class_name HigrometroDoAdega
extends RefCounted

## Fatia 3675: Higrometro da Adega, O higrometro da adega controlava a umidade ideal dos toneis de vinho..

const PRECO_UMIDADE := 9338
const GORJETA_UMIDADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_UMIDADE)
	comprada = true

static func gorjeta_umidade() -> int:
	return GORJETA_UMIDADE if comprada else 0
