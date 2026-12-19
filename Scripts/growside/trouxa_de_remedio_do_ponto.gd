class_name TrouxaDeRemedioDoPonto
extends RefCounted

## Fatia 3430: Trouxa de remedio, a trouxa de remedio no ponto guardava o remedio da vovo e lembara de tomar no horario.

const PRECO_TROUXAREMEDIO := 9093
const GORJETA_TROUXAREMEDIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TROUXAREMEDIO)
	comprada = true

static func gorjeta_trouxaremedio() -> int:
	return GORJETA_TROUXAREMEDIO if comprada else 0
