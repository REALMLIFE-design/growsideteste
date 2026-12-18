class_name PapelaoDaEsquina
extends RefCounted

## Fatia 2704: o pedaco de papelao na esquina segurava o joelho do gari na pausa e a visita que dividia o pergaminho do cafe levava o recado e cada visita rendia prata

const PRECO_PAPELAO := 6961
const GORJETA_PAPELAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAPELAO)
	comprada = true

static func gorjeta_papelao() -> int:
	return GORJETA_PAPELAO if comprada else 0
