class_name CanteiroDeErvasDaEsquina
extends RefCounted

## Fatia 1369: o canteiro de ervas na mureta da esquina emprestava o hortelã pro chá da vizinhança e a visita que arrancava um ramo levava o cheiro da vila no bolso e cada visita rendia prata

const PRECO_CANTEIRO := 2956
const GORJETA_CANTEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTEIRO)
	comprada = true

static func gorjeta_canteiro() -> int:
	return GORJETA_CANTEIRO if comprada else 0
