class_name EsteiraDoAssentoDoPonto
extends RefCounted

## Fatia 2962: a esteira do assento do ponto tecida de palha cobria o banco duro da espera e a visita que sentou na esteira do assento sentou como em casa e cada visita rendia prata

const PRECO_ESTEIRAASSENTO := 7735
const GORJETA_ESTEIRAASSENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTEIRAASSENTO)
	comprada = true

static func gorjeta_esteiraassento() -> int:
	return GORJETA_ESTEIRAASSENTO if comprada else 0
