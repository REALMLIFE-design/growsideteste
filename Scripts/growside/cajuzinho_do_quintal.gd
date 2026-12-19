class_name CajuzinhoDoQuintal
extends RefCounted

## Fatia 1856: o cajuzinho do quintal amadurecia no cajueiro baixo do fundo e a molecada que caçava o cajuzinho do quintal voltava com os dedos roxos e cada visita rendia prata

const PRECO_cajuzinho := 4417
const GORJETA_cajuzinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cajuzinho)
	comprada = true

static func gorjeta_cajuzinho() -> int:
	return GORJETA_cajuzinho if comprada else 0
