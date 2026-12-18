class_name CadernoDeContaDoPonto
extends RefCounted

## Fatia 2212: o caderno de conta do ponto anotou o fiado da rua e cada visita rendia prata

const PRECO_CADERNOCONTA := 5485
const GORJETA_CADERNOCONTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADERNOCONTA)
	comprada = true

static func gorjeta_cadernoconta() -> int:
	return GORJETA_CADERNOCONTA if comprada else 0
