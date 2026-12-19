class_name LixeiraDeReciclagemDaEsquina
extends RefCounted

## Fatia 3464: Lixeira de reciclagem, a lixeira de reciclagem na esquina separava o lixo da rua e ensina a visita a separar.

const PRECO_RECICLAGEM := 9127
const GORJETA_RECICLAGEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RECICLAGEM)
	comprada = true

static func gorjeta_reciclagem() -> int:
	return GORJETA_RECICLAGEM if comprada else 0
