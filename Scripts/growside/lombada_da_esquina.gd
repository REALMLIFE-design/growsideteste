class_name LombadaDaEsquina
extends RefCounted

## Fatia 1409: a lombada pintada de amarelo na esquina segurava a velocidade da rua e a visita que freava na lombada acenava pra roda da calçada sem deixar a conversa e cada visita rendia prata

const PRECO_LOMBADA := 3076
const GORJETA_LOMBADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LOMBADA)
	comprada = true

static func gorjeta_lombada() -> int:
	return GORJETA_LOMBADA if comprada else 0
