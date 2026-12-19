class_name SuporteDoDoseDoBar
extends RefCounted

## Fatia 3183: suporte de lata que segura a garrafa do dose na altura certa

const PRECO_SUPORTEDOSE := 8398
const GORJETA_SUPORTEDOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SUPORTEDOSE)
	comprada = true

static func gorjeta_suportedose() -> int:
	return GORJETA_SUPORTEDOSE if comprada else 0
