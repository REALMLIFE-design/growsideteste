class_name BancadaDaFeiraDaEsquina
extends RefCounted

## Fatia 2899: a bancada da feira da esquina de tampo de tábua guardava as caixas do dia e a visita que apoiou a sacola na bancada da feira escolheu o tempero de perto e cada visita rendia prata

const PRECO_BANCADAFEIRA := 7546
const GORJETA_BANCADAFEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCADAFEIRA)
	comprada = true

static func gorjeta_bancadafeira() -> int:
	return GORJETA_BANCADAFEIRA if comprada else 0
