class_name CalhaDeZincoDoQuintal
extends RefCounted

## Fatia 2501: A calha de zinco do quintal, dobrada a martelo, que guarda a agua da chuva pra regar a horta nos dias secos.

const PRECO_calzinco := 6352
const GORJETA_calzinco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_calzinco)
	comprada = true

static func gorjeta_calzinco() -> int:
	return GORJETA_calzinco if comprada else 0
