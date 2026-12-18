class_name TigelinhaDoCaldoDoBar
extends RefCounted

## Fatia 3203: tigelinha de barro que mantem o caldo quente ate o fim do turno

const PRECO_TIGELINHACALDO := 8458
const GORJETA_TIGELINHACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TIGELINHACALDO)
	comprada = true

static func gorjeta_tigelinhacaldo() -> int:
	return GORJETA_TIGELINHACALDO if comprada else 0
