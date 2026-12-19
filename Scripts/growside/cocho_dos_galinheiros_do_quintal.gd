class_name CochoDosGalinheirosDoQuintal
extends RefCounted

## Fatia 2034: o cocho dos galinheiros do quintal encheu o milho da manhã com as beiradas bicadas de sempre e a visita que espalhou o milho no cocho dos galinheiros do quintal e cada visita rendia prata

const PRECO_COCHOGALINHEIROS := 4951
const GORJETA_COCHOGALINHEIROS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COCHOGALINHEIROS)
	comprada = true

static func gorjeta_cochogalinheiros() -> int:
	return GORJETA_COCHOGALINHEIROS if comprada else 0
