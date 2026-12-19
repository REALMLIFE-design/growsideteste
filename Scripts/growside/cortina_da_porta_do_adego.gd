class_name CortinaDaPortaDoAdego
extends RefCounted

## Fatia 2965: a cortina da porta do adego de conta de madeira cantava na entrada do fregues e a visita que abriu a cortina da porta anunciou a chegada com barulho bom e cada visita rendia prata

const PRECO_CORTINAPORTA := 7744
const GORJETA_CORTINAPORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTINAPORTA)
	comprada = true

static func gorjeta_cortinaporta() -> int:
	return GORJETA_CORTINAPORTA if comprada else 0
