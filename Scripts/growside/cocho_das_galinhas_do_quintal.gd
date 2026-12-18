class_name CochoDasGalinhasDoQuintal
extends RefCounted

## Fatia 2741: o cocho das galinhas do quintal era meia caneca pregada na estaca e a visita que dava o milho pro pintadinho colhia o ovo quente do ninho e cada visita rendia prata

const PRECO_COCHO := 7072
const GORJETA_COCHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COCHO)
	comprada = true

static func gorjeta_cocho() -> int:
	return GORJETA_COCHO if comprada else 0
