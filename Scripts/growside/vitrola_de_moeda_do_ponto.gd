class_name VitrolaDeMoedaDoPonto
extends RefCounted

## Fatia 1722: a vitrola de moeda do ponto tocava a música do fregues no canto da loja e a visita que ponia a moeda na vitrola de moeda do ponto esperava a fila cantando e cada visita rendia prata

const PRECO_vitrolamoeda := 4015
const GORJETA_vitrolamoeda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vitrolamoeda)
	comprada = true

static func gorjeta_vitrolamoeda() -> int:
	return GORJETA_vitrolamoeda if comprada else 0
