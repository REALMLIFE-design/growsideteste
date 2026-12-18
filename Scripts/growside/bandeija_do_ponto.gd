class_name BandeijaDoPonto
extends RefCounted

## Fatia 1307: a bandeija de alumínio no balcão do ponto servia o café com o pão juntos e a visita que recebia na bandeija se sentia cliente de casa e cada visita rendia prata

const PRECO_BANDEIJA := 2770
const GORJETA_BANDEIJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEIJA)
	comprada = true

static func gorjeta_bandeija() -> int:
	return GORJETA_BANDEIJA if comprada else 0
