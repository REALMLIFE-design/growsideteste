class_name TampaDeEsmalteDoAdego
extends RefCounted

## Fatia 2760: a tampa de esmalte do adego servia de pires pro cafezinho da tarde e a visita que tomava o cafe da tampa ouvia o causo da colheita velha e cada visita rendia prata

const PRECO_TAMPAESMALTE := 7129
const GORJETA_TAMPAESMALTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAESMALTE)
	comprada = true

static func gorjeta_tampaesmalte() -> int:
	return GORJETA_TAMPAESMALTE if comprada else 0
