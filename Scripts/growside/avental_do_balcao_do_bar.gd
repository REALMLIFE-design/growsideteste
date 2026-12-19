class_name AventalDoBalcaoDoBar
extends RefCounted

## Fatia 2868: o avental do balcao do bar de brim amarelo guardava o abridor no bolso da frente e a visita que puxava o avental do dono do bar recebia o abridor emprestado com a corda e cada visita rendia prata

const PRECO_AVENTAL := 7453
const GORJETA_AVENTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AVENTAL)
	comprada = true

static func gorjeta_avental() -> int:
	return GORJETA_AVENTAL if comprada else 0
