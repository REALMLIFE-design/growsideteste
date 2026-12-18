class_name QuadroDeAvisosDaEsquina
extends RefCounted

## Fatia 2279: quadro de avisos que anunciava a festa do bairro e cada visita rendia prata

const PRECO_QAVISO := 5686
const GORJETA_QAVISO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QAVISO)
	comprada = true

static func gorjeta_qaviso() -> int:
	return GORJETA_QAVISO if comprada else 0
