class_name BolsaDeCrocheDoPonto
extends RefCounted

## Fatia 2577: A bolsa de croche do ponto, de linha colorida, que pendura no gancho e guarda troco, bilhete e segredo.

const PRECO_bolsacroche := 6580
const GORJETA_bolsacroche := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bolsacroche)
	comprada = true

static func gorjeta_bolsacroche() -> int:
	return GORJETA_bolsacroche if comprada else 0
