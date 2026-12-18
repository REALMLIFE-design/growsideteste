class_name ToalhaDaTalhaDoAdego
extends RefCounted

## Fatia 3020: a toalha da talha do adego de linho bordado cobria a porta da talha na espera do fregues e a visita que ergueu a toalha da talha viu o brilho do vinho da casa e cada visita rendia prata

const PRECO_TOALHATALHA := 7909
const GORJETA_TOALHATALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHATALHA)
	comprada = true

static func gorjeta_toalhatalha() -> int:
	return GORJETA_TOALHATALHA if comprada else 0
