class_name BancaDeVerduraDaEsquina
extends RefCounted

## Fatia 2729: a banca de verdura da esquina recebia o caminhão da roça de manha e a visita que escolhia o maço da semana levava a receita de brinde e cada visita rendia prata

const PRECO_BANCAVERDURA := 7036
const GORJETA_BANCAVERDURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCAVERDURA)
	comprada = true

static func gorjeta_bancaverdura() -> int:
	return GORJETA_BANCAVERDURA if comprada else 0
