class_name MuretaDaEsquina
extends RefCounted

## Fatia 1639: a mureta da esquina recebia o sentar da tarde no quebra-vento da calçada e a visita que sentava na mureta assistia o bairro passar e cada visita rendia prata

const PRECO_mureta := 3766
const GORJETA_mureta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_mureta)
	comprada = true

static func gorjeta_mureta() -> int:
	return GORJETA_mureta if comprada else 0
