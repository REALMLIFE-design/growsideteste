class_name PorteirinhaDoQuintal
extends RefCounted

## Fatia 2371: Porteirinha range no quintal a cada visita e rendia prata

const PRECO_porteira := 5962
const GORJETA_porteira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_porteira)
	comprada = true

static func gorjeta_porteira() -> int:
	return GORJETA_porteira if comprada else 0
