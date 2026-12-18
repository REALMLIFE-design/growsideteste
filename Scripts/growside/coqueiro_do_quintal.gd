class_name CoqueiroDoQuintal
extends RefCounted

## Fatia 1701: o coqueiro do quintal dava a sombra alta no canto do terreno e a visita que estendia a rede no coqueiro do quintal não acordava mais cedo e cada visita rendia prata

const PRECO_coqueiro := 3952
const GORJETA_coqueiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_coqueiro)
	comprada = true

static func gorjeta_coqueiro() -> int:
	return GORJETA_coqueiro if comprada else 0
