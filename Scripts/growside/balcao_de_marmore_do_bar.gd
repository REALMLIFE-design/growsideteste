class_name BalcaoDeMarmoreDoBar
extends RefCounted

## Fatia 2523: O balcao de marmore do bar, frio no cotovelo e liso de tanto copo, que ja foi bancada de banco e hoje e altar da conversa.

const PRECO_balmarmore := 6418
const GORJETA_balmarmore := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balmarmore)
	comprada = true

static func gorjeta_balmarmore() -> int:
	return GORJETA_balmarmore if comprada else 0
