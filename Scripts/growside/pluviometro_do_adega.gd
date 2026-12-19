class_name PluviometroDoAdega
extends RefCounted

## Fatia 3695: Pluviometro da Adega, O pluviometro da adega media a chuva que caia sobre o telhado..

const PRECO_CHUVA := 9358
const GORJETA_CHUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHUVA)
	comprada = true

static func gorjeta_chuva() -> int:
	return GORJETA_CHUVA if comprada else 0
