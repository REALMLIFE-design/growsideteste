class_name PranchaDeChurrascoDoBar
extends RefCounted

## Fatia 2443: A prancha de churrasco de madeira macica que sai da cozinha do bar rangendo de cheia e volta em silencio de limpa.

const PRECO_pranchurr := 6178
const GORJETA_pranchurr := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pranchurr)
	comprada = true

static func gorjeta_pranchurr() -> int:
	return GORJETA_pranchurr if comprada else 0
