class_name TampaoDeBueiroDaEsquina
extends RefCounted

## Fatia 2559: O tampao de bueiro da esquina, de ferro fundido, que estala quando o carro passa e serve de tambor pro batuque.

const PRECO_tampbueiro := 6526
const GORJETA_tampbueiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tampbueiro)
	comprada = true

static func gorjeta_tampbueiro() -> int:
	return GORJETA_tampbueiro if comprada else 0
