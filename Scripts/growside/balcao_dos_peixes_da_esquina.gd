class_name BalcaoDosPeixesDaEsquina
extends RefCounted

## Fatia 2784: o balcao dos peixes da esquina gelava no gelo picado da madrugada e a visita que escolhia o peixe do balcao levava a dica do tempero do peixeiro e cada visita rendia prata

const PRECO_BALCAOPEIXE := 7201
const GORJETA_BALCAOPEIXE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALCAOPEIXE)
	comprada = true

static func gorjeta_balcaopeixe() -> int:
	return GORJETA_BALCAOPEIXE if comprada else 0
