class_name MoedeiroDoPonto
extends RefCounted

## Fatia 2582: O moedeiro do ponto, de couro surrado, que separa troco do fiado e toca sempre de tarde.

const PRECO_moedeiro := 6595
const GORJETA_moedeiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_moedeiro)
	comprada = true

static func gorjeta_moedeiro() -> int:
	return GORJETA_moedeiro if comprada else 0
