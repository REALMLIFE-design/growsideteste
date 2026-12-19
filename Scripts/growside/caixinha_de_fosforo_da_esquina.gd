class_name CaixinhaDeFosforoDaEsquina
extends RefCounted

## Fatia 2764: a caixinha de fosforo da esquina acendia o cigarro do amigo no vento da tarde e a visita que pedia o fosforo emprestado devolvia com a caixinha cheia e cada visita rendia prata

const PRECO_CAIXINHA := 7141
const GORJETA_CAIXINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXINHA)
	comprada = true

static func gorjeta_caixinha() -> int:
	return GORJETA_CAIXINHA if comprada else 0
