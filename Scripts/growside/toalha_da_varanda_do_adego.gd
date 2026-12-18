class_name ToalhaDaVarandaDoAdego
extends RefCounted

## Fatia 2995: a toalha da varanda do adego de croche da sogra vestia a mesa da varanda e a visita que tomou o café na toalha da varanda ficou até o pôr do sol e cada visita rendia prata

const PRECO_TOALHAVARANDA := 7834
const GORJETA_TOALHAVARANDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHAVARANDA)
	comprada = true

static func gorjeta_toalhavaranda() -> int:
	return GORJETA_TOALHAVARANDA if comprada else 0
