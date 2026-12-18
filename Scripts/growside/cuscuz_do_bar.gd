class_name CuscuzDoBar
extends RefCounted

## Fatia 1838: o cuscuz do bar vaporizava na panela do amanhecer e o fregues que abria o cuscuz do bar pedia o ovo frito em cima pra começar o dia e cada visita rendia prata

const PRECO_cuscuz := 4363
const GORJETA_cuscuz := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cuscuz)
	comprada = true

static func gorjeta_cuscuz() -> int:
	return GORJETA_cuscuz if comprada else 0
