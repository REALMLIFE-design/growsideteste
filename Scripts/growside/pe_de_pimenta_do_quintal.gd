class_name PéDePimentaDoQuintal
extends RefCounted

## Fatia 1546: o pé de pimenta do quintal temperava a pimenta da garrafinha da casa e a visita que provava a pimenta levava o molho pra casa e cada visita rendia prata

const PRECO_pimenta := 3487
const GORJETA_pimenta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pimenta)
	comprada = true

static func gorjeta_pimenta() -> int:
	return GORJETA_pimenta if comprada else 0
